import tempfile
import unittest
import zipfile
from pathlib import Path

from progress.coverage import build_coverage, percent, read_pages
from progress.tests.fixtures import make_page, write_archive, write_test


class PercentTests(unittest.TestCase):
    def test_only_reads_zero_or_full_when_exact(self):
        self.assertEqual(percent(299, 300), "99%")
        self.assertEqual(percent(1, 300), "1%")
        self.assertEqual(percent(0, 9), "0%")
        self.assertEqual(percent(9, 9), "100%")

    def test_one_decimal(self):
        self.assertEqual(percent(459, 3103, 1), "14.8%")
        self.assertEqual(percent(3102, 3103, 1), "99.9%")
        self.assertEqual(percent(1, 3103, 1), "0.1%")
        self.assertEqual(percent(9, 9, 1), "100.0%")

    def test_empty_section(self):
        self.assertEqual(percent(0, 0), "0%")


class TempDirTestCase(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)


class ReadPagesTests(TempDirTestCase):
    def test_reads_pages_by_address_and_skips_lists(self):
        archive = self.root / "wiki.zip"
        write_archive(archive, [make_page("string.rep"), ["not", "a", "page"]])

        self.assertEqual(list(read_pages(archive, minimum=1)), ["string.rep"])

    def test_rejects_an_archive_with_too_few_pages(self):
        archive = self.root / "wiki.zip"
        write_archive(archive, [make_page("string.rep")])

        with self.assertRaises(ValueError):
            read_pages(archive)

    def test_rejects_a_truncated_archive(self):
        archive = self.root / "wiki.zip"
        write_archive(archive, [make_page("string.rep")])
        archive.write_bytes(archive.read_bytes()[:-40])

        with self.assertRaises(zipfile.BadZipFile):
            read_pages(archive, minimum=1)


class BuildCoverageTests(TempDirTestCase):
    def build(self, *pages):
        return build_coverage({page["address"]: page for page in pages}, self.root)

    def find_tested(self, coverage):
        functions = [function for group in coverage.groups for function in group.functions]
        return {function.address for function in functions if function.tested}

    def test_counts_only_server_functions(self):
        coverage = self.build(
            make_page("string.rep"),
            make_page("surface.DrawRect", tags="realm-client realm-menu"),
            make_page("DPanel:Paint", kind="panelfunc"),
            {"address": "Tutorial", "tags": "realm-server", "markup": "Just text"},
        )

        self.assertEqual([group.name for group in coverage.groups], ["string"])
        self.assertEqual((coverage.tested, coverage.total), (0, 1))

    def test_sections_and_group_names(self):
        coverage = self.build(
            make_page("Global.tobool"),
            make_page("string.rep"),
            make_page("math.pi", kind="libraryfield"),
            make_page("File:Read", kind="classfunc"),
            make_page("GM:Think", kind="hook"),
        )

        names = {(group.section, group.name) for group in coverage.groups}

        self.assertEqual(names, {
            ("Globals", "Globals"),
            ("Libraries", "string"),
            ("Libraries", "math"),
            ("Classes", "File"),
            ("Hooks", "GM hooks"),
        })

        self.assertEqual(coverage.section("Libraries"), (0, 2))

    def test_global_group_names_use_a_colon(self):
        write_test(self.root, "globals/tobool.lua", "Global:tobool")
        coverage = self.build(make_page("Global.tobool"))

        self.assertEqual(self.find_tested(coverage), {"Global.tobool"})
        self.assertTrue(coverage.groups[0].finished)

    def test_split_test_directories(self):
        write_test(self.root, "globals/collectgarbage/count.lua", "collectgarbage count")
        write_test(self.root, "libraries/string/format/floats.lua", "string.format floats")
        coverage = self.build(make_page("Global.collectgarbage"), make_page("string.format"))

        self.assertEqual(self.find_tested(coverage), {"Global.collectgarbage", "string.format"})
        self.assertEqual(coverage.unmatched, ())

    def test_functions_list_their_test_files_in_order(self):
        write_test(self.root, "libraries/string/format/b.lua", "string.format b")
        write_test(self.root, "libraries/string/format/a.lua", "string.format a")
        coverage = self.build(make_page("string.format"))

        function = coverage.groups[0].functions[0]
        self.assertEqual(function.tests, ("libraries/string/format/a.lua", "libraries/string/format/b.lua"))

    def test_groups_that_differ_only_by_case_stay_separate(self):
        write_test(self.root, "classes/file/Read.lua", "File:Read")
        write_test(self.root, "classes/entity/Use.lua", "ENTITY:Use")
        coverage = self.build(
            make_page("File:Read", kind="classfunc"),
            make_page("file.Read"),
            make_page("ENTITY:Use", kind="classfunc"),
            make_page("Entity:Use", kind="classfunc"),
        )

        self.assertEqual(self.find_tested(coverage), {"File:Read", "ENTITY:Use"})
        self.assertEqual(len(coverage.groups), 4)

    def test_matches_function_names_that_differ_from_the_page_address(self):
        pages = {
            "Global.error": make_page("Global.error(lowercase)", full_name="Global.error"),
            "Global.MakeBalloon": make_page("MakeBalloon", full_name="Global.MakeBalloon"),
            "table.ForEach": make_page("table.foreach", full_name="table.ForEach"),
            "Entity:Use": make_page("Entity:Use(function)", kind="classfunc", full_name="Entity:Use"),
            "Color:GetHue": make_page("COLOR:GetHue", kind="classfunc", full_name="Color:GetHue"),
        }

        for index, name in enumerate(pages):
            write_test(self.root, f"{index}.lua", name.replace("Global.", "Global:"))

        coverage = self.build(*pages.values())

        self.assertEqual(coverage.unmatched, ())
        self.assertEqual(coverage.tested, len(pages))

    def test_function_names_win_over_page_addresses(self):
        isentity = make_page("Global.IsEntity", full_name="Global.isentity")
        legacy = make_page("Global.IsEntity(legacy)", full_name="Global.IsEntity")
        write_test(self.root, "globals/IsEntity.lua", "Global:IsEntity")

        for pages in ((isentity, legacy), (legacy, isentity)):
            coverage = self.build(*pages)
            self.assertEqual(self.find_tested(coverage), {"Global.IsEntity(legacy)"})

    def test_unmatched_tests_are_listed_and_not_counted(self):
        write_test(self.root, "classes/angle/__add.lua", "Angle:__add")
        coverage = self.build(make_page("Angle:Forward", kind="classfunc"))

        self.assertEqual(coverage.unmatched, ("classes/angle/__add.lua",))
        self.assertEqual((coverage.tested, coverage.total), (0, 1))

    def test_reads_test_files_with_raw_bytes(self):
        file = self.root / "char.lua"
        file.write_bytes(b'return { groupName = "string.char", expected = "\xff\xfe" }')
        coverage = self.build(make_page("string.char"))

        self.assertEqual(self.find_tested(coverage), {"string.char"})

    def test_notes_keep_a_fixed_order(self):
        extra = "<bug>x</bug><removed/><internal/><deprecated>x</deprecated>"
        coverage = self.build(make_page("util.Old", extra=extra))

        notes = coverage.groups[0].functions[0].notes
        self.assertEqual(notes, ("deprecated", "internal", "removed", "known bug"))

    def test_functions_sort_without_regard_to_case(self):
        coverage = self.build(make_page("util.b"), make_page("util.C"), make_page("util.a"))

        addresses = [function.address for function in coverage.groups[0].functions]
        self.assertEqual(addresses, ["util.a", "util.b", "util.C"])


if __name__ == "__main__":
    unittest.main()
