from collections import Counter
from html import escape
from itertools import zip_longest
from posixpath import dirname
from urllib.parse import quote

from progress.coverage import SECTIONS, percent, sort_by_completion

WIKI_URL = "https://gmodwiki.com"
REPOSITORY_URL = "https://github.com/CFC-Servers/gmod_tests"
TESTS_PATH = "main/lua/tests/gmod/unit"
BAR_LENGTH = 10
ALMOST_DONE_RATIO = 0.5
SMALL_GROUP_SIZE = 10
EASY_RATINGS = ("Very Easy", "Easy")
STARTING_POINTS = 5
INTRO = "> [!IMPORTANT]\n> This file is generated from the test files and the wiki, so edits here are overwritten."
DIFFICULTY_ICONS = {
    "Very Easy": "🔵",
    "Easy": "🟢",
    "Medium": "🟡",
    "Hard": "🔴",
    "Impossible": "⛔",
}
NOTE_ICONS = {
    "deprecated": "⚠️",
    "internal": "🔒",
    "removed": "🪦",
    "known bug": "🐛",
}
CARDS = (
    ("total", "Share of server functions that are tested, overall and by section"),
    ("groups-grid", "Completion of each library, class and hook group"),
)
LARGE_IMAGES = (
    ("mosaic", "One square per server function, filled when it is tested"),
    ("groups", "Finished and in-progress groups"),
)


def render_picture(name, alt):
    dark_source = f'<source media="(prefers-color-scheme: dark)" srcset="{name}-dark.svg">'
    return f'<picture>{dark_source}<img src="{name}-light.svg" alt="{alt}"></picture>'


def render_images():
    cards = "\n".join(render_picture(name, alt) for name, alt in CARDS)
    large_images = [render_picture(name, alt) for name, alt in LARGE_IMAGES]

    return "\n\n".join([cards, *large_images])


def render_section_table(coverage):
    rows = ["| Section | Tested | Total | Done |", "|---|--:|--:|--:|"]

    for section in SECTIONS:
        tested, total = coverage.section(section)
        if not total: continue

        rows.append(f"| {section} | {tested:,} | {total:,} | {percent(tested, total)} |")

    return "\n".join(rows)


def name_anchors(groups):
    anchors = {}
    uses = Counter()

    for group in groups:
        slug = f"{group.section}-{group.name}".lower().replace(" ", "-")
        uses[slug] += 1
        anchors[group.section, group.name] = slug if uses[slug] == 1 else f"{slug}-{uses[slug]}"

    return anchors


def render_group_link(group, anchors):
    return f"[{group.name}](#{anchors[group.section, group.name]})"


def render_rating(group, difficulty):
    rating = difficulty.get(group.name)
    return f"{DIFFICULTY_ICONS[rating]} {rating}" if rating else ""


def render_bar(group):
    filled = round(BAR_LENGTH * group.tested / group.total)

    if group.tested: filled = max(filled, 1)
    if not group.finished: filled = min(filled, BAR_LENGTH - 1)

    return "█" * filled + "░" * (BAR_LENGTH - filled)


def render_group_table(groups, difficulty, anchors):
    if len(groups) == 1: return ""

    rows = ["| Group | Progress | Left | Difficulty |", "|---|---|--:|---|"]

    for group in groups:
        link = render_group_link(group, anchors)
        progress = f"`{render_bar(group)}` {percent(group.tested, group.total)}"
        status = "✅" if group.finished else render_rating(group, difficulty)

        rows.append(f"| {link} | {progress} | {group.left:,} | {status} |")

    return "\n".join(rows)


def find_almost_done(groups):
    close = [group for group in groups if group.tested / group.total >= ALMOST_DONE_RATIO]
    return sorted(close, key=lambda group: group.left)[:STARTING_POINTS]


