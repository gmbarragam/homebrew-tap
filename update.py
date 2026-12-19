#!/usr/bin/env python3
"""Point Formula/berimbau.rb at the latest published release of berimbau.

Reads the release's checksums.txt and rewrites the URL and the sha256 of each archive;
brew takes the version from the URL. Changes nothing when the formula is already there.
"""
import pathlib
import re
import urllib.request

REPO = "gmbarragam/berimbau"
FORMULA = pathlib.Path(__file__).parent / "Formula" / "berimbau.rb"


def get(url):
    """The final address after redirects, and the body."""
    with urllib.request.urlopen(url, timeout=30) as r:
        return r.url, r.read().decode()


def point(formula, tag, checksums):
    """The formula's text for tag. Raises when an archive has no checksum."""
    sums = {name: sha for sha, name in (line.split() for line in checksums.splitlines())}

    def archive(m):
        return f'{m[1]}/{tag}/{m[2]}"{m[3]}"{sums[m[2]]}"'

    formula, n = re.subn(r'(releases/download)/[^/]+/([^"]+)"(\s+sha256 )"[0-9a-f]{64}"', archive, formula)
    if n != 4:
        raise SystemExit(f"{n} archives, want 4")
    return formula


if __name__ == "__main__":
    # The page, not the API: the API limits anonymous calls, and CI machines share addresses.
    tag = get(f"https://github.com/{REPO}/releases/latest")[0].rpartition("/tag/")[2]
    old = FORMULA.read_text()
    new = point(old, tag, get(f"https://github.com/{REPO}/releases/download/{tag}/checksums.txt")[1])
    FORMULA.write_text(new)
    print(tag, "updated" if new != old else "already there")
