#!/usr/bin/env python3
"""Stage a small set of neutral source references outside the Godot project.

Run from the repository root. Original Unity assets are never moved or changed.
The cache is deliberately outside GodotPort so unreviewed FBX texture paths
cannot trigger broken resource imports in the active Godot project.
"""
from pathlib import Path
import shutil
import sys

ROOT = Path(__file__).resolve().parents[2]
CACHE = ROOT / ".godot-migration-source"

ASSETS = {
    "character/ju_mannequin.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Characters/JU Mannequin/JU Mannequin.fbx",
}
AUDIO = {
    "menu_theme.mp3": "Assets/Audio/Music/Menu.mp3",
    "game_theme.mp3": "Assets/Audio/Music/Game].mp3",
}

missing = []
copied = []

for relative_dest, relative_source in ASSETS.items():
    source = ROOT / relative_source
    target = CACHE / "models" / relative_dest
    if not source.is_file():
        missing.append(relative_source)
        continue
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(source, target)
    copied.append((relative_source, str(target.relative_to(ROOT)), source.stat().st_size))

for filename, relative_source in AUDIO.items():
    source = ROOT / relative_source
    target = CACHE / "audio" / filename
    if not source.is_file():
        missing.append(relative_source)
        continue
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(source, target)
    copied.append((relative_source, str(target.relative_to(ROOT)), source.stat().st_size))

for source, target, size in copied:
    print(f"COPIED {source} -> {target} ({size} bytes)")

if missing:
    print("MISSING SOURCE ASSETS:")
    for item in missing:
        print(f" - {item}")
    sys.exit(1)

print(
    f"Staged {len(copied)} neutral character/audio source references "
    "outside GodotPort. Unity originals were not changed."
)
