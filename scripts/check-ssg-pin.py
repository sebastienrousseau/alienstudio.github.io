#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0 OR MIT
"""Check the ssg pin in mise.toml.

Fails when the pin is not the latest ssg release, or when the committed
site in docs/ was built by another version (docs/sbom.cdx.json records the
generator). --offline skips the release lookup.

Usage: python3 scripts/check-ssg-pin.py [--offline]
"""
import json
import os
import sys
import tomllib
import urllib.request

RELEASES = (
    "https://api.github.com/repos/sebastienrousseau/"
    "static-site-generator/releases/latest"
)


def pinned(path="mise.toml"):
    with open(path, "rb") as f:
        return tomllib.load(f)["tools"]["cargo:ssg"]


def built_with(path="docs/sbom.cdx.json"):
    with open(path, encoding="utf-8") as f:
        tools = json.load(f)["metadata"]["tools"]
    return next(t["version"] for t in tools if t["name"] == "ssg")


def latest():
    req = urllib.request.Request(RELEASES)
    token = os.environ.get("GITHUB_TOKEN")
    if token:
        req.add_header("Authorization", f"Bearer {token}")
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)["tag_name"].removeprefix("v")


def main(argv):
    pin, built = pinned(), built_with()
    errors = []
    if built != pin:
        errors.append(f"docs/ was built with ssg {built}, mise.toml pins {pin}")
    if "--offline" not in argv:
        newest = latest()
        if newest != pin:
            errors.append(f"mise.toml pins ssg {pin}; the latest release is {newest}")
    for e in errors:
        print(f"::error::{e}")
    if not errors:
        print(f"ssg {pin}: pinned, latest, and the version that built docs/")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
