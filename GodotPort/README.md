# Last Stand — Godot 4 migration

This folder is a clean Godot 4 migration target. The original Unity project under `Assets/`, `Packages/`, and `ProjectSettings/` is intentionally preserved.

## Current status

- [x] Create isolated migration branch and Godot project configuration
- [ ] Rebuild menu and settings UI
- [ ] Rebuild player controller, camera, and mobile touch controls
- [ ] Port combat, weapons, health, inventory, and loot
- [ ] Port lobby, teams, and LAN multiplayer
- [ ] Port AI bots and navigation
- [ ] Port shrinking safe zone and match result tracking
- [ ] Import and validate map, character, animation, audio, and UI assets
- [ ] Android export and device testing

## Important

This is a migration scaffold, not a playable replacement yet. Unity scenes, prefabs, MonoBehaviours, Mirror networking, JUTPS controller components, URP materials, and Unity physics cannot be made runnable in Godot by copying or renaming files. They must be recreated and tested against the original game behavior.

## Migration strategy

Implement features in small vertical slices and keep the Unity source intact until the Godot version passes equivalent tests. Use Godot GDScript and built-in Godot systems to avoid a Unity Editor/license dependency in the final Android build.
