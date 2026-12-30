import unittest

from progress.coverage import Coverage, Function, Group
from progress.markdown import render_markdown


def make_function(address, tested=False, notes=()):
    return Function(address, "Libraries", "string", notes, tested)


def make_group(name, tested, total, section="Libraries"):
    functions = tuple(make_function(f"{name}.f{index}", index < tested) for index in range(total))
    return Group(section, name, functions)


def render(*groups, difficulty=None):
    return render_markdown(Coverage(groups, ()), difficulty or {})


def find_summary(output, name):
    lines = output.splitlines()
    return next(line for line in lines if "<summary>" in line and f"<b>{name}</b>" in line)


class MarkdownTests(unittest.TestCase):
    def test_checkboxes_link_to_the_wiki(self):
        functions = (make_function("string.rep", tested=True), make_function("string.sub"))
        output = render(Group("Libraries", "string", functions))

        self.assertIn("- [x] [`string.rep`](https://gmodwiki.com/string.rep)\n", output)
        self.assertIn("- [ ] [`string.sub`](https://gmodwiki.com/string.sub)\n", output)

    def test_links_are_escaped(self):
        output = render(Group("Globals", "Globals", (make_function("Global.error(lowercase)"),)))
        self.assertIn("(https://gmodwiki.com/Global.error%28lowercase%29)", output)

    def test_method_links_keep_their_colon(self):
        output = render(Group("Classes", "File", (make_function("File:Read"),)))
        self.assertIn("(https://gmodwiki.com/File:Read)", output)

    def test_notes_follow_the_link(self):
        function = make_function("string.old", notes=("deprecated", "known bug"))
        output = render(Group("Libraries", "string", (function,)))

        self.assertIn("(https://gmodwiki.com/string.old) _(deprecated, known bug)_\n", output)

    def test_unfinished_group_shows_progress_and_difficulty(self):
        output = render(make_group("Vector", 31, 33), difficulty={"Vector": "Easy"})
        summary = find_summary(output, "Vector")

        self.assertIn("31/33", summary)
        self.assertIn("94%", summary)
        self.assertIn("Easy", summary)
        self.assertNotIn("✅", summary)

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

        positions = [output.index(f"<b>{name}</b>") for name in ("done", "half", "large", "small")]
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
