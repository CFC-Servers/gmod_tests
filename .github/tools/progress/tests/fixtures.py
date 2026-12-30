import json
import zipfile


def make_page(address, kind="libraryfunc", tags="realm-server", extra="", full_name=None):
    parent, name = (full_name or address).replace(":", ".").split(".")
    markup = f'<function name="{name}" parent="{parent}" type="{kind}">{extra}</function>'

    return {"address": address, "tags": tags, "markup": markup}


def write_archive(path, pages):
    with zipfile.ZipFile(path, "w") as archive:
        for index, page in enumerate(pages):
            archive.writestr(f"build/cache/gmod/{index}.json", json.dumps(page))


def write_test(root, path, group_name):
    file = root / path
    file.parent.mkdir(parents=True, exist_ok=True)
    file.write_text(f'return {{\n    groupName = "{group_name}",\n}}\n')
