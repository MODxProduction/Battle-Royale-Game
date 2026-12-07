#!/usr/bin/env python3
"""Stage selected original Unity FBX/audio source files for Godot import.

Run from the repository root. Originals remain untouched.
"""
from pathlib import Path
import shutil
import sys

ROOT = Path(__file__).resolve().parents[2]
DEST = ROOT / "GodotPort" / "assets" / "source_imports"

ASSETS = {
    "character/ju_mannequin.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Characters/JU Mannequin/JU Mannequin.fbx",
    "weapons/ump5.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Items/Weapons Models/Guns/UMP/UMP5.fbx",
    "weapons/benelli_m4.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Items/Weapons Models/Guns/Shotgun/Benelli M4.fbx",
    "weapons/sniper_m82.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Items/Weapons Models/Guns/Barret M82/Model/SNIPER M82.fbx",
    "animations/rifle_idle.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Animations/Humanoid Animations/Idle Animations/Rifle Idle.fbx",
    "animations/armed_run_forward.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Animations/Humanoid Animations/Running Animations/Armed/run forward.fbx",
    "animations/armed_walk_forward.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Animations/Humanoid Animations/Walk Animations/Armed/walk forward.fbx",
    "props/shooting_target.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Shooting Target Model/ShootingTarget.fbx",
}
AUDIO = {
    "menu_theme.mp3": "Assets/Audio/Music/Menu.mp3",
    "game_theme.mp3": "Assets/Audio/Music/Game].mp3",
}

missing = []
copied = []
for relative_dest, relative_source in ASSETS.items():
    source = ROOT / relative_source
    target = DEST / relative_dest
    if not source.is_file():
        missing.append(relative_source)
        continue
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(source, target)
    copied.append((relative_source, str(target.relative_to(ROOT)), source.stat().st_size))

audio_dest = ROOT / "GodotPort" / "assets" / "source_audio"
for filename, relative_source in AUDIO.items():
    source = ROOT / relative_source
    target = audio_dest / filename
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
print(f"Staged {len(copied)} original source assets. Unity originals were not changed.")
