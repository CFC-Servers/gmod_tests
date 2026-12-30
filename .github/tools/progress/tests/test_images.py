import re
import unittest
from xml.etree import ElementTree

from progress.coverage import Coverage, Function, Group
from progress.images import render_images

NAMESPACE = "http://www.w3.org/2000/svg"
PERCENT_SIGN_WIDTH = 26


def make_group(name, tested, total, section="Libraries"):
    functions = tuple(
        Function(f"{name}.f{index}", section, name, (), ("f.lua",) * (index < tested)) for index in range(total)
    )

    return Group(section, name, functions)


def render(*groups):
    return render_images(Coverage(groups, ()))


def find_all(svg, tag):
    return ElementTree.fromstring(svg).iter(f"{{{NAMESPACE}}}{tag}")


SAMPLE = (
    make_group("Globals", 37, 191, section="Globals"),
    make_group("string", 47, 47),
    make_group("util", 2, 79),
    make_group("surface", 0, 5),
    make_group("Vector", 31, 33, section="Classes"),
    make_group("GM hooks", 14, 158, section="Hooks"),
)


class ImageTests(unittest.TestCase):
    def test_names(self):
        names = ("total", "groups-grid", "mosaic", "groups")
        expected = {f"{name}-{theme}.svg" for name in names for theme in ("light", "dark")}

        self.assertEqual(set(render(*SAMPLE)), expected)

    def test_every_image_is_safe_for_github(self):
        for name, svg in render(*SAMPLE).items():
            with self.subTest(name):
                ElementTree.fromstring(svg)

                self.assertNotIn("foreignObject", svg)
                self.assertNotIn("<script", svg)
                self.assertNotIn("http", svg.replace(NAMESPACE, ""))
                self.assertIn("prefers-reduced-motion", svg)
                self.assertIn("<title", svg)
                self.assertIn("<desc", svg)

    def test_sizes(self):
        images = render(*SAMPLE)

        for theme in ("light", "dark"):
            for name in ("total", "groups-grid"):
                root = ElementTree.fromstring(images[f"{name}-{theme}.svg"])
                self.assertEqual((root.get("width"), root.get("height")), ("360", "210"))

            for name in ("mosaic", "groups"):
                root = ElementTree.fromstring(images[f"{name}-{theme}.svg"])
                self.assertEqual(root.get("width"), "840")

    def test_themes_differ(self):
        images = render(*SAMPLE)

        for name in ("total", "groups-grid", "mosaic", "groups"):
            self.assertNotEqual(images[f"{name}-light.svg"], images[f"{name}-dark.svg"])

    def test_total_card_text(self):
        svg = render(*SAMPLE)["total-light.svg"]

        self.assertIn("of Garry’s Mod is tested", svg)
        self.assertIn("131 of 513 server functions", svg)

    def test_grid_has_one_square_per_group_inside_the_card(self):
        for count in (1, 6, 103, 108, 109, 120, 300):
            with self.subTest(count):
                groups = [make_group(f"g{index}", 0, 1) for index in range(count)]
                svg = render(*groups)["groups-grid-light.svg"]
                squares = [rect for rect in find_all(svg, "rect") if rect.get("class") == "cell"]

                self.assertEqual(len(squares), count)
                for square in squares:
                    self.assertLessEqual(float(square.get("x")) + float(square.get("width")), 340)
                    self.assertLessEqual(float(square.get("y")) + float(square.get("height")), 160)

    def test_mosaic_draws_every_function(self):
        svg = render(*SAMPLE)["mosaic-light.svg"]
        paths = list(find_all(svg, "path"))
        cells = sum(path.get("d").count("M") for path in paths if path.get("class") == "cell")
        tested = sum(path.get("d").count("M") for path in paths if "accent" in path.get("class"))

        self.assertEqual((tested, cells), (131, 513))

    def test_total_number_stays_clear_of_the_tagline(self):
        for tested in (0, 148, 999, 1000):
            with self.subTest(tested):
                svg = render(make_group("string", tested, 1000))["total-light.svg"]
                sign = next(text for text in find_all(svg, "text") if text.text == "%")

                self.assertLess(float(sign.get("x")) + PERCENT_SIGN_WIDTH, 165)

    def test_extreme_coverage_renders_everywhere(self):
        for tested in (0, 1000):
            for name, svg in render(make_group("string", tested, 1000)).items():
                with self.subTest(name, tested=tested):
                    ElementTree.fromstring(svg)

    def test_digits_settle_on_the_total(self):
        svg = render(make_group("string", 148, 1000))["total-light.svg"]
        settled = [
            text.text for text in find_all(svg, "text")
            if text.get("y") == "60" and text.get("aria-hidden") is None
        ]

        self.assertEqual("".join(settled), "14.8%")

    def test_group_names_are_escaped(self):
        for tested in (1, 2):
            svg = render(make_group("a<b&c", tested, 2))["groups-light.svg"]

            self.assertIn("a&lt;b&amp;c", svg)
            self.assertIsNotNone(re.search(r"<title", svg))
            ElementTree.fromstring(svg)


if __name__ == "__main__":
    unittest.main()
