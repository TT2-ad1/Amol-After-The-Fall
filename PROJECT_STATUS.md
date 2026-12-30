# Project status

Updated: 2026-12-30

## Foundation
- [x] Wicked Engine selected as primary engine.
- [x] Core gameplay direction and first vertical-slice scope defined.
- [x] Conceptual editable Amol city graybox committed as OBJ/MTL.
- [x] OBJ generation utility committed.
- [x] Engine-agnostic zombie decision logic committed in Lua.
- [x] Survival and melee rule logic committed in Lua.
- [x] Regression tests added for zombie perception/state changes and player survival/combat rules.
- [x] GitHub Actions validation workflow added for graybox geometry and Lua gameplay logic.
- [x] Initial no-ray-tracing graphics profile committed for RTX 2060-class hardware.
- [x] Official Wicked Engine third-person controller sample inspected; integration notes recorded.

## Next milestones
- [ ] Import and inspect the graybox in Wicked Editor.
- [ ] Save a native `.wiscene` and establish a repeatable project layout.
- [ ] Configure navigation/collision geometry for the official controller sample's VoxelGrid workflow.
- [ ] Add a rigged player character and connect movement/camera.
- [ ] Add one rigged infected character, animation states, and a scene adapter for perception and movement.
- [ ] Add melee hit detection, health UI, and basic scavenging.
- [ ] Profile on the target Windows/RTX 2060 machine.
- [ ] Package a standalone Windows build after the project is genuinely buildable and tested.

## Current limitations
This repository is an early development foundation, not a playable game. No native Wicked scene or Windows executable is included yet. The initial city blockout is conceptual and needs real-world reference validation before it can be treated as an accurate representation of Amol. GitHub Actions currently validates the editable blockout and engine-agnostic gameplay rules; it does not compile Wicked Engine or produce an executable.
