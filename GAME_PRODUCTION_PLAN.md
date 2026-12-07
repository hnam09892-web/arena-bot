# ARENA BOT — Production Plan and Autonomous Decisions

Status: approved direction / not yet implemented as a complete RPG.
Owner: project assistant, within the user's zero-cost constraint.

## 1. Product promise
A free-to-play, single-player anime action RPG about divine champions fighting ancient Titans. The first release is a compact, polished story campaign; it is not an online MMO.

## 2. Platform and technical decisions
- Primary delivery: responsive web game hosted on GitHub Pages.
- Secondary delivery: Android app wrapping the same local HTML game in WebView.
- Engine: HTML5 Canvas + vanilla JavaScript to keep hosting and development cost at zero.
- Camera: 2D top-down with arena zoom-out for large bosses.
- Save: localStorage on the current browser/device. Clearly warn players that clearing app/browser data can erase saves.
- No account, cloud save, multiplayer, ads, analytics SDK, paid asset, or payment in initial release.
- No spending, subscriptions, domain purchases, developer registration, or publishing fees without explicit user approval.

## 3. Release 1 scope
### Playable heroes
- RYUEN (male) and AIRA (female), selectable at new game.
- Equal base stats; all seven weapons usable by both.
- One cosmetic outfit per hero at launch; additional cosmetics are later content, not monetization prerequisites.

### Seven divine weapons
1. Solar Blade — balanced melee.
2. Moonfang Daggers — fast combo / critical.
3. Titanbreaker Greatsword — slow heavy / stagger.
4. Stormcaller Spear — reach / piercing.
5. Celestial Bow — precision / weak-point damage.
6. Aether Twin Pistols — mobile ranged attacks.
7. Astral Staff — area control / chain energy.

### Campaign
- Hub: Celestial Citadel.
- Chapter 1: Shattered Sky Temple.
- Story missions: A Light Falls; The Broken Seal; Voice Beneath Stone; The Herald's Challenge; Oath of the Seven.
- Enemies: Fallen Acolyte, Titan Spawn, Corrupted Sentinel.
- Boss: Grahmor's Herald, two phases.
- Rewards: XP, divine shards, weapon materials and story unlocks.
- Target chapter length: 30–45 minutes across several missions, with a 5–8 minute typical mission.

### RPG systems
- Levels 1–10 for the first chapter.
- Attributes: HP, attack, defense, movement, critical chance.
- Equipment: weapon, armor, core, mobility module.
- Rarity: Common, Uncommon, Rare, Epic.
- Skills: basic attack, weapon skill, ultimate, dodge, companion support.
- Companion PIP: one active support ability in first release; upgrade path later.
- Quest log, inventory, equipment screen, dialogue panels and pause/settings menu.

## 4. Combat rules
- Every major enemy attack must telegraph its danger area before impact.
- Every dangerous attack must have a counterplay: dodge, block, interrupt, or reposition.
- Titan weak points open after readable attack patterns.
- Boss phases change patterns, not merely health values.
- All seven weapons should be viable; differences are playstyle, not mandatory power tiers.
- No pay-to-win, loot boxes, energy timers, or paid revives.

## 5. User experience
- Vietnamese language first; keep text concise and legible on mobile.
- Character selection before the first story mission.
- Tutorial teaches movement, dodge, basic attack, skill and loot pickup.
- Mobile: virtual joystick and large action buttons; desktop: WASD/arrows and keyboard shortcuts.
- Pause menu includes controls, sound toggle, reset-save warning and return-to-hub.
- Respect reduced screen sizes and avoid tiny text.

## 6. Art and audio direction
- Original anime-inspired mythic fantasy, not copied from existing anime/game franchises.
- Strong silhouettes, expressive portraits, readable combat sprites and limited mobile-friendly palettes.
- Celestial gold, moon silver/violet, storm blue, earth amber, star cyan and Titan-corruption crimson.
- Use original Canvas-drawn placeholders and procedural effects until free, properly licensed assets are selected.
- No copyrighted music, logos, characters, fonts or ripped assets. Sound may be omitted in the first playable build if licensing is uncertain.

## 7. Build milestones
### M0 — Foundation
- Replace survival title/menu with RPG title screen.
- Character select for RYUEN/AIRA.
- Main menu: Continue, New Game, Settings.
- Local save schema with versioning and safe fallback.

### M1 — First playable mission
- Top-down movement, collision, dodge and combat.
- Solar Blade complete basic attack and one skill.
- Three enemy archetypes.
- Mission objective, loot, XP and end-of-mission reward.
- Pause and game-over/retry flow.

### M2 — First Titan boss
- Grahmor's Herald with two readable phases and weak-point window.
- Boss intro, health bar, victory reward and return-to-hub.

### M3 — RPG progression
- Inventory, equipment, level-ups, skill points.
- PIP companion support.
- Quest log and story dialogue.

### M4 — Remaining weapons
- Add the six other weapon classes with distinct attack ranges, timing, skills and ultimate.
- Test weapon balance and touch controls.

### M5 — Polish and content
- Celestial Citadel hub, chapter map and mission chain.
- Character portraits, animations, hit feedback, particles and UI polish.
- Settings, save migration and accessibility/readability pass.

### M6 — Android and release checks
- Sync web build into Android assets.
- Build/debug APK locally using free Android Studio.
- Test on at least one desktop browser and one Android device.
- Fix blocking bugs before calling it a release.
- Keep Google Play publishing out of scope until the user explicitly approves any fee.

## 8. Definition of done
A milestone is complete only when:
- Its listed features exist in committed code, not just in design documents.
- The game loads without fatal console errors.
- Main gameplay can be completed from start to reward.
- Save/load works across a refresh/relaunch.
- Desktop and touch controls are usable.
- The Android asset copy exactly matches the tested web build.
- Any untested behavior is disclosed honestly.

## 9. Autonomous decision policy
The assistant may choose names, lore, UI layout, balance values, free implementation methods and task order. The assistant may edit the connected repository and create free source files. The assistant must ask before spending money, accepting paid terms, creating paid accounts, publishing under the user's identity, collecting personal data, or enabling monetization. Never claim a build, test, deployment, or release succeeded unless verified.
