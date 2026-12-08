#!/usr/bin/env python3
"""Audit original Unity scenes and preserve their source references for migration.

This does not pretend Unity YAML scenes are Godot scenes. It records scene objects,
GUID dependencies and the exact terrain references so conversion can be implemented
against real source data rather than placeholder geometry.
"""
from pathlib import Path
import json
import re
import shutil

ROOT = Path(__file__).resolve().parents[2]
GODOT = ROOT / "GodotPort"
ASSET_ROOT = ROOT / "Assets"
OUT = GODOT / "build"
REFERENCE = GODOT / "assets" / "unity_source_reference"
OUT.mkdir(parents=True, exist_ok=True)
REFERENCE.mkdir(parents=True, exist_ok=True)

SCENES = [
    "Assets/Scenes/GameScene.unity",
    "Assets/Scenes/LobbyScene.unity",
    "Assets/Scenes/MenuScene.unity",
]
GUID_RE = re.compile(r"guid:\s*([0-9a-f]{32})")
NAME_RE = re.compile(r"^  m_Name:\s*(.*)$", re.MULTILINE)

meta_by_guid = {}
for meta in ASSET_ROOT.rglob("*.meta"):
    try:
        match = re.search(r"^guid:\s*([0-9a-f]{32})", meta.read_text(errors="ignore"), re.MULTILINE)
    except OSError:
        continue
    if match:
        meta_by_guid[match.group(1)] = str(meta.relative_to(ROOT))[:-5]

report = {"scenes": [], "resolved_guid_count": 0, "unresolved_guid_count": 0}
for relative in SCENES:
    source = ROOT / relative
    if not source.is_file():
        report["scenes"].append({"path": relative, "status": "missing"})
        continue
    raw = source.read_text(errors="ignore")
    guids = sorted(set(GUID_RE.findall(raw)))
    resolved = {guid: meta_by_guid[guid] for guid in guids if guid in meta_by_guid}
    unresolved = [guid for guid in guids if guid not in meta_by_guid]
    names = [name.strip() for name in NAME_RE.findall(raw) if name.strip()]
    shutil.copy2(source, REFERENCE / source.name)
    report["scenes"].append({
        "path": relative,
        "status": "audited",
        "bytes": source.stat().st_size,
        "gameobject_names_sample": names[:250],
        "unique_guid_dependencies": len(guids),
        "resolved_dependencies": resolved,
        "unresolved_guids": unresolved,
    })
    report["resolved_guid_count"] += len(resolved)
    report["unresolved_guid_count"] += len(unresolved)

terrain = ASSET_ROOT / "Forest" / "GameScene_TerrainData.asset"
if terrain.is_file():
    shutil.copy2(terrain, REFERENCE / terrain.name)
    report["forest_terrain_source"] = {
        "path": str(terrain.relative_to(ROOT)),
        "bytes": terrain.stat().st_size,
        "preserved_for_conversion": True,
    }
else:
    report["forest_terrain_source"] = {"status": "not_found"}

(OUT / "original_scene_audit.json").write_text(json.dumps(report, indent=2))
for scene in report["scenes"]:
    print(f"SCENE {scene['path']}: {scene['status']}")
    if scene.get("status") == "audited":
        print(f"  objects sampled={len(scene['gameobject_names_sample'])}, GUID deps={scene['unique_guid_dependencies']}")
print(f"GUID dependencies resolved={report['resolved_guid_count']} unresolved={report['unresolved_guid_count']}")
print(f"Audit report: {OUT / 'original_scene_audit.json'}")