def find_small_groups(groups, difficulty):
    small = [
        group
        for group in groups
        if not group.tested and group.total <= SMALL_GROUP_SIZE and difficulty.get(group.name) in EASY_RATINGS
    ]

    return sorted(small, key=lambda group: (EASY_RATINGS.index(difficulty[group.name]), group.total))[:STARTING_POINTS]


def find_biggest_gaps(groups):
    return sorted(groups, key=lambda group: -group.left)[:STARTING_POINTS]


def render_starting_point(group, difficulty, anchors):
    details = [render_group_link(group, anchors), f"{group.left:,} left", render_rating(group, difficulty)]
    return " · ".join(detail for detail in details if detail)


def render_starting_points(coverage, difficulty, anchors):
    unfinished = [group for group in coverage.groups if not group.finished]
    if not unfinished: return []

    lists = {
        "🏁 Almost done": find_almost_done(unfinished),
        "🌱 Small and easy": find_small_groups(unfinished, difficulty),
        "🐘 Biggest gaps": find_biggest_gaps(unfinished),
    }

    columns = [
        [title, *(render_starting_point(group, difficulty, anchors) for group in groups)]
        for title, groups in lists.items()
        if groups
    ]

    header, *rows = [f"| {' | '.join(cells)} |" for cells in zip_longest(*columns, fillvalue="")]
    separator = "|" + "---|" * len(columns)

    return ["## Where to start", "\n".join([header, separator, *rows])]


def render_test_link(tests):
    if len(tests) == 1: return f" · [test]({REPOSITORY_URL}/blob/{TESTS_PATH}/{quote(tests[0])})"
    if tests: return f" · [tests]({REPOSITORY_URL}/tree/{TESTS_PATH}/{quote(dirname(tests[0]))})"

    return ""


def render_function(function):
    mark = "x" if function.tested else " "
    url = f"{WIKI_URL}/{quote(function.address, safe=':')}"
    notes = "".join(f" · {NOTE_ICONS[note]} {note}" for note in function.notes)

    return f"- [{mark}] [`{function.address}`]({url}){render_test_link(function.tests)}{notes}"


def render_functions(group):
    untested = [render_function(function) for function in group.functions if not function.tested]
    tested = [render_function(function) for function in group.functions if function.tested]
    if not untested or not tested: return "\n".join(untested + tested)

    summary = f"<summary>✅ {len(tested):,} tested</summary>"
    dropdown = ["<details>", summary, "", *tested, "", "</details>"]

    return "\n".join([*untested, "", *dropdown])


def render_group(group, difficulty, anchors):
    details = [f"{group.tested}/{group.total}", percent(group.tested, group.total)]

    if group.finished:
        details.append("✅")
    elif group.name in difficulty:
        details.append(render_rating(group, difficulty))

    summary = f"<b>{escape(group.name)}</b> · {' · '.join(details)}"
    anchor = anchors[group.section, group.name]

    return f'<details id="{anchor}">\n<summary>{summary}</summary>\n\n{render_functions(group)}\n\n</details>'


def render_section(coverage, section, difficulty, anchors):
    groups = sort_by_completion(group for group in coverage.groups if group.section == section)
    table = render_group_table(groups, difficulty, anchors)
    blocks = [render_group(group, difficulty, anchors) for group in groups]

    return "\n\n".join(part for part in (f"## {section}", table, *blocks) if part)


def render_markdown(coverage, difficulty):
    done = percent(coverage.tested, coverage.total, 1)
    total_line = f"**{coverage.tested:,} of {coverage.total:,}** server functions are tested ({done})."
    anchors = name_anchors(coverage.groups)
    present = [section for section in SECTIONS if coverage.section(section)[1]]

    parts = [
        "# Progress",
        render_images(),
        total_line,
        INTRO,
        render_section_table(coverage),
        *render_starting_points(coverage, difficulty, anchors),
        *(render_section(coverage, section, difficulty, anchors) for section in present),
    ]

    return "\n\n".join(parts) + "\n"
