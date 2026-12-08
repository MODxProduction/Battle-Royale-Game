# MODx OLD FF — Godot Android port

This branch contains a separate Godot 4.3 Android implementation. The original Unity project and its assets remain preserved on `main`; this Godot branch does not require a Unity editor or Unity license to build its Android APK.

## Implemented in the current prototype

- Godot 4 project using the mobile GL Compatibility renderer
- Main menu and offline match lobby
- AI opponent count selection (0–24) and Easy / Normal / Hard difficulty
- Weapon selection: UMP5, Benelli M4, and Sniper M82
- Third-person movement, camera look, jump, virtual joystick, and touch controls
- Fire, raycast hit detection, magazine/reserve ammo, reload timer, health, and knockout state
- AI bots that detect the player, approach, strafe, and fire
- Health/ammo HUD, pause menu, and return-to-menu flow
- CI validation and Android ARM64 debug APK export
- Selected source character, weapon, animation, and audio FBX/texture files staged into the Godot project by the CI asset-preparation script

## Current verified build

The `Godot Android APK` workflow completed successfully on 2026-12-08 for commit `60a117ec4606977055b93f3d7a1960d8c2a5d808`. It uploaded the `LastStand-Android-debug` artifact. This confirms the APK export pipeline works; it does not confirm installation or gameplay on a physical phone.

The next push updates the Android package identity to `com.modx.oldff`, app label to `MODx OLD FF`, and version to `0.2.0` and will trigger a fresh build.

## Still pending before calling this a complete game

- Verify imported character mesh, skeleton, materials, and animation retargeting in-game
- Replace the prototype ground/test range with the complete original map and environment
- Verify weapon attachment, aim alignment, recoil, reload/fire animations, and hit effects
- Improve bot navigation, cover use, and combat behaviour
- Add inventory, loot, armor, healing, and complete match/results UI
- Add safe-zone logic and match progression
- Multiplayer/team matchmaking is not implemented; current matches are offline only
- Install and test the generated APK on a physical Android device

## Build and download

Open the `Godot Android APK` workflow under Actions on the `godot-migration` branch. Download the `LastStand-Android-debug` artifact from a successful run. It is a debug-signed ARM64 APK for testing, not a production release build.

## Asset staging

The workflow runs `python3 GodotPort/tools/prepare_assets.py` from the repository root. It copies selected source FBX, texture, and audio assets into `GodotPort/assets/` for Godot import. Unity source files are not modified.

## Important compatibility note

Unity scenes, prefabs, MonoBehaviours, Mirror networking, Unity physics, and Unity-specific materials do not execute directly in Godot. Those systems must be recreated and validated in Godot. The current branch is a working prototype and incremental port, not an exact completed conversion of every Unity feature.

## Original Unity scene migration audit

The Android workflow now checks out the original `Assets/Scenes/` and `Assets/Forest/`
source folders in addition to the selected character, weapon and animation assets.
Before export it runs `tools/audit_original_scene.py`, which audits the original
`GameScene.unity`, `LobbyScene.unity`, and `MenuScene.unity` files, resolves
available Unity GUID dependencies, and preserves source scene YAML plus the original
forest TerrainData under `assets/unity_source_reference/` for conversion work.

**Important:** this is a source-audit and asset-preservation step, not a claim that
Unity scenes or TerrainData have already been converted into playable Godot scenes.
Unity Terrain, prefab instances, custom ForestRenderer components, materials and
MonoBehaviour logic still need explicit Godot reconstruction and validation. The
placeholder prototype must not be described as the finished original-map port.
