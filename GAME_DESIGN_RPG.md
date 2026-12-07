# ARENA BOT — RPG Direction (Design v1)

## Product direction
Turn the existing survival prototype into a 2D top-down sci-fi action RPG. Keep the current browser + Android WebView delivery path so the project remains free to develop and easy to test. This is a staged redesign, not a claim that RPG systems are already implemented.

## Core fantasy
The player is a newly awakened combat robot in a ruined orbital colony. The player explores hostile zones, accepts missions from the Resistance Hub, recovers lost reactor cores, upgrades their frame, and uncovers why the arena network turned hostile.

## Main gameplay loop
1. Return to the Hub and speak to mission terminals / NPCs.
2. Select a mission and enter a compact zone.
3. Explore, fight enemies, dodge attacks, collect scrap and energy.
4. Complete objectives or defeat the zone boss.
5. Return to Hub, receive rewards, upgrade equipment and unlock the next mission.

## First playable RPG slice
- Hub screen: character status, mission board, workshop, inventory.
- One field zone: Ruined Outpost.
- Three enemy archetypes: Scout Drone, Striker, Heavy Guard.
- One boss: Warden MK-I.
- Three mission types: eliminate target, recover reactor parts, survive/defend a relay.
- Character progression: levels 1–10, XP, HP, attack, armor, movement.
- Equipment slots: core, weapon, armor, mobility module.
- Three starter skills: Pulse Shot, Dash, EMP Burst.
- Loot: scrap, energy cells, equipment drops.
- Save progress locally on the device using localStorage; no account or server required in the first version.

## RPG progression principles
- Rewards should come from missions, exploration and bosses.
- Gear rarity: Common, Uncommon, Rare, Epic.
- Equipment changes stats and may add a simple modifier.
- Skill points unlock upgrades; avoid pay-to-win.
- Keep combat readable on small mobile screens.

## Controls and presentation
- 2D top-down view using the existing Canvas approach.
- Desktop: WASD / arrow keys, mouse or keyboard skill keys.
- Mobile: virtual joystick plus large skill buttons.
- Portrait-friendly menus; landscape combat if the current layout supports it reliably.
- Sci-fi ruined-colony art direction: dark navy environments, cyan energy, violet tech, warm gold loot indicators.

## Build sequence
1. Replace the survival-only front menu with Hub, Character, Inventory, Mission Board.
2. Implement persistent player profile and local save.
3. Build one mission zone with movement, collision, enemies, drops and objective.
4. Add XP, levels, equipment and skill progression.
5. Add the first boss and mission rewards.
6. Mirror the exact game build into the Android WebView assets.
7. Test on desktop and Android before calling it a release.

## Scope guardrails
- No online multiplayer, accounts, cloud saves, ads, payment SDKs or paid assets in the first RPG slice.
- No spending or publishing fees without explicit approval.
- The existing survival game remains a prototype baseline until the RPG slice is implemented and tested.
