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
- Recast/navigation investigation after the walkable graybox is stable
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

See [Docs/VERTICAL_SLICE.md](Docs/VERTICAL_SLICE.md) and [PROJECT_STATUS.md](PROJECT_STATUS.md).

## Building

Wicked Engine must be obtained and built separately from its official repository: https://github.com/turanszkij/WickedEngine

The initial workflow is to import the OBJ graybox in Wicked Editor, save a native `.wiscene`, then connect the official character-controller sample to a rigged humanoid. Exact APIs will be verified against the engine version before writing adapters.

## Honesty about the prototype

The current starter package contains a conceptual OBJ/MTL blockout and engine-agnostic Lua gameplay logic. The Lua modules are not yet wired to Wicked Engine scene entities, and the blockout is not survey-grade GIS. A native scene, rigged characters, animations, navmesh, and standalone EXE remain future milestones.
