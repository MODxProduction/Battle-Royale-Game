# Last Stand — Godot 4 migration

The original Unity source remains intact at the repository root. The replacement is being rebuilt separately in this folder with Godot 4 and GDScript. Android export uses Godot's Android templates and does not require a Unity account or Unity license.

## Implemented in this prototype

- [x] Separate Godot 4 project using the mobile Compatibility renderer
- [x] Main menu and prototype gameplay scene
- [x] Third-person CharacterBody3D movement, keyboard input and virtual joystick
- [x] Jump button and keyboard jump
- [x] Desktop right-mouse camera look and mobile touch-drag camera look
- [x] Training-range target for basic interaction testing
- [x] Mobile pause button, pause overlay, resume, and return-to-main-menu flow
- [x] Automated headless project validation
- [x] Selected original FBX and audio source assets staged by a helper script
- [x] Android debug APK workflow with generated temporary signing key

## Migration still in progress

- [ ] Validate imported character mesh, rig, materials, and animation retargeting in Godot
- [ ] Replace the temporary capsule with the validated original character model
- [ ] Rebuild original environment, terrain, map props, and materials
- [ ] Rebuild lobby, teams, matchmaking and multiplayer
- [ ] Rebuild non-player character navigation and match flow
- [ ] Complete inventory, item pickup, player status and results UI
- [ ] Verify the exported APK by installing and testing it on a real Android device

## Asset handling

Run `python3 GodotPort/tools/prepare_assets.py` from the repository root. It copies a small, explicit set of original FBX/audio files into `GodotPort/assets/source_imports` without modifying or moving the Unity originals. The source models still need their imports, materials, skeletons, and animations checked inside Godot before use.

## Compatibility note

Unity scenes, prefabs, MonoBehaviours, Mirror networking, third-party controller components, URP materials, and Unity physics are not directly executable in Godot. Their systems must be recreated and tested. This branch is an incremental port, not an exact completed conversion or release APK.
