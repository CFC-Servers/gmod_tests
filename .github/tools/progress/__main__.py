import argparse
import io
import json
from pathlib import Path
from urllib.request import Request, urlopen

from progress.coverage import build_coverage, percent, read_pages
from progress.images import render_images
from progress.markdown import render_markdown

ARCHIVE_URL = "https://storage.gmodwiki.com/build_cache.zip"
DOWNLOAD_TIMEOUT = 60
MINIMUM_FUNCTIONS = 1000
USER_AGENT = "Mozilla/5.0 (compatible; progress-tracker)"
DIFFICULTY_FILE = Path(__file__).with_name("difficulty.json")


def download_archive():
    request = Request(ARCHIVE_URL, headers={"User-Agent": USER_AGENT})

    with urlopen(request, timeout=DOWNLOAD_TIMEOUT) as response:
        return io.BytesIO(response.read())


def parse_arguments(arguments):
    parser = argparse.ArgumentParser(prog="progress")
    parser.add_argument("--tests", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--archive", type=Path)

    return parser.parse_args(arguments)


def print_unrated(coverage, difficulty):
    unrated = [group.name for group in coverage.groups if not group.finished and group.name not in difficulty]
    if unrated:
        print(f"{len(unrated)} groups without a difficulty: {', '.join(unrated)}")


def print_summary(coverage):
    done = percent(coverage.tested, coverage.total, 1)
    print(f"{coverage.tested} of {coverage.total} server functions tested ({done})")

    if not coverage.unmatched: return

    print(f"{len(coverage.unmatched)} test files match no counted wiki page:")
    for path in coverage.unmatched:
        print(f"  {path}")


def main(arguments=None):
    options = parse_arguments(arguments)
    pages = read_pages(options.archive or download_archive())
    coverage = build_coverage(pages, options.tests)

    if coverage.total < MINIMUM_FUNCTIONS:
        raise ValueError(f"Wiki has {coverage.total} server functions, expected at least {MINIMUM_FUNCTIONS}")

    difficulty = json.loads(DIFFICULTY_FILE.read_text(encoding="utf-8"))

    files = {"PROGRESS.md": render_markdown(coverage, difficulty), **render_images(coverage)}

    options.output.mkdir(parents=True, exist_ok=True)
    for name, content in files.items():
        (options.output / name).write_text(content, encoding="utf-8")

    print_summary(coverage)
    print_unrated(coverage, difficulty)


if __name__ == "__main__":
    main()
