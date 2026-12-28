"""Resolve generated TOC entries for both packaging and installation."""
import re

FLAVORS = ("Vanilla", "TBC", "Wrath", "Cata", "Mists", "Forever")


def baked_path(flavor: str, line: str) -> str:
    """Return a normalized payload path, checking that the locale condition matches the file.

    Callers pass only src/baked/ lines with forward slashes. Every shipped language must
    be in the archive, independent of the client that will eventually open it.
    """
    if line == f"src/baked/{flavor}.lua":
        return line
    path, _, condition = line.partition(" ")
    match = re.fullmatch(r"src/baked/(\w+)/([a-z]{2}[A-Z]{2})\.lua", path)
    if not match or match[1] != flavor or condition != f"[AllowLoadTextLocale {match[2]}]":
        raise ValueError(f"invalid {flavor} payload entry: {line}")
    return path
