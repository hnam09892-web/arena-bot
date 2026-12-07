# ARENA BOT — MOBA Prototype 0.4

An original, anime-inspired fantasy MOBA prototype. This project is inspired by the 5v5 lane-based game genre; it does not use Liên Quân Mobile's characters, art, audio, names, or proprietary map.

## Open the game
- GitHub Pages: https://hnam09892-web.github.io/arena-bot/
- Direct game source: https://github.com/hnam09892-web/arena-bot/blob/main/moba.html

The Pages homepage redirects to `moba.html`.

## Current prototype features
- 2D Canvas fantasy battlefield with three visible lanes, river, jungle and towers.
- One player-controlled fighter, keyboard controls and a mobile joystick.
- Basic attack, dash, area attack and ranged ultimate.
- Bot-controlled allied and enemy units.
- Minion waves spawn on all three lanes.
- Basic tower attacks and health bars.
- Offline, local single-player simulation.

## Controls
- Desktop: WASD or arrow keys to move; J or attack button for basic attack; 1, 2, 3 for skills.
- Mobile: use the left joystick to move and the right-side buttons to attack/cast skills.
- Tap VÀO TRẬN to start; tap CHƠI LẠI after a match ends.

## Release status — prototype, not a finished commercial game
This is a development build intended for early playtesting. It is not equivalent in scope or polish to a complete commercial MOBA. In particular:
- No real 5v5 online multiplayer, matchmaking, accounts or server.
- No finished hero selection, multiple fully distinct playable heroes, item shop, ranked mode, chat or social features.
- Character art and effects are drawn with Canvas primitives; there are no production-quality 3D models or finished sprite sheets.
- Full balance, objective flow, base/tower progression and win/loss paths need comprehensive gameplay testing.
- No APK has been compiled, signed or tested on Android hardware.
- Browser/device compatibility and accessibility still need testing.

## Privacy and cost
The prototype runs locally in the browser. It does not include accounts, analytics SDKs, ads, payment processing or cloud saves. No paid assets or services are required. Do not add paid services or publish paid features without the owner's explicit approval.

## Android source
The Android project is a starter WebView wrapper. The MOBA HTML is stored under `android/app/src/main/assets/moba.html`, but the Android launcher has not yet been verified to load it, and no installable APK is available yet.
