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
- First boss: Titan Herald, a multi-phase enemy that teaches dodging, targeting weak points and using skills.
- Three mission types: defeat a champion, recover divine relics, defend a celestial seal.
- Character progression: levels 1–10, XP, HP, attack, armor, movement.
- Equipment slots: core, weapon, armor, mobility module.
- Seven weapon classes, each with a distinct combat rhythm and skill set: Energy Sword (balanced melee), Twin Daggers (fast close-range combos), Heavy Blade (slow high-damage strikes), Spear/Lance (long reach and piercing), Tech Bow (precision ranged shots), Dual Blasters (mobile rapid fire), Arc Staff (energy waves and area control).
- Each weapon has a basic attack, a signature skill and an ultimate skill; unlock further variants through missions and upgrades.
- Three shared utility skills for the first prototype: Dash, Guard/Parry and EMP Burst.
- Loot: scrap, energy cells, equipment drops.
- Save progress locally on the device using localStorage; no account or server required in the first version.

## Seven weapon playstyles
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
