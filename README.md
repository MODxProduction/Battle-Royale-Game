# Last Stand — Godot migration

This branch contains an in-progress Godot 4.3 Android port. The original Unity project and its assets are preserved on the main branch and are not modified by the migration.

## Current Godot phase
- Android export pipeline (Godot only; no Unity license or editor required).
- Offline match lobby with 0–24 AI opponent selection and Easy / Normal / Hard presets.
- Original JU mannequin FBX, original UMP5 / Benelli M4 / Sniper M82 weapon FBX assets, and source idle / walk / run animation FBX assets staged into GodotPort.
- Third-person player controls, ammo/reload, health, and target practice.
- AI opponents that detect, approach, strafe, and fire at the player.

## Build
The `Godot Android APK` GitHub Actions workflow exports a debug APK artifact for Android ARM64. Open Actions on the `godot-migration` branch and download the `LastStand-Android-debug` artifact after a successful run.

## Scope and limitations
This is a staged port, not a claim that every Unity feature has been converted. Original Unity C# scripts, Mirror multiplayer, the full Unity scene set, terrain/map, inventory/loot, shrinking zone, vehicles, and production matchmaking are not part of this phase. Original FBX animation clips are staged and imported; runtime rig compatibility must be verified against the imported mannequin in Godot before those clips can be considered fully retargeted.
