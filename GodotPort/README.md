# Last Stand — Godot 4 migration

The original Unity source remains intact at the repository root. The replacement is being rebuilt separately in this folder with Godot 4 and GDScript. The Godot Android export does not require a Unity account or Unity license.

## Implemented in this prototype

- [x] Separate Godot 4 project using the mobile Compatibility renderer
- [x] Main menu and prototype gameplay scene
- [x] Third-person CharacterBody3D movement, keyboard input and virtual joystick
- [x] Jump button and keyboard jump
- [x] Desktop right-mouse camera look and mobile touch-drag camera look
- [x] Hitscan shooting prototype (F key / FIRE button)
- [x] Training target with 100 HP and 25 damage per hit
- [x] Automated headless project validation
- [x] Selected original FBX and audio source assets staged for Godot import by a helper script

## Migration still in progress

- [ ] Validate imported character mesh, rig, materials, and animation retargeting in Godot
- [ ] Replace the temporary capsule with the validated original character model
- [ ] Port weapon models, recoil, reload, ammo, inventory, loot and damage feedback
- [ ] Rebuild the original map, terrain, props, and environment materials
- [ ] Rebuild lobby, teams, matchmaking/LAN multiplayer
- [ ] Rebuild AI bots and navigation
- [ ] Rebuild safe-zone, match flow, and results
- [ ] Export and install a debug APK on a real Android device

## Asset handling

Run `python3 GodotPort/tools/prepare_assets.py` from the repository root. It copies a small, explicit set of original FBX/audio files into `GodotPort/assets/source_imports` without modifying or moving the Unity originals. The FBX files are source assets only until their Godot imports, material links, skeletons, and animations are checked.

## Compatibility note

Unity scenes, prefabs, MonoBehaviours, Mirror networking, JUTPS components, URP materials, and Unity physics are not directly executable in Godot. The gameplay systems must be recreated and tested. This branch is an incremental port, not an exact completed conversion or release APK.
