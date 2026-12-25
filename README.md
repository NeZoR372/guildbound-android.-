# Naruto Idle RPG

Android-first, single-character idle RPG set in the Naruto universe.

## Project direction
- Godot 4.x, Android landscape orientation.
- 2D anime presentation with a side-view arena.
- One custom shinobi controlled through AFK progression and automatic combat.
- No companions, no achievements, no calendar or dynamic weather systems.
- Equipment is reflected on the character; cosmetics remain separate.
- Inventory uses a main bag plus removable specialized attachments. Removing storage must never destroy items.

## Current development status
This repository is the canonical source of truth for the project from this point forward.

The earlier Foundation 0.1–0.5 ZIPs were created, but the project has not yet been validated by running it in Godot and no APK has been built. The next development work is to reconstruct and stabilize the source in this repository, then add Android export/build automation and verify a real debug APK.

## Build target
- Godot 4.x
- Android debug APK (not yet available)
- Landscape orientation

See [PROJECT_STATUS.md](docs/PROJECT_STATUS.md) for the current implementation plan and known risks.
