# Project status

## Canonical decisions

- Android game, landscape orientation, Godot 4.x.
- 2D anime look; side-view arena battles.
- Player creates one custom shinobi. No companions or party members.
- AFK loop combines combat, resource gathering and exploration according to each location's encounter tables.
- Battles are automatic. No retreat during combat.
- No victory/defeat screens after ordinary fights; progression continues to the next event.
- Death: 30-second respawn, restart the current location path, lose 50% of XP earned since the last level-up only. No loss of levels, SP, specialization XP, ryo, equipment or items.
- Five core attributes only: Strength, Agility, Endurance, Intellect, Chakra Control.
- Four or five active ninjutsu slots. Passive skills do not occupy active slots.
- Chakra is finite; chakra-consuming passives disable at zero and reactivate at 15% of maximum.
- Equipment slots: main weapon, head, body, hands, legs, footwear, forehead protector, two accessories, bag. Neck slot is permanently excluded.
- Cosmetic appearance is separate from combat equipment. Equipped items must be visible on the character.
- Bag has universal base capacity and attachment mounts. Attachments provide specialized capacity. Never destroy contents when a bag or attachment is removed; block removal if safe transfer is impossible.
- Safe settlements provide services and storage. AFK progression continues while in the hub.
- No achievements, calendar/time simulation, dynamic weather, allies, durability, repair, equipment +1 treadmill, or automated mass combat simulation.

## Implementation order

1. Stabilize the Godot project and core data model.
2. Finish inventory routing, manual transfers, storage, filters and safe attachment removal.
3. Integrate equipment and character appearance.
4. Implement the automatic combat vertical slice and battle log.
5. Add location/AFK progression and save/offline progression.
6. Build Android export configuration and CI.
7. Produce and verify a real debug APK.

## Verification truth

Foundation ZIPs 0.1–0.5 were previously produced, but their scripts were not run in the Godot editor. Treat them as unvalidated prototypes. This repository is the canonical source going forward. A successful GitHub commit is not a Godot test and is not an APK build.
