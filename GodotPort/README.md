# Last Stand — Godot 4 migration

The original Unity source remains intact at the repository root. The replacement is being built separately in this folder using Godot 4 and GDScript, so the eventual Android build will not require Unity licensing.

## Current migration milestone

- [x] Isolated Godot 4 project using the mobile-friendly Compatibility renderer
- [x] Main menu with a working prototype launch button
- [x] First 3D gameplay test scene with a controllable third-person capsule, camera, ground collision, and keyboard movement
- [ ] Import and validate original 3D models, maps, materials, animations, and audio
- [ ] Recreate the actual player controller and mobile touch controls
- [ ] Port weapons, aiming, damage, health, inventory, and loot
- [ ] Rebuild lobby, teams, matchmaking/LAN multiplayer
- [ ] Rebuild AI bots and navigation
- [ ] Rebuild safe-zone, match flow, and results
- [ ] Add Android export preset, build APK in GitHub Actions, and test on device

## Important compatibility note

Unity scenes, prefabs, MonoBehaviours, Mirror networking, JUTPS components, URP materials, and Unity physics are not directly executable in Godot. The migration recreates those systems. Some Unity-native asset formats also need conversion to portable formats such as glTF/GLB, PNG, WAV, and OGG before Godot can import them.

This is an early playable-engine prototype, not a completed conversion or release APK. Keep the original project untouched until each migrated system has been validated.
