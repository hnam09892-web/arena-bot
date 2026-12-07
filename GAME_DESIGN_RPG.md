# ARENA BOT — RPG Direction (Design v1)

## Product direction
Turn the existing survival prototype into a 2D top-down sci-fi action RPG. Keep the current browser + Android WebView delivery path so the project remains free to develop and easy to test. This is a staged redesign, not a claim that RPG systems are already implemented.

## Core fantasy — Gods vs Titans
ARENA BOT becomes a mythic anime action RPG about a war between the awakened Gods and the ancient Titans. The player is a chosen male or female divine champion who bonds with a guardian companion and fights colossal Titans threatening to consume the realms. The world blends celestial mythology with futuristic anime technology: floating temples, star-forged ruins, divine cities and enormous Titan battlefields.

## Story premise
Long ago, seven divine powers sealed the Titans beyond the Astral Gate. The seal is breaking. The player awakens as a new champion, gathers the seven divine weapons, earns the favor of the gods and discovers that the war may have begun with a betrayal among the heavens. The first chapter ends with a battle against a Titan Herald.

## World and factions
- **The Gods:** powerful allies and quest-givers, each tied to a divine domain and weapon legacy.
- **The Titans:** ancient colossal beings with distinct elemental powers, phases and weak points.
- **The Champions:** playable male and female anime heroes chosen to wield divine weapons.
- **Guardian companion:** a small celestial/mechanical familiar that assists in combat and grows with the hero.

## The Seven Gods
These are original characters created for ARENA BOT; they are not direct versions of any existing mythology.
1. **AUREON — God of the Sun:** proud protector of the Celestial Citadel; linked to Solar Blade; teaches timing and counterattacks.
2. **NYMIRA — Goddess of the Moon:** quiet guardian of secrets; linked to Moonfang Daggers; teaches evasion and critical strikes.
3. **TERRAK — God of the Deep Earth:** steadfast forge-keeper; linked to Titanbreaker Greatsword; teaches stagger and breaking armor.
4. **VAYR — God of Storms:** fierce sky rider; linked to Stormcaller Spear; teaches range control and piercing attacks.
5. **ELYS — Goddess of Stars:** patient cosmic archer; linked to Celestial Bow; teaches aiming and weak-point targeting.
6. **KAELIS — God of the Aether:** playful master of twin pistols; linked to Aether Twin Pistols; teaches mobility and ranged combos.
7. **ORUN — God of the Astral Veil:** enigmatic keeper of magic; linked to Astral Staff; teaches area control and chained energy.

## The Seven Great Titans
1. **GRAHMOR, the Mountain That Walks:** earth Titan; slow crushing blows, armor plates and ground shockwaves.
2. **VESPERA, Eater of Moons:** shadow Titan; vanishes, creates decoys and attacks from marked zones.
3. **PYRAXIS, the World Furnace:** fire Titan; sweeping flame lanes, heat pools and a breakable core.
4. **THALASS, the Drowned Colossus:** ocean Titan; tidal surges, whirlpools and exposed gills as weak points.
5. **SKYREND, the Storm Maw:** storm Titan; lightning markers, aerial dives and charged horns.
6. **NEXARA, the Star Devourer:** cosmic Titan; gravity wells, falling star zones and a shifting heart.
7. **CHRONOVAX, the Last Hour:** time Titan and final antagonist; slows marked areas, repeats attack patterns and changes arena phases.

## Realms and chapter order
1. **Shattered Sky Temple:** tutorial realm; learn movement, dodge, basic attacks and meet the first Titan Herald.
2. **Verdant Deep:** overgrown ruins and living roots; first major Titan trail.
3. **Emberfall Forge:** volcanic foundry; unlock weapon crafting and heat-resistant gear.
4. **Abyssal Reach:** drowned city; introduce underwater-themed hazards and tide mechanics.
5. **Stormcrown Peaks:** floating mountains; introduce wind lanes and aerial threats.
6. **Astral Expanse:** broken star realm; gravity puzzles and cosmic enemies.
7. **The Last Hour:** final realm; confront Chronovax after the six other Titan seals are restored.

## Main cast and companion
- **Male champion — RYUEN:** determined, protective, uses a neutral starter style and can equip any of the seven divine weapons.
- **Female champion — AIRA:** curious, courageous and strategic; can equip the same seven weapons and has equal gameplay stats.
- **Companion — PIP:** a small star-forged guardian with a floating core, expressive eye display and upgradeable support abilities.
- RYUEN and AIRA are selectable protagonists; the unselected hero appears in story scenes as a fellow champion, not as a stat advantage.

