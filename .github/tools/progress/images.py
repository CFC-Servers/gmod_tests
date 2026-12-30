from dataclasses import dataclass
from html import escape

from progress.coverage import SECTIONS, percent, sort_by_completion


@dataclass(frozen=True)
class Theme:
    ink: str
    muted: str
    accent: str
    track: str
    background: str
    border: str
    shades: tuple


THEMES = {
    "light": Theme(
        ink="#1f2328",
        muted="#59636e",
        accent="#257de0",
        track="#dce8f8",
        background="#ffffff",
        border="#d1d9e0",
        shades=("#e4e9ef", "#b5d2f6", "#79aeef", "#3f8be4", "#1459ad"),
    ),
    "dark": Theme(
        ink="#f0f6fc",
        muted="#9198a1",
        accent="#338ced",
        track="#17304f",
        background="#0d1117",
        border="#3d444d",
        shades=("rgba(240,246,252,.1)", "#173a63", "#215a9c", "#2f7fd6", "#6db3ff"),
    ),
}

FONT = '-apple-system,BlinkMacSystemFont,"Segoe UI","Noto Sans",Helvetica,Arial,sans-serif'
EASING = "cubic-bezier(.2,0,0,1)"

CARD_WIDTH = 360
CARD_HEIGHT = 210
CARD_LEFT = 20
CARD_RIGHT = 340
WIDE_WIDTH = 840

DIGIT_WIDTH = 28
DIGIT_ROLL = 54
POINT_WIDTH = 11
NUMBER_BASELINE = 60

GRID_TOP = 52
GRID_HEIGHT = 108
GRID_ROWS = 6
GRID_FILL = 14 / 18

MOSAIC_PITCH = 8
MOSAIC_CELL = 6
MOSAIC_COLUMNS = WIDE_WIDTH // MOSAIC_PITCH

FINISHED_COLUMNS = 4
FINISHED_WIDTH = 204
FINISHED_GAP = 8
FINISHED_PITCH = 40
STARTED_WIDTH = 404
STARTED_GAP = 32
STARTED_PITCH = 42


def render_svg(theme, width, height, title, description, body):
    size = f'viewBox="0 0 {width} {height}" width="{width}" height="{height}"'
    label = 'role="img" aria-labelledby="title description"'

    return f"""<svg xmlns="http://www.w3.org/2000/svg" {size} {label}>
<title id="title">{escape(title)}</title>
<desc id="description">{escape(description)}</desc>
<style>
text {{ font-family: {FONT}; font-size: 15px; font-variant-numeric: tabular-nums; fill: {theme.ink}; }}
.muted {{ fill: {theme.muted}; }}
.bold {{ font-weight: 600; }}
.label {{ font-size: 14px; }}
.small {{ font-size: 12px; }}
.number {{ font-size: 48px; font-weight: 600; }}
.sign {{ font-size: 26px; font-weight: 600; }}
.accent {{ fill: {theme.accent}; }}
.track {{ fill: {theme.track}; }}
.cell {{ fill: {theme.shades[0]}; }}
.grow {{ animation: grow 1s {EASING} both; }}
.fade {{ animation: fade .3s ease-out both; }}
.roll {{ animation: roll 1.1s {EASING} both; }}
@keyframes grow {{ from {{ transform: translateX(var(--from)); }} }}
@keyframes fade {{ from {{ opacity: 0; }} }}
@keyframes roll {{ from {{ transform: translateY(var(--from)); }} }}
@media (prefers-reduced-motion: reduce) {{ * {{ animation: none !important; }} }}
</style>
{body}
</svg>
"""


def render_card(theme, title, description, body):
    border = (
        f'<rect x=".5" y=".5" width="{CARD_WIDTH - 1}" height="{CARD_HEIGHT - 1}" rx="8" '
        f'fill="{theme.background}" stroke="{theme.border}"/>'
    )

    return render_svg(theme, CARD_WIDTH, CARD_HEIGHT, title, description, border + body)


def render_text(x, y, text, classes="", end=False):
    anchor = ' text-anchor="end"' if end else ""
    return f'<text class="{classes}" x="{x}" y="{y}"{anchor}>{escape(text)}</text>'


def render_bar(name, x, y, width, height, ratio, delay):
    filled = max(width * ratio, height) if ratio else 0
    clip = f"bar-{name}"
    radius = height / 2

    return (
        f'<clipPath id="{clip}"><rect x="{x}" y="{y}" width="{width}" height="{height}" rx="{radius}"/></clipPath>'
        f'<g clip-path="url(#{clip})">'
        f'<rect class="track" x="{x}" y="{y}" width="{width}" height="{height}"/>'
        f'<rect class="accent grow" style="--from:{-filled:.1f}px;animation-delay:{delay}ms" '
        f'x="{x}" y="{y}" width="{filled:.1f}" height="{height}" rx="{radius}"/>'
        "</g>"
    )


def completion(tested, total):
    return tested / total if total else 0


