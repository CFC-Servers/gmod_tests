#!/usr/bin/env python3

import re
import sys

# Discord allows 4096 characters per embed, shared by up to 4 branches
MAX_OUTPUT_LENGTH = 900
MAX_REASON_LENGTH = 200

ERROR_PATTERN = re.compile(r"^::error file=.*?,line=(-?\d+)::(.*)$")


def shorten(text, limit):
    return text if len(text) <= limit else text[:limit - 3] + "..."


def read_failures(lines):
    parsing_active = False
    group = None
    failures = []

    for line in lines:
        line = line.rstrip()

        if line == "Test failures:":
            parsing_active = True
            continue

        if not parsing_active:
            continue

        if line.startswith("engine.CloseServer has beeen called!"):
            break

        if line.startswith("=== "):
            group = line
        elif line.startswith("FAIL ["):
            failures.append([group, line])
        elif failures and (match := ERROR_PATTERN.match(line)):
            line_number, reason = match.groups()
            failures[-1].append(f"    line {line_number}: {shorten(reason, MAX_REASON_LENGTH)}")

    return failures


def format_failures(failures):
    output = ""
    last_group = None

    for index, (group, *details) in enumerate(failures):
        entry = "\n".join(details) + "\n"
        if group != last_group:
            entry = f"\n{group}\n{entry}"
            last_group = group

        # The workflow prints this with printf %b, which expands backslashes
        entry = entry.replace("\\", "\\\\")

        if output and len(output) + len(entry) > MAX_OUTPUT_LENGTH:
            return f"{output}\n...and {len(failures) - index} more"

        output += entry

    return output


if __name__ == "__main__":
    print(format_failures(read_failures(sys.stdin)).strip("\n"))
