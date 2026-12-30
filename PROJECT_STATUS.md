# Project status

Updated: 2026-12-30

## Foundation
- [x] Wicked Engine selected as primary engine.
- [x] Core gameplay direction and first vertical-slice scope defined.
- [x] Conceptual editable Amol city graybox generated as OBJ/MTL in the starter package.
- [x] Engine-agnostic zombie decision logic drafted in Lua.
- [x] Survival and melee rule logic drafted in Lua.
- [x] Initial no-ray-tracing graphics profile drafted for RTX 2060-class hardware.

## Next milestones
- [ ] Import and inspect the graybox in Wicked Editor.
- [ ] Save a native `.wiscene` and establish a repeatable project layout.
- [ ] Verify the official third-person character-controller sample against the chosen engine revision.
- [ ] Add a rigged player character and connect movement/camera.
- [ ] Add one rigged infected character, animation states, and a scene adapter for perception and movement.
- [ ] Add melee hit detection, health UI, and basic scavenging.
- [ ] Profile on the target Windows/RTX 2060 machine.
- [ ] Package a standalone Windows build after the project is genuinely buildable and tested.

## Current limitations
This repository is an early development foundation, not a playable game. No native Wicked scene or Windows executable is included yet. The initial city blockout is conceptual and needs real-world reference validation before it can be treated as an accurate representation of Amol.
