#!/usr/bin/env python3
"""
Simple README deduper: keeps the first top-level (`# `) section for a file
and preserves subsequent sections only if their heading text differs.

Usage:
  python3 scripts/clean_readmes.py path/to/README.md [other files...]

This helps remove repeated pasted blocks that were accidentally duplicated.
"""
import sys
import re


def clean_file(path: str) -> None:
    text = open(path, "r", encoding="utf-8").read()

    # Remove leading/trailing fence blocks like ```markdown or ``` to avoid
    # scenarios where READMEs were accidentally wrapped in code fences.
    lines = text.splitlines()
    while lines and re.match(r'^\s*`{3,}.*$', lines[0]):
        lines.pop(0)
    while lines and re.match(r'^\s*`{3,}.*$', lines[-1]):
        lines.pop()
    text = "\n".join(lines)

    # Split into chunks at top-level headings, keep the heading in each chunk
    parts = re.split(r'(?:\n)?(^# [^\n]+)\n', text, flags=re.M)

    # re.split returns: [prelude, heading1, body1, heading2, body2, ...]
    if len(parts) < 3:
        # No top-level headings — nothing to do
        return

    prelude = parts[0]
    chunks = []
    for i in range(1, len(parts), 2):
        heading = parts[i].strip()
        body = parts[i+1]
        chunks.append((heading, body))

    if not chunks:
        return

    seen = set()
    out = [prelude.rstrip()] if prelude.strip() else []

    for heading, body in chunks:
        if heading in seen:
            # skip duplicate top-level heading sections
            continue
        seen.add(heading)
        out.append(heading)
        out.append(body.rstrip())

    new_text = "\n\n".join([p for p in out if p is not None and p != ""]) + "\n"
    open(path, "w", encoding="utf-8").write(new_text)


def main():
    if len(sys.argv) < 2:
        print("Usage: clean_readmes.py FILE [FILE...]")
        return
    for p in sys.argv[1:]:
        try:
            clean_file(p)
            print(f"Cleaned: {p}")
        except Exception as e:
            print(f"Failed: {p}: {e}")


if __name__ == '__main__':
    main()
