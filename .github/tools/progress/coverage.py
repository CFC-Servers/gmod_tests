import json
import re
import zipfile
from collections import defaultdict
from dataclasses import dataclass

SECTIONS = ("Globals", "Libraries", "Classes", "Hooks")

PAGE_DIRECTORY = "build/cache/gmod/"
MINIMUM_PAGES = 5000
COUNTED_TYPES = {"libraryfunc", "classfunc", "hook", "libraryfield"}
METHOD_TYPES = {"classfunc", "hook"}
NOTE_TAGS = (
    ("deprecated", "<deprecated"),
    ("internal", "<internal"),
    ("removed", "<removed"),
    ("known bug", "<bug"),
)

FUNCTION_PATTERN = re.compile(r"<function([^>]*)>")
ATTRIBUTE_PATTERN = re.compile(r'(\w+)="([^"]*)"')
GROUP_NAME_PATTERN = re.compile(r'groupName\s*=\s*"([^"]*)"')


@dataclass(frozen=True)
class Function:
    address: str
    section: str
    parent: str
    notes: tuple
    tests: tuple

    @property
    def tested(self):
        return bool(self.tests)


@dataclass(frozen=True)
class Group:
    section: str
    name: str
    functions: tuple

    @property
    def tested(self):
        return sum(function.tested for function in self.functions)

    @property
    def total(self):
        return len(self.functions)

    @property
    def left(self):
        return self.total - self.tested

    @property
    def finished(self):
        return self.tested == self.total


@dataclass(frozen=True)
class Coverage:
    groups: tuple
    unmatched: tuple

    @property
    def tested(self):
        return sum(group.tested for group in self.groups)

    @property
    def total(self):
        return sum(group.total for group in self.groups)

    def section(self, name):
        groups = [group for group in self.groups if group.section == name]
        tested = sum(group.tested for group in groups)
        total = sum(group.total for group in groups)

        return tested, total


def percent(tested, total, digits=0):
    if tested == 0: return f"{0:.{digits}f}%"
    if tested == total: return f"{100:.{digits}f}%"

    step = 10 ** -digits
    value = 100 * tested / total
    clamped = min(max(value, step), 100 - step)

    return f"{clamped:.{digits}f}%"


def sort_by_completion(groups):
    return sorted(groups, key=lambda group: (-group.tested / group.total, -group.total, group.name))


def read_pages(archive, *, minimum=MINIMUM_PAGES):
    pages = {}

    with zipfile.ZipFile(archive) as wiki:
        for name in wiki.namelist():
            if not (name.startswith(PAGE_DIRECTORY) and name.endswith(".json")): continue

            page = json.loads(wiki.read(name))
            if isinstance(page, dict) and "markup" in page:
                pages[page["address"]] = page

    if len(pages) < minimum:
        raise ValueError(f"Wiki archive has {len(pages)} pages, expected at least {minimum}")

    return pages


def find_section(kind, parent):
    if kind == "hook": return "Hooks"
    if kind == "classfunc": return "Classes"
    if parent == "Global": return "Globals"

    return "Libraries"


def name_group(section, parent):
    if section == "Globals": return "Globals"
    if section == "Hooks": return f"{parent} hooks"

    return parent


def read_attributes(page):
    match = FUNCTION_PATTERN.search(page["markup"])
    return dict(ATTRIBUTE_PATTERN.findall(match[1])) if match else {}


def is_counted(page, attributes):
    has_counted_type = attributes.get("type") in COUNTED_TYPES
    return has_counted_type and "realm-server" in page["tags"].split()


def read_full_name(attributes):
    separator = ":" if attributes["type"] in METHOD_TYPES else "."
    return f"{attributes['parent']}{separator}{attributes['name']}"


def parse_function(page, attributes, tests):
    parent = attributes["parent"]

    return Function(
        address=page["address"],
        section=find_section(attributes["type"], parent),
        parent=parent,
        notes=tuple(note for note, tag in NOTE_TAGS if tag in page["markup"]),
        tests=tests,
    )


def read_group_name(file):
    match = GROUP_NAME_PATTERN.search(file.read_text(encoding="utf-8", errors="replace"))
    if not match: return None

    name = match[1]

    return f"Global.{name[len('Global:'):]}" if name.startswith("Global:") else name


def find_split_address(path):
    directories = path.parts[:-1]

    if len(directories) == 2 and directories[0] == "globals":
        return f"Global.{directories[1]}"
    if len(directories) == 3 and directories[0] == "libraries":
        return f"{directories[1]}.{directories[2]}"

    return None


def map_names_to_addresses(counted):
    addresses = {address: address for address in counted}
    full_names = {read_full_name(attributes): address for address, attributes in counted.items()}

    return {**addresses, **full_names}


def match_tests(tests_dir, addresses):
    tests = defaultdict(list)
    unmatched = []

    for file in sorted(tests_dir.rglob("*.lua")):
        path = file.relative_to(tests_dir)
        candidates = (read_group_name(file), find_split_address(path))
        address = next((addresses[name] for name in candidates if name in addresses), None)

        if address:
            tests[address].append(path.as_posix())
        else:
            unmatched.append(path.as_posix())

    return tests, tuple(sorted(unmatched))


def build_coverage(pages, tests_dir):
    parsed = {address: read_attributes(page) for address, page in pages.items()}
    counted = {
        address: attributes
        for address, attributes in parsed.items()
        if is_counted(pages[address], attributes)
    }

    addresses = map_names_to_addresses(counted)
    tests, unmatched = match_tests(tests_dir, addresses)

    members = defaultdict(list)
    for address, attributes in counted.items():
        function = parse_function(pages[address], attributes, tuple(tests.get(address, ())))
        members[function.section, function.parent].append(function)

    groups = []
    for section, parent in sorted(members, key=lambda key: (SECTIONS.index(key[0]), key[1])):
        functions = sorted(
            members[section, parent],
            key=lambda function: (function.address.lower(), function.address),
        )

        groups.append(Group(section, name_group(section, parent), tuple(functions)))

    return Coverage(tuple(groups), unmatched)
