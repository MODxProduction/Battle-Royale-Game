# Last Stand — Godot 4 migration

The original Unity source remains intact at the repository root. The replacement is being rebuilt separately in this folder with Godot 4 and GDScript. Android export uses Godot's Android templates and does not require a Unity account or Unity license.

## Working prototype systems

- [x] Separate Godot 4 project using the mobile Compatibility renderer
- [x] Main menu and 3D test-range scene
- [x] Third-person movement, keyboard input and virtual joystick
- [x] Jump button and keyboard jump
- [x] Desktop right-mouse camera look and mobile touch-drag camera look
- [x] Raycast shooting against the training target
- [x] Magazine ammo, reserve ammo, fire cadence and reload timer
- [x] Health and ammo HUD with player damage/knockout hooks
- [x] Mobile fire, reload, jump and pause controls
- [x] Pause overlay, resume, and return-to-main-menu flow
- [x] Headless Godot project validation
- [x] Selected original character/audio source references staged outside the active Godot project
- [x] Android debug export workflow with a temporary CI signing key

## Still to rebuild and verify

- [ ] Import and validate the original character mesh, skeleton, materials, and animation retargeting
- [ ] Replace the temporary capsule player and sphere target with real game models
- [ ] Rebuild the original map, terrain, props, and environment materials
- [ ] Rebuild original weapon models, recoil, reload animations, hit effects, and weapon switching
- [ ] Rebuild AI navigation and bot combat
- [ ] Rebuild inventory, loot, armor, healing, and full match UI
- [ ] Rebuild lobby, teams, matchmaking, multiplayer networking, safe zone, and match results
- [ ] Complete a successful Android APK export and install/run it on a physical Android device

## Asset handling

Run `python3 GodotPort/tools/prepare_assets.py` from the repository root. It copies selected source files into `.godot-migration-source/`, outside the active Godot project. This avoids importing FBX files whose texture dependencies have not yet been verified. Unity originals remain untouched.

## Compatibility note

Unity scenes, prefabs, MonoBehaviours, Mirror networking, third-party controller components, URP materials, and Unity physics are not directly executable in Godot. Their systems must be recreated and tested. This branch is an incremental port, not an exact completed conversion or release APK.
