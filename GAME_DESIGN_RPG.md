# ARENA BOT — RPG Direction (Design v1)

## Product direction
Turn the existing survival prototype into a 2D top-down sci-fi action RPG. Keep the current browser + Android WebView delivery path so the project remains free to develop and easy to test. This is a staged redesign, not a claim that RPG systems are already implemented.

## Core fantasy
The player is an anime-style young sci-fi hero in a ruined orbital colony, partnered with a customizable combat robot. The hero explores hostile zones, accepts missions from the Resistance Hub, recovers lost reactor cores, upgrades their gear and companion, and uncovers why the arena network turned hostile.

## Anime character art direction
- Character designs use a polished Japanese anime game aesthetic: expressive faces, distinctive hairstyles, readable silhouettes, dynamic poses and detailed sci-fi outfits.
- Playable heroes include both male and female anime characters from the beginning. The player chooses their hero at the start; both genders can use all seven weapon classes.
- Give each hero an original face, hairstyle, silhouette, outfit and voice/text personality. Keep gameplay stats balanced so gender is a visual/story choice, not a power advantage.
- The combat robot is a companion/mech with its own visual identity, not the only playable character.
- Enemies and bosses use anime-inspired sci-fi designs with clear shapes and readable attack tells.
- Use original character designs; do not copy named characters, costumes, logos or signature designs from existing anime franchises.
- Keep sprites and effects legible on phone screens; prioritize strong outlines, limited color palettes and expressive portraits in menus.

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
- Seven weapon classes, each with a distinct combat rhythm and skill set: Energy Sword (balanced melee), Twin Daggers (fast close-range combos), Heavy Blade (slow high-damage strikes), Spear/Lance (long reach and piercing), Tech Bow (precision ranged shots), Dual Blasters (mobile rapid fire), Arc Staff (energy waves and area control).
- Each weapon has a basic attack, a signature skill and an ultimate skill; unlock further variants through missions and upgrades.
- Three shared utility skills for the first prototype: Dash, Guard/Parry and EMP Burst.
- Loot: scrap, energy cells, equipment drops.
- Save progress locally on the device using localStorage; no account or server required in the first version.

## Seven weapon playstyles
1. **Energy Sword** — balanced melee, quick slashes and counterattacks.
2. **Twin Daggers** — very fast attacks, short range, combo and backstep bonuses.
3. **Heavy Blade** — slower swings, high stagger and area damage.
4. **Spear / Lance** — long reach, thrusts, piercing lines and spacing.
5. **Tech Bow** — aimed precision shots, charged arrows and weak-point hits.
6. **Dual Blasters** — mobile ranged fire, rapid shots and dodge-shoot combos.
7. **Arc Staff** — mid-range energy waves, chain lightning and area control.

All weapon classes are available to male and female heroes. Weapon choice determines combat style; gear rarity and upgrades improve the chosen build without locking content behind payment.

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
- Anime sci-fi art direction: expressive anime portraits and character sprites against dark navy ruined-colony environments, with cyan energy, violet tech and warm gold loot indicators.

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
