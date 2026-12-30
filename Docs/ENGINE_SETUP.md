# Wicked Engine setup for AMOL: AFTER THE FALL

This guide records the first verified setup path from the official Wicked Engine repository. It does not claim that this game project has already been built or tested.

## 1. Get Wicked Engine

Official source: https://github.com/turanszkij/WickedEngine

Clone the engine repository or download its source archive. Keep the engine source separate from this game repository; do not copy the full engine source into this project.

## 2. Build the editor on Windows

The official engine README currently documents this route:

1. Install a recent Visual Studio version with the C++ desktop development workload and the Windows SDK.
2. Open `WickedEngine.sln` from the engine source.
3. Build and run the solution (F5). The engine and Editor application are built by the solution.

The official README also documents a CMake route on Windows:

```powershell
cmake -B build
cmake --build build --config Release
```

Wicked Engine's default renderer is DirectX 12 on Windows. The Editor can import OBJ, FBX, glTF/GLB, VRM/VRMA, and PLY assets. Its native scene format is WISCENE.

## 3. Import the AMOL graybox

1. Open Wicked Editor.
2. Import `Content/Models/amol_graybox.obj`.
3. Check the ground, roads, river corridor, bridge deck, building blocks, and material assignments.
4. Save the imported scene as `Content/Scenes/amol_graybox.wiscene`.
5. Mark walkable collision/navigation geometry according to the official character-controller sample's setup.

The OBJ is a gameplay blockout, not a final city model or a GIS-accurate representation of Amol.

## 4. Test the official third-person sample

Official sample (pinned source revision):
https://github.com/turanszkij/WickedEngine/blob/7f87163eeae06522ec73ae11dd2882b99c6790dd/Content/scripts/character_controller/character_controller.lua

The sample expects humanoid-rigged character assets and uses scene metadata presets for player/NPC placement. Its documented controls include WASD, Left Ctrl (slow walk), Left Shift (run), Space (jump), right mouse button plus mouse movement (camera rotation), and mouse wheel (camera distance).

Its navigation setup uses the sample's VoxelGrid/path-query workflow and expects level objects configured for navigation. The inspected scripting API documents `CharacterComponent.SetPathGoal(goal, voxelgrid)` (processed on the next scene update), `GetPathQuery()` for results, `Scene.VoxelizeScene(...)` for generating the grid from scene geometry, and `Scene.Intersects(...)` for ray/shape queries. `VoxelGrid.SetVoxelSize(0.25)` sets the voxel half-extent uniformly. We will verify the scene configuration in the Editor rather than assume that the current sample is a Recast integration.

## 5. Next integration tasks

- Confirm the exact Wicked Engine revision and Editor import behavior.
- Save and reopen the native WISCENE scene.
- Add a compatible humanoid player rig and test the sample controller.
- Add a first infected rig and adapt `Content/Scripts/zombie_brain.lua` to real scene/entity callbacks.
- Only then add melee hit detection, UI, audio perception, and scavenging.

## Important

The project repository currently contains no engine binaries, native WISCENE scene, rigged characters, or standalone EXE. Those must be created and tested in a real Wicked Engine Windows environment before a playable build can be claimed.
