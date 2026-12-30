# AMOL: AFTER THE FALL

A third-person survival game set in a fictionalized, modern-day Amol, Mazandaran. Built around Wicked Engine with a focus on grounded atmosphere, exploration, traversal, scarce resources, and human-looking infected.

> **Current status:** early prototype foundation. This repository is not yet a playable build and does not contain a Windows executable. The first milestone is importing the city graybox into Wicked Engine, then wiring up a player controller and one infected character.

## Design pillars

- **Place:** recognizable northern-Iran urban character, Haraz River corridor, bridges, dense streets, residential blocks, and green outskirts.
- **Atmosphere:** rain, humidity, fog, environmental storytelling, and unsettling quiet.
- **Traversal:** third-person movement with future vertical routes through stairs, courtyards, rooftops, and interiors.
- **Survival:** scavenging, limited ammunition and supplies, safehouses, and noise-driven risk.
- **Infected:** grounded human silhouettes and behavior; no fantasy-monster aesthetic.
- **Performance:** no ray tracing or path tracing. Target 1080p first on an RTX 2060-class GPU, then profile and tune 1440p presets. No untested FPS promises.

## Engine and tools

- Wicked Engine (primary engine)
- Wicked Engine's integrated Jolt physics implementation
- Material Maker for PBR texture authoring
- **Navigation starting point:** follow Wicked Engine's official character-controller sample and its VoxelGrid/path-query workflow first; evaluate other navigation options only if the level design requires them.
- Effekseer only after confirming the exact runtime/API integration

Godot-only plugins such as Terrain3D and Voxel Tools are not direct Wicked Engine plugins; we will use engine-native or exportable alternatives.

## Repository layout

- `Content/Models` — city blockout assets
- `Content/Scripts` — gameplay logic and engine adapters
- `Content/Scenes` — native Wicked Engine scenes (to be added)
- `Config` — scalable graphics profiles
- `Docs` — vertical-slice scope and technical notes
- `Tools` — asset-generation utilities

## First playable vertical slice

A compact connected district with a commercial street, residential alley, Haraz-side route and bridge, one safehouse, a third-person player, and 3–5 slow infected. The player can explore, make noise, attract infected, evade or fight, collect supplies, and return to safety.

See [Docs/VERTICAL_SLICE.md](Docs/VERTICAL_SLICE.md), [Docs/ENGINE_SETUP.md](Docs/ENGINE_SETUP.md), and [PROJECT_STATUS.md](PROJECT_STATUS.md).

## Building

Wicked Engine must be obtained and built separately from its official repository: https://github.com/turanszkij/WickedEngine

The official third-person sample currently lives at [character_controller.lua](https://github.com/turanszkij/WickedEngine/blob/7f87163eeae06522ec73ae11dd2882b99c6790dd/Content/scripts/character_controller/character_controller.lua). It demonstrates a third-person camera, humanoid character movement, jumping, and VoxelGrid-based navigation/path queries. It expects compatible humanoid rigs and level geometry configured for navigation. We will adapt the sample only after importing and inspecting our own scene.

## Honesty about the prototype

The repository contains a conceptual OBJ/MTL blockout and engine-agnostic Lua gameplay logic. The Lua modules are not yet wired to Wicked Engine scene entities, and the blockout is not survey-grade GIS. A native scene, rigged characters, animations, and standalone EXE remain future milestones.
