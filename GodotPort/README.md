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
- [x] Neutral character and audio source references staged outside the active Godot project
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

Run `python3 GodotPort/tools/prepare_assets.py` from the repository root. It copies the neutral character source and menu/game audio into `.godot-migration-source/`, outside the active Godot project. This avoids importing FBX files whose texture dependencies have not yet been verified. Unity originals remain untouched. A source model should only be moved into `GodotPort/assets/` after its materials, textures, skeleton, and animations have been checked.

## Compatibility note

Unity scenes, prefabs, MonoBehaviours, Mirror networking, third-party controller components, URP materials, and Unity physics are not directly executable in Godot. Their systems must be recreated and tested. This branch is an incremental port, not an exact completed conversion or release APK.
