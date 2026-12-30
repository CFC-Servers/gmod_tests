import contextlib
import io
import tempfile
import unittest
import zipfile
from pathlib import Path

from progress.__main__ import main
from progress.tests.fixtures import make_page, write_archive, write_test

FUNCTION_COUNT = 1000
PAGE_COUNT = 5000


def make_text_pages(count):
    return [{"address": f"Page{index}", "tags": "", "markup": "Text"} for index in range(count)]


class MainTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)

        self.root = Path(directory.name)
        self.archive = self.root / "wiki.zip"
        self.output = self.root / "output"
        self.tests = self.root / "tests"

        write_test(self.tests, "libraries/util/f1.lua", "util.f1")
        write_test(self.tests, "classes/angle/__add.lua", "Angle:__add")

    def run_main(self):
        log = io.StringIO()
        arguments = ["--tests", self.tests, "--output", self.output, "--archive", self.archive]

        with contextlib.redirect_stdout(log):
            main([str(argument) for argument in arguments])

        return log.getvalue()

    def test_writes_the_progress_file_and_images(self):
        functions = [make_page(f"util.f{index}") for index in range(FUNCTION_COUNT)]
        write_archive(self.archive, functions + make_text_pages(PAGE_COUNT))

        log = self.run_main()

        names = sorted(file.name for file in self.output.iterdir())
        progress = (self.output / "PROGRESS.md").read_text(encoding="utf-8")

        self.assertEqual(names, [
            "PROGRESS.md",
            "groups-dark.svg",
            "groups-grid-dark.svg",
            "groups-grid-light.svg",
            "groups-light.svg",
            "mosaic-dark.svg",
            "mosaic-light.svg",
            "total-dark.svg",
            "total-light.svg",
        ])

        self.assertIn("**1 of 1,000**", progress)
        self.assertIn("classes/angle/__add.lua", log)
        self.assertNotIn("without a difficulty", log)

    def test_logs_groups_without_a_difficulty(self):
        functions = [make_page(f"newlibrary.f{index}") for index in range(FUNCTION_COUNT)]
        write_archive(self.archive, functions + make_text_pages(PAGE_COUNT))

        self.assertIn("1 groups without a difficulty: newlibrary", self.run_main())

    def test_a_broken_archive_writes_nothing(self):
        self.archive.write_bytes(b"not a zip")

        with self.assertRaises(zipfile.BadZipFile):
            self.run_main()

        self.assertFalse(self.output.exists())

    def test_a_small_archive_writes_nothing(self):
        write_archive(self.archive, [make_page("util.f1")])

        with self.assertRaises(ValueError):
            self.run_main()

        self.assertFalse(self.output.exists())

    def test_an_archive_without_enough_functions_writes_nothing(self):
        write_archive(self.archive, make_text_pages(PAGE_COUNT))

        with self.assertRaises(ValueError):
            self.run_main()

        self.assertFalse(self.output.exists())


if __name__ == "__main__":
    unittest.main()
