import json
import unittest
from pathlib import Path

from progress.coverage import NOTE_TAGS, Coverage, Function, Group
from progress.markdown import DIFFICULTY_ICONS, NOTE_ICONS, REPOSITORY_URL, render_bar, render_markdown

DIFFICULTY_FILE = Path(__file__).parents[1] / "difficulty.json"


def make_function(address, notes=(), tests=()):
    return Function(address, "Libraries", "string", notes, tests)


def make_group(name, tested, total, section="Libraries"):
    functions = tuple(
        make_function(f"{name}.f{index}", tests=(f"{name}/f{index}.lua",) if index < tested else ())
        for index in range(total)
    )

    return Group(section, name, functions)


def render(*groups, difficulty=None):
    return render_markdown(Coverage(groups, ()), difficulty or {})


def find_summary(output, name):
    lines = output.splitlines()
    return next(line for line in lines if "<summary>" in line and f"<b>{name}</b>" in line)


class MarkdownTests(unittest.TestCase):
    def test_checkboxes_link_to_the_wiki(self):
        functions = (make_function("string.rep", tests=("rep.lua",)), make_function("string.sub"))
        output = render(Group("Libraries", "string", functions))

        self.assertIn("- [x] [`string.rep`](https://gmodwiki.com/string.rep) · [test]", output)
        self.assertIn("- [ ] [`string.sub`](https://gmodwiki.com/string.sub)\n", output)

    def test_one_test_file_links_to_the_file(self):
        function = make_function("string.rep", tests=("libraries/string/rep.lua",))
        output = render(Group("Libraries", "string", (function,)))

        self.assertIn(f"[test]({REPOSITORY_URL}/blob/main/lua/tests/gmod/unit/libraries/string/rep.lua)", output)

    def test_split_tests_link_to_their_directory(self):
        tests = ("libraries/string/format/a.lua", "libraries/string/format/b.lua", "libraries/string/format.lua")
        output = render(Group("Libraries", "string", (make_function("string.format", tests=tests),)))

        self.assertIn(f"[tests]({REPOSITORY_URL}/tree/main/lua/tests/gmod/unit/libraries/string/format)", output)

    def test_untested_functions_come_before_a_tested_dropdown(self):
        output = render(make_group("string", 2, 4))

        untested = output.index("- [ ] [`string.f3`]")
        dropdown = output.index("<summary>✅ 2 tested</summary>")
        tested = output.index("- [x] [`string.f0`]")

        self.assertLess(untested, dropdown)
        self.assertLess(dropdown, tested)

    def test_finished_and_untouched_groups_have_no_tested_dropdown(self):
        output = render(make_group("done", 2, 2), make_group("new", 0, 2))
        self.assertNotIn(" tested</summary>", output)

    def test_group_table_links_to_each_list(self):
        output = render(
            make_group("Entity", 65, 517, section="Classes"),
            make_group("File", 0, 28, section="Classes"),
            make_group("ENTITY hooks", 2, 2, section="Hooks"),
            make_group("GM hooks", 0, 2, section="Hooks"),
            difficulty={"Entity": "Hard"},
        )

        self.assertIn("| [Entity](#classes-entity) | `█░░░░░░░░░` 13% | 452 | 🔴 Hard |", output)
        self.assertIn("| [ENTITY hooks](#hooks-entity-hooks) | `██████████` 100% | 0 | ✅ |", output)
        self.assertIn('<details id="classes-entity">', output)
        self.assertIn('<details id="hooks-entity-hooks">', output)

    def test_a_section_with_one_group_has_no_table(self):
        self.assertNotIn("| Group |", render(make_group("Globals", 1, 3, section="Globals")))

    def test_groups_that_differ_only_by_case_get_their_own_link(self):
        output = render(
            make_group("ENTITY", 0, 3, section="Classes"),
            make_group("Entity", 0, 5, section="Classes"),
        )

        self.assertIn("[ENTITY](#classes-entity)", output)
        self.assertIn("[Entity](#classes-entity-2)", output)
        self.assertEqual(output.count('<details id="classes-entity">'), 1)
        self.assertEqual(output.count('<details id="classes-entity-2">'), 1)

    def test_bars_are_only_empty_or_full_when_exact(self):
        self.assertEqual(render_bar(make_group("a", 1, 300)), "█░░░░░░░░░")
        self.assertEqual(render_bar(make_group("a", 299, 300)), "█████████░")
        self.assertEqual(render_bar(make_group("a", 0, 300)), "░░░░░░░░░░")
        self.assertEqual(render_bar(make_group("a", 300, 300)), "██████████")

    def test_where_to_start(self):
        output = render(
            make_group("Vector", 31, 33),
            make_group("Entity", 65, 517),
            make_group("os", 0, 4),
            make_group("cookie", 0, 2),
            make_group("gmsave", 0, 5),
            make_group("unrated", 0, 3),
            make_group("math", 0, 57),
            difficulty={"os": "Very Easy", "cookie": "Easy", "gmsave": "Hard", "math": "Very Easy"},
        )

        rows = [
            "| 🏁 Almost done | 🌱 Small and easy | 🐘 Biggest gaps |",
            "|---|---|---|",
            "| [Vector](#libraries-vector) · 2 left | [os](#libraries-os) · 4 left · 🔵 Very Easy | [Entity](#libraries-entity) · 452 left |",
            "|  | [cookie](#libraries-cookie) · 2 left · 🟢 Easy | [math](#libraries-math) · 57 left · 🔵 Very Easy |",
            "|  |  | [gmsave](#libraries-gmsave) · 5 left · 🔴 Hard |",
        ]

        self.assertIn("## Where to start\n\n" + "\n".join(rows) + "\n", output)

    def test_starting_point_lists_without_groups_are_left_out(self):
        output = render(make_group("math", 0, 57))
        self.assertIn("| 🐘 Biggest gaps |\n|---|\n| [math](#libraries-math) · 57 left |\n", output)

    def test_generated_notice_is_an_alert(self):
        self.assertIn("\n> [!IMPORTANT]\n> This file is generated", render(make_group("string", 1, 4)))

    def test_no_starting_points_when_everything_is_finished(self):
        self.assertNotIn("Where to start", render(make_group("done", 2, 2)))

    def test_links_are_escaped(self):
        output = render(Group("Globals", "Globals", (make_function("Global.error(lowercase)"),)))
        self.assertIn("(https://gmodwiki.com/Global.error%28lowercase%29)", output)

    def test_method_links_keep_their_colon(self):
        output = render(Group("Classes", "File", (make_function("File:Read"),)))
        self.assertIn("(https://gmodwiki.com/File:Read)", output)

    def test_notes_follow_the_link(self):
        function = make_function("string.old", notes=("deprecated", "known bug"))
        output = render(Group("Libraries", "string", (function,)))

        self.assertIn("(https://gmodwiki.com/string.old) · ⚠️ deprecated · 🐛 known bug\n", output)

    def test_unfinished_group_shows_progress_and_difficulty(self):
        output = render(make_group("Vector", 31, 33), difficulty={"Vector": "Easy"})
        summary = find_summary(output, "Vector")

        self.assertIn("31/33", summary)
        self.assertIn("94%", summary)
        self.assertIn("🟢 Easy", summary)
        self.assertNotIn("✅", summary)

    def test_every_rating_in_use_has_an_icon(self):
        ratings = json.loads(DIFFICULTY_FILE.read_text())
        self.assertLessEqual(set(ratings.values()), set(DIFFICULTY_ICONS))

    def test_every_note_has_an_icon(self):
        self.assertEqual({note for note, _ in NOTE_TAGS}, set(NOTE_ICONS))

    def test_finished_group_shows_a_check_mark_and_no_difficulty(self):
        output = render(make_group("Angle", 18, 18), difficulty={"Angle": "Easy"})
        summary = find_summary(output, "Angle")

        self.assertIn("✅", summary)
        self.assertNotIn("Easy", summary)

    def test_unrated_group_has_no_difficulty_text(self):
        summary = find_summary(render(make_group("Angle", 1, 18)), "Angle")
        self.assertNotIn("difficulty", summary.lower())
        self.assertNotIn("None", summary)

    def test_groups_sort_by_completion_then_size(self):
        output = render(
            make_group("small", 0, 2),
            make_group("large", 0, 9),
            make_group("half", 1, 2),
            make_group("done", 2, 2),
        )

        positions = [output.index(f"<summary><b>{name}</b>") for name in ("done", "half", "large", "small")]
        self.assertEqual(positions, sorted(positions))

    def test_totals_and_section_table(self):
        output = render(make_group("string", 1, 4), make_group("GM hooks", 1, 2, section="Hooks"))

        self.assertIn("2 of 6", output)
        self.assertIn("33.3%", output)
        self.assertIn("| Libraries | 1 | 4 | 25% |", output)
        self.assertIn("| Hooks | 1 | 2 | 50% |", output)

    def test_shows_every_image_in_light_and_dark(self):
        output = render(make_group("string", 1, 4))

        for name in ("total", "groups-grid", "mosaic", "groups"):
            self.assertIn(f'srcset="{name}-dark.svg"', output)
            self.assertIn(f'src="{name}-light.svg"', output)

    def test_output_is_repeatable(self):
        group = make_group("string", 1, 4)
        self.assertEqual(render(group), render(group))


if __name__ == "__main__":
    unittest.main()
