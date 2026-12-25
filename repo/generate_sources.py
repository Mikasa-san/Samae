#!/usr/bin/env python3
"""Derive the compatibility feeds from apps.json. Never fabricate release data."""
import copy
import json
from pathlib import Path

repo = Path(__file__).resolve().parent
source = json.loads((repo / "apps.json").read_text(encoding="utf-8"))
assert source["apps"], "The canonical source needs at least one application."
legacy = copy.deepcopy(source)
for app in legacy["apps"]:
    versions = app.pop("versions")
    assert versions, f"No versions for {app['bundleIdentifier']}"
    latest = versions[0]
    for field in ("version", "date", "downloadURL", "size"):
        assert latest.get(field), f"Missing {field} in {app['bundleIdentifier']}"
    app.update(
        version=latest["version"],
        versionDate=latest["date"],
        versionDescription=latest.get("localizedDescription", ""),
        downloadURL=latest["downloadURL"],
        size=latest["size"],
    )
    for key in ("buildVersion", "minOSVersion", "maxOSVersion"):
        if key in latest:
            app[key] = latest[key]
# Root compatibility source keeps the complete modern history; ESign uses
# legacy flat latest-version fields, which are widely used by signing sources.
def write(path, obj):
    path.write_text(json.dumps(obj, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

write(repo.parent / "repo.json", source)
write(repo / "esign.json", legacy)
print("Generated repo.json and repo/esign.json")
