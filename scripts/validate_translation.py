#!/usr/bin/env python3
"""Validate TranslationCassetteBeasts translation.csv and Godot mod integrity."""

from __future__ import annotations

import csv
import io
import os
import re
import sys
from pathlib import Path

BBCODE_TAGS = frozenset(
    {
        "b",
        "i",
        "u",
        "s",
        "code",
        "center",
        "right",
        "fill",
        "indent",
        "url",
        "color",
        "font",
        "wave",
        "tornado",
        "shake",
        "fade",
        "rainbow",
        "table",
        "cell",
        "hint",
    }
)
BBCODE_PATTERN = re.compile(r"\[(/?)([a-zA-Z]+)(?:[=\s][^\]]*)?\]")
MALFORMED_BBCODE_PATTERN = re.compile(
    r"\[/?(?:" + "|".join(sorted(BBCODE_TAGS)) + r")\b[^\]]*$"
)

REQUIRED_FILES = (
    "metadata.tres",
    "translation.csv",
    "ModContentInfo.gd",
    "LanguageMenuHook.gd",
    "UkButton.gd",
    "SideManager.gd",
    "CassetteMaterials.gd",
)
REQUIRED_DIRS = ("fonts", "materials")


def check_braces(text: str) -> bool:
    depth = 0
    for ch in text:
        if ch == "{":
            depth += 1
        elif ch == "}":
            depth -= 1
            if depth < 0:
                return False
    return depth == 0


def check_bbcode(text: str) -> tuple[str | None, bool]:
    """Return (hard_error, has_unclosed_tag).

    Godot RichTextLabel allows a tag like [shake ...] to remain open until the end
    of the line, so unclosed tags are treated as non-blocking warnings unless the
    same tag is opened twice without closing (e.g. missing '/' in closing tag) or
    a tag bracket is malformed.
    """
    if MALFORMED_BBCODE_PATTERN.search(text):
        return "malformed BBCode tag (missing closing ']')", False

    stack: list[str] = []
    for match in BBCODE_PATTERN.finditer(text):
        is_closing = bool(match.group(1))
        tag = match.group(2).lower()
        if tag not in BBCODE_TAGS:
            continue
        if is_closing:
            if not stack:
                return f"unexpected closing tag [/{tag}]", False
            if stack[-1] != tag:
                return f"mismatched tag [/{tag}] (expected [/{stack[-1]}])", False
            stack.pop()
        else:
            if stack and stack[-1] == tag:
                return f"duplicate nested [{tag}] (missing '/' in closing tag?)", False
            stack.append(tag)
    return None, bool(stack)


def validate_mod_files(root: Path, errors: list[str]) -> None:
    for rel in REQUIRED_FILES:
        if not (root / rel).is_file():
            errors.append(f"Missing required mod file: {rel}")
    for rel in REQUIRED_DIRS:
        folder = root / rel
        if not folder.is_dir() or not any(folder.iterdir()):
            errors.append(f"Missing or empty required mod directory: {rel}/")

    metadata_path = root / "metadata.tres"
    if metadata_path.is_file():
        content = metadata_path.read_text(encoding="utf-8")
        for field in ("id =", "name =", "version_string ="):
            if field not in content:
                errors.append(f"metadata.tres is missing required field '{field.strip()}'")


def validate_csv(root: Path, errors: list[str]) -> tuple[int, dict[str, int]]:
    csv_path = root / "translation.csv"
    warnings = {
        "unclosed_bbcode": 0,
        "double_spaces": 0,
        "straight_quotes": 0,
        "interrobang_order": 0,
    }
    if not csv_path.is_file():
        return 0, warnings

    seen_keys: dict[str, int] = {}
    row_count = 0

    try:
        raw = csv_path.read_text(encoding="utf-8")
    except UnicodeDecodeError as exc:
        errors.append(f"translation.csv is not valid UTF-8: {exc}")
        return 0, warnings

    reader = csv.reader(io.StringIO(raw, newline=""))
    header = next(reader, None)
    if header != ["key", "uk"]:
        errors.append(f"Unexpected CSV header: {header!r} (expected ['key', 'uk'])")
        return 0, warnings

    for row_no, row in enumerate(reader, start=2):
        if not row:
            continue
        row_count += 1
        if len(row) != 2:
            errors.append(f"Row {row_no}: expected 2 columns, got {len(row)}")
            continue

        key, text = row
        if not key.strip():
            errors.append(f"Row {row_no}: empty translation key")
            continue

        if key in seen_keys:
            errors.append(f"Row {row_no}: duplicate key '{key}' (first seen on row {seen_keys[key]})")
        else:
            seen_keys[key] = row_no

        if not text.strip():
            errors.append(f"Row {row_no} ({key}): empty translation text")
            continue

        if not check_braces(text):
            errors.append(f"Row {row_no} ({key}): unbalanced '{{}}' placeholder braces")

        bbcode_error, has_unclosed = check_bbcode(text)
        if bbcode_error:
            errors.append(f"Row {row_no} ({key}): {bbcode_error}")
        elif has_unclosed:
            warnings["unclosed_bbcode"] += 1

        if "  " in text:
            warnings["double_spaces"] += 1
        if '"' in text:
            warnings["straight_quotes"] += 1
        if "!?" in text:
            warnings["interrobang_order"] += 1

    return row_count, warnings


def write_summary(row_count: int, errors: list[str], warnings: dict[str, int]) -> None:
    lines = [
        "### Cassette Beasts Translation Validation",
        "",
        f"- **Rows checked:** {row_count}",
        f"- **Critical errors:** {len(errors)}",
        "",
        "#### Style Warnings (non-blocking)",
        "",
        "| Check | Count |",
        "|---|---:|",
        f"| Unclosed whole-line BBCode tags | {warnings['unclosed_bbcode']} |",
        f"| Double spaces (`  `) | {warnings['double_spaces']} |",
        f"| Straight quotes (`\"`) | {warnings['straight_quotes']} |",
        f"| `!?` sequences | {warnings['interrobang_order']} |",
    ]
    text = "\n".join(lines) + "\n"
    print(text)
    summary_path = os.environ.get("GITHUB_STEP_SUMMARY")
    if summary_path:
        with open(summary_path, "a", encoding="utf-8") as fh:
            fh.write(text)


def main() -> int:
    root = Path(__file__).resolve().parent.parent
    errors: list[str] = []

    validate_mod_files(root, errors)
    row_count, warnings = validate_csv(root, errors)
    write_summary(row_count, errors, warnings)

    if errors:
        for err in errors[:50]:
            print(f"::error::{err}", file=sys.stderr)
        if len(errors) > 50:
            print(f"... and {len(errors) - 50} more errors", file=sys.stderr)
        return 1

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
