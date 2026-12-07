# ARENA BOT: LAST STAND — Android project

This is an Android Studio project wrapper for the browser game. The game is bundled locally in `app/src/main/assets/index.html`, so gameplay does not require a network connection.

## Build locally at no cost
1. Install Android Studio (stable) and a JDK 17 runtime.
2. Open this `android/` folder in Android Studio.
3. Allow Gradle sync and install Android SDK Platform 36 when prompted.
4. Connect an Android phone with USB debugging enabled, or create an emulator.
5. Press Run to install the debug build.

To create a Play Store bundle: Build → Generate Signed Bundle / APK → Android App Bundle. A release AAB must be signed with a key that the owner stores securely.

## Project settings
- Application ID: `com.arenabot.laststand`
- Version: `1.0.0` (versionCode 1)
- minSdk 23; targetSdk 36
- Kotlin + Android WebView; bundled offline HTML5 Canvas game
- JDK 17; Android Gradle Plugin 8.13.2

## Current scope and limitations
This is a starter Android Studio source project, not a compiled APK/AAB. It has not yet been built or tested on physical devices. The current game is single-player; it has no account system, online leaderboard, cloud save, analytics, ads, or payment SDK. No permissions or network access are requested.

Before Google Play submission, test on real devices, prepare a privacy policy and store listing, create a signed release AAB, and complete any Play Console testing requirements. No Play Console account or paid service is needed to develop and run a local debug build.