def describe_total(coverage):
    sections = []
    for section in SECTIONS:
        tested, total = coverage.section(section)
        sections.append(f"{section} {tested:,} of {total:,}")

    return f"{coverage.tested:,} of {coverage.total:,} server functions tested. {', '.join(sections)}."


def render_digit(digit, x, delay):
    center = x + DIGIT_WIDTH / 2
    texts = []

    for value in range(digit + 1):
        y = NUMBER_BASELINE - (digit - value) * DIGIT_ROLL
        hidden = "" if value == digit else ' aria-hidden="true"'
        texts.append(f'<text class="number" x="{center}" y="{y}" text-anchor="middle"{hidden}>{value}</text>')

    style = f"--from:{digit * DIGIT_ROLL}px;animation-delay:{delay}ms"

    return f'<g class="roll" style="{style}">{"".join(texts)}</g>'


def render_number(coverage):
    digits = 0 if coverage.tested == coverage.total else 1
    number = percent(coverage.tested, coverage.total, digits).rstrip("%")
    x = CARD_LEFT - 1
    delay = 0
    parts = []

    for character in number:
        if character == ".":
            center = x + POINT_WIDTH / 2
            parts.append(f'<text class="number" x="{center}" y="{NUMBER_BASELINE}" text-anchor="middle">.</text>')
            x += POINT_WIDTH
            continue

        parts.append(render_digit(int(character), x, delay))
        x += DIGIT_WIDTH
        delay += 100

    parts.append(render_text(x + 3, NUMBER_BASELINE, "%", "muted sign"))
    clip = '<clipPath id="number"><rect x="16" y="16" width="170" height="52"/></clipPath>'

    return f'{clip}<g clip-path="url(#number)">{"".join(parts)}</g>'


def render_total(coverage, theme):
    functions = f"{coverage.tested:,} of {coverage.total:,} server functions"
    parts = [
        render_number(coverage),
        render_text(CARD_RIGHT, 41, "of Garry’s Mod is tested", "bold label", end=True),
        render_text(CARD_RIGHT, 59, functions, "muted small", end=True),
    ]

    for index, section in enumerate(SECTIONS):
        tested, total = coverage.section(section)
        y = 101 + index * 28
        delay = 200 + index * 100

        parts.append(render_text(CARD_LEFT, y, section, "small"))
        parts.append(render_bar(index, 88, y - 8, 204, 8, completion(tested, total), delay))
        parts.append(render_text(CARD_RIGHT, y, percent(tested, total), "bold small", end=True))

    return render_card(theme, "Test coverage", describe_total(coverage), "".join(parts))


def find_shade(group):
    if group.finished: return 4
    if not group.tested: return 0

    ratio = completion(group.tested, group.total)
    if ratio >= 0.75: return 3
    if ratio >= 0.25: return 2

    return 1


