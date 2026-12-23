"""Fail when catalog.toml no longer matches awqat/plugin.toml."""

import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
FIELDS = ["id", "name", "version", "author", "license", "icon", "description", "plugin_api", "tags", "dependencies"]

manifest = tomllib.loads((ROOT / "awqat" / "plugin.toml").read_text())
catalog = tomllib.loads((ROOT / "catalog.toml").read_text())
rows = [row for row in catalog.get("plugin", []) if row.get("id") == manifest["id"]]

if len(rows) != 1:
    sys.exit(f"catalog.toml needs exactly one row for {manifest['id']}, found {len(rows)}")

mismatches = [field for field in FIELDS if rows[0].get(field) != manifest.get(field)]
if mismatches:
    sys.exit("catalog.toml differs from plugin.toml in: " + ", ".join(mismatches))

print("catalog: in sync with plugin.toml")
