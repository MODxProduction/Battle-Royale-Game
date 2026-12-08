#!/usr/bin/env python3
"""Copy selected original Unity FBX/audio assets into the Godot project.

Unity source assets remain untouched. The copied FBX files are imported by Godot's
FBX importer on the next editor import.
"""
from pathlib import Path
import shutil
import sys

ROOT = Path(__file__).resolve().parents[2]
GODOT = ROOT / "GodotPort"

ASSETS = {
    "assets/characters/ju_mannequin.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Characters/JU Mannequin/JU Mannequin.fbx",
    "assets/weapons/ump5.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Items/Weapons Models/Guns/UMP/UMP5.fbx",
    "assets/weapons/benelli_m4.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Items/Weapons Models/Guns/Shotgun/Benelli M4.fbx",
    "assets/weapons/sniper_m82.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Items/Weapons Models/Guns/Barret M82/Model/SNIPER M82.fbx",
    "assets/animations/rifle_idle.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Animations/Humanoid Animations/Idle Animations/Rifle Idle.fbx",
    "assets/animations/run_forward.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Animations/Humanoid Animations/Running Animations/Armed/run forward.fbx",
    "assets/animations/walk_forward.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Animations/Humanoid Animations/Walk Animations/Armed/walk forward.fbx",
    "assets/targets/shooting_target.fbx": "Assets/Other Packs/Julhiecio TPS Controller/Demos/Models/Shooting Target Model/ShootingTarget.fbx",
}
AUDIO = {
    "assets/audio/menu_theme.mp3": "Assets/Audio/Music/Menu.mp3",
    "assets/audio/game_theme.mp3": "Assets/Audio/Music/Game].mp3",
}

missing, copied = [], []
for destination, source in {**ASSETS, **AUDIO}.items():
    src = ROOT / source
    dst = GODOT / destination
    if not src.is_file():
        missing.append(source)
        continue
    dst.parent.mkdir(parents=True, exist_ok=True)
    shutil.copy2(src, dst)
    copied.append((source, destination, src.stat().st_size))

for source, destination, size in copied:
    print(f"COPIED {source} -> {destination} ({size} bytes)")
if missing:
    print("MISSING SOURCE ASSETS:")
    for item in missing:
        print(f" - {item}")
    sys.exit(1)
print(f"Staged {len(copied)} original assets into GodotPort/assets.")
