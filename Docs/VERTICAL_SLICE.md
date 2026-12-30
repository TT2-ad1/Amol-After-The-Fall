# AMOL: AFTER THE FALL — Vertical Slice

## Identity

A grounded zombie-survival story in contemporary Amol, Mazandaran. The visual identity draws on the atmospheric mystery of Control, the traversal and urban exploration of Assassin's Creed, and the environmental density of BioShock Infinite—without copying their assets or stories.

## First playable area

A small, connected district:
- A commercial street and a residential alley.
- Two- to four-storey building blocks, with a few accessible interiors.
- A route beside the Haraz River and one traversable bridge.
- One compact safehouse.
- Three to five slow infected in the first encounter.
- Later expansion: courtyard, stairwell, and rooftop alternate routes.

## Core loop

1. Explore and scavenge.
2. Running, breaking objects, or fighting creates noise.
3. Infected react to sound and line of sight.
4. Choose to evade, hide, or fight.
5. Return to the safehouse and manage supplies.

## Infected

- Initial archetype: slow Walker, dangerous in groups.
- Runner archetype is deferred beyond the first slice.
- Behavior states: idle, investigate, chase, attack, search, return, dead.
- Human-like proportions, worn everyday clothing, and restrained decay; no fantasy armor or supernatural features.
- Dismemberment and advanced hit reactions are deferred.

## Player

- Third-person over-the-shoulder camera.
- Walk, run, jump, and later climb/traverse selected routes.
- Melee weapon as a close-range survival tool.
- Health and stamina.
- Light/heavy melee attacks in a later milestone.

## Wicked Engine controller integration notes

The official sample is located at [Content/scripts/character_controller/character_controller.lua](https://github.com/turanszkij/WickedEngine/blob/7f87163eeae06522ec73ae11dd2882b99c6790dd/Content/scripts/character_controller/character_controller.lua).

The inspected sample documents:
- Humanoid-rigged character assets (including supported automatic humanoid rigs from common import workflows).
- A level geometry/navigation setup using the `Navmesh` tag and the sample's VoxelGrid/path-query workflow.
- Player and NPC spawn metadata presets, with optional model-name and animation-set properties.
- Keyboard controls: WASD, Left Ctrl for slow walk, Left Shift for run, Space for jump, right mouse button plus mouse movement for camera rotation; mouse wheel adjusts camera distance.

This is the best first integration route. We should not invent a separate controller API or assume Recast is already part of the current sample. First import the city graybox, configure collision/navigation geometry, create a native scene, and test the official sample with a compatible humanoid rig. Then adapt our gameplay modules to the actual scene/entity APIs.

## Performance principles

- Ray tracing and path tracing off.
- Scalable shadow distance and volumetrics.
- LOD for buildings and foliage.
- Distance-based infected simulation and a capped active population.
- Mostly 1K/2K PBR textures.
- First profile target: 1080p on RTX 2060; tune 1440p after profiling.

## Milestones

- **M0:** city graybox, native scene import, basic third-person controller.
- **M1:** one rigged infected, chase/attack AI, melee, health HUD.
- **M2:** sound perception, loot, safehouse, rain/fog cycle.
- **M3:** vertical routes, navigation, VFX, audio, and polish.
- **M4:** hardware testing, optimization, bug fixing, and Windows packaging.