def fit_grid(count):
    available_width = CARD_RIGHT - CARD_LEFT
    rows = GRID_ROWS

    while True:
        pitch = GRID_HEIGHT / rows
        size = pitch * GRID_FILL
        columns = -(-count // rows)
        used_width = (columns - 1) * pitch + size
        if used_width <= available_width: return rows, pitch, size

        rows += 1


def render_grid_legend(theme):
    swatches = [
        f'<rect x="{86 + index * 16}" y="177" width="12" height="12" rx="3" fill="{shade}"/>'
        for index, shade in enumerate(theme.shades)
    ]

    untouched = render_text(CARD_LEFT, 188, "Untouched", "muted small")
    finished = render_text(172, 188, "Finished", "muted small")

    return untouched + "".join(swatches) + finished


def render_groups_grid(coverage, theme):
    groups = sort_by_completion(coverage.groups)
    finished = sum(group.finished for group in groups)
    heading = f"{finished} of {len(groups)} finished"
    rows, pitch, size = fit_grid(len(groups))

    parts = [
        render_text(CARD_LEFT, 35, heading, "bold label"),
        render_text(CARD_RIGHT, 35, "libraries, classes, hooks", "muted small", end=True),
    ]

    for index, group in enumerate(groups):
        column, row = divmod(index, rows)
        x = CARD_LEFT + column * pitch
        y = GRID_TOP + row * pitch
        shape = f'x="{x:.2f}" y="{y:.2f}" width="{size:.2f}" height="{size:.2f}" rx="3"'
        parts.append(f'<rect class="cell" {shape}/>')

        shade = find_shade(group)
        if shade:
            delay = 200 + column * 90 + row * 25
            style = f"animation-delay:{delay}ms"
            parts.append(f'<rect class="fade" style="{style}" {shape} fill="{theme.shades[shade]}"/>')

    parts.append(render_grid_legend(theme))
    description = f"{heading}. One square per library, class or hook group, darker or brighter as it nears completion."

    return render_card(theme, "Finished libraries and classes", description, "".join(parts))


def render_mosaic_cells(groups, top):
    cells = [index < group.tested for group in groups for index in range(group.total)]
    rows = -(-len(cells) // MOSAIC_COLUMNS)
    every_cell = []
    tested_columns = {}

    for index, tested in enumerate(cells):
        column, row = divmod(index, rows)
        x = column * MOSAIC_PITCH
        y = top + row * MOSAIC_PITCH
        square = f"M{x} {y}h{MOSAIC_CELL}v{MOSAIC_CELL}h-{MOSAIC_CELL}z"

        every_cell.append(square)
        if tested:
            tested_columns.setdefault(column, []).append(square)

    parts = [f'<path class="cell" d="{"".join(every_cell)}"/>']
    for column, squares in tested_columns.items():
        delay = 150 + column * 14
        parts.append(f'<path class="accent fade" style="animation-delay:{delay}ms" d="{"".join(squares)}"/>')

    return "".join(parts), rows * MOSAIC_PITCH


def render_mosaic(coverage, theme):
    parts = []
    y = 0

    for section in SECTIONS:
        groups = [group for group in coverage.groups if group.section == section]
        if not groups: continue

        tested, total = coverage.section(section)
        parts.append(render_text(0, y + 15, section, "bold"))
        parts.append(render_text(WIDE_WIDTH - 2, y + 15, f"{tested:,} / {total:,}", "muted", end=True))
        y += 26

        cells, height = render_mosaic_cells(sort_by_completion(groups), y)
        parts.append(cells)
        y += height + 18

    description = f"{describe_total(coverage)} One square per function, filled when tested."

    return render_svg(theme, WIDE_WIDTH, y - 14, "Every server function", description, "".join(parts))


def render_finished_group(group, index, top, theme):
    row, column = divmod(index, FINISHED_COLUMNS)
    x = column * (FINISHED_WIDTH + FINISHED_GAP)
    y = top + row * FINISHED_PITCH
    baseline = y + 21

    return (
        f'<g class="fade" style="animation-delay:{index * 40}ms">'
        f'<rect class="track" x="{x}" y="{y}" width="{FINISHED_WIDTH}" height="32" rx="8"/>'
        f'<path d="M{x + 12} {y + 16.5}l3.5 3.5 7-7.5" fill="none" stroke="{theme.accent}" '
        'stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>'
        + render_text(x + 31, baseline, group.name, "bold label")
        + render_text(x + FINISHED_WIDTH - 12, baseline, f"{group.total:,}", "muted label", end=True)
        + "</g>"
    )


def render_started_group(group, index, rows, top):
    column, row = divmod(index, rows)
    x = column * (STARTED_WIDTH + STARTED_GAP)
    y = top + row * STARTED_PITCH
    right = x + STARTED_WIDTH
    ratio = completion(group.tested, group.total)
    counts = f"{group.tested:,} / {group.total:,}"

    return (
        render_text(x, y, group.name, "label")
        + render_text(right - 52, y, counts, "muted label", end=True)
        + render_text(right, y, percent(group.tested, group.total), "bold label", end=True)
        + render_bar(index, x, y + 9, STARTED_WIDTH, 6, ratio, 200 + index * 50)
    )


def describe_groups(finished, started):
    finished_names = ", ".join(group.name for group in finished) or "none"
    started_names = ", ".join(f"{group.name} {group.tested} of {group.total}" for group in started) or "none"

    return f"Finished: {finished_names}. In progress: {started_names}."


def render_groups(coverage, theme):
    groups = sort_by_completion(coverage.groups)
    finished = [group for group in groups if group.finished]
    started = [group for group in groups if group.tested and not group.finished]
    untouched = len(groups) - len(finished) - len(started)

    parts = [
        render_text(0, 16, "Finished", "bold"),
        render_text(WIDE_WIDTH, 16, f"{len(finished)} of {len(groups)}", "muted", end=True),
    ]

    y = 32
    for index, group in enumerate(finished):
        parts.append(render_finished_group(group, index, y, theme))

    y += -(-len(finished) // FINISHED_COLUMNS) * FINISHED_PITCH + 30
    counts = f"{len(started)} started, {untouched} untouched"
    parts.append(render_text(0, y, "In progress", "bold"))
    parts.append(render_text(WIDE_WIDTH, y, counts, "muted", end=True))

    y += 30
    rows = -(-len(started) // 2)
    for index, group in enumerate(started):
        parts.append(render_started_group(group, index, rows, y))

    height = y + rows * STARTED_PITCH - 18
    description = describe_groups(finished, started)

    return render_svg(theme, WIDE_WIDTH, height, "Coverage by library and class", description, "".join(parts))


RENDERERS = {
    "total": render_total,
    "groups-grid": render_groups_grid,
    "mosaic": render_mosaic,
    "groups": render_groups,
}


def render_images(coverage):
    return {
        f"{name}-{theme_name}.svg": render(coverage, theme)
        for name, render in RENDERERS.items()
        for theme_name, theme in THEMES.items()
    }