## Anime character art direction
- Character designs use a polished Japanese anime game aesthetic: expressive faces, distinctive hairstyles, readable silhouettes, dynamic poses and detailed sci-fi outfits.
- Playable heroes include both male and female anime characters from the beginning. The player chooses their hero at the start; both genders can use all seven weapon classes.
- Give each hero an original face, hairstyle, silhouette, outfit and voice/text personality. Keep gameplay stats balanced so gender is a visual/story choice, not a power advantage.
- The combat robot is a companion/mech with its own visual identity, not the only playable character.
- Enemies and bosses use anime-inspired mythic designs: divine warriors, corrupted guardians and gigantic Titans. Titan attacks have readable warning zones and clear weak points.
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
- First field zone: Shattered Sky Temple.
- Three enemy archetypes: Fallen Acolyte, Titan Spawn, Corrupted Sentinel.
- First boss: **GRAHMOR'S Herald**, a multi-phase mini-Titan that teaches dodging, targeting weak points and using skills.
- Three mission types: defeat a champion, recover divine relics, defend a celestial seal.
- Character progression: levels 1–10, XP, HP, attack, armor, movement.
- Equipment slots: core, weapon, armor, mobility module.
- Seven divine weapon classes, each with a distinct combat rhythm and skill set; see the Seven Divine Weapons section below.
- Each weapon has a basic attack, a signature skill and an ultimate skill; unlock further variants through missions and upgrades.
- Three shared utility skills for the first prototype: Dash, Guard/Parry and EMP Burst.
- Loot: scrap, energy cells, equipment drops.
- Save progress locally on the device using localStorage; no account or server required in the first version.

## Seven Divine Weapons and playstyles
1. **Solar Blade** — balanced close combat, radiant slashes and counterattacks.
2. **Moonfang Daggers** — very fast combos, shadow steps and critical strikes.
3. **Titanbreaker Greatsword** — slow, crushing blows, stagger and area damage.
4. **Stormcaller Spear** — long reach, piercing thrusts and lightning charges.
5. **Celestial Bow** — precision shots, charged star-arrows and Titan weak-point hits.
6. **Aether Twin Pistols** — mobile rapid fire, dodge-shoot combos and ranged pressure.
7. **Astral Staff** — energy waves, chain lightning and area control.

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
- Anime mythic-fantasy art direction: expressive male and female heroes, ornate divine armor, luminous weapon effects, celestial temples, starry skies and colossal Titan silhouettes. Give each god and Titan a distinct elemental palette.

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


## Combat and boss encounter rules
- Use readable telegraphs: ground circles, directional lanes, short warning animations and clear sound/visual cues.
- Each major Titan has at least two phases in the first full version; the final Titan may have three.
- Boss weak points open briefly after specific attacks; weapon choice changes how efficiently a player can exploit them, but every weapon remains viable.
- Avoid unavoidable damage. Every major attack must have a dodge, block, interrupt or safe-position answer.
- The camera remains top-down and zooms out modestly for large bosses so the player can read the arena.

## First chapter mission outline
1. **A Light Falls:** tutorial; choose RYUEN or AIRA, meet PIP and learn movement.
2. **The Broken Seal:** defeat Fallen Acolytes and recover three seal fragments.
3. **Voice Beneath Stone:** face Titan Spawn and learn weak-point targeting.
4. **The Herald's Challenge:** defeat GRAHMOR'S Herald in a multi-phase boss encounter.
5. **Oath of the Seven:** return to the Celestial Citadel; receive the first divine weapon and unlock the mission board.

## Initial balance targets
- Short missions: 5–8 minutes; major boss mission: 8–12 minutes.
- First chapter character levels: 1–10.
- First weapon unlock is guaranteed through story progression; other weapons unlock through god trials and exploration.
- Weapon upgrades improve damage or utility in small steps; skill mastery and player timing matter more than raw stats.
- No paid power, loot boxes or energy timers in the initial version.

## Production priority
Build a small, polished vertical slice before attempting all seven realms:
1. Character select with RYUEN and AIRA.
2. One hub screen and one playable Shattered Sky Temple map.
3. One complete weapon moveset initially (Solar Blade), with the other six visible as locked/unlockable choices.
4. Three enemy types and one complete mini-Titan boss with two phases.
5. Local save, XP, one equipment screen and one story mission chain.
6. Expand weapons, realms and Titans only after the first slice is stable and fun.

