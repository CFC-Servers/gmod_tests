from html import escape
from urllib.parse import quote

from progress.coverage import SECTIONS, percent, sort_by_completion

WIKI_URL = "https://gmodwiki.com"
INTRO = "This file is generated from the test files and the wiki, so edits here are overwritten."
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


def render_function(function):
    mark = "x" if function.tested else " "
    url = f"{WIKI_URL}/{quote(function.address, safe=':')}"
    notes = f" _({', '.join(function.notes)})_" if function.notes else ""

    return f"- [{mark}] [`{function.address}`]({url}){notes}"


def render_group(group, difficulty):
    details = [f"{group.tested}/{group.total}", percent(group.tested, group.total)]

    if group.finished:
        details.append("✅")
    elif group.name in difficulty:
        details.append(difficulty[group.name])

    summary = f"<b>{escape(group.name)}</b> · {' · '.join(details)}"
    functions = "\n".join(render_function(function) for function in group.functions)

    return f"<details>\n<summary>{summary}</summary>\n\n{functions}\n\n</details>"


def render_section(coverage, section, difficulty):
    groups = [group for group in coverage.groups if group.section == section]
    blocks = [render_group(group, difficulty) for group in sort_by_completion(groups)]

    return "\n\n".join([f"## {section}", *blocks])


def render_markdown(coverage, difficulty):
    done = percent(coverage.tested, coverage.total, 1)
    total_line = f"**{coverage.tested:,} of {coverage.total:,}** server functions are tested ({done})."
    present = [section for section in SECTIONS if coverage.section(section)[1]]

    parts = [
        "# Progress",
        render_images(),
        total_line,
        INTRO,
        render_section_table(coverage),
        *(render_section(coverage, section, difficulty) for section in present),
    ]

    return "\n\n".join(parts) + "\n"
