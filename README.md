# DEADZONE: SURVIVAL — Android prototype

A first playable Android wrapper for a 3D zombie-survival prototype.

## Features in this build
- 3D environment rendered with Three.js
- Touch joystick, attack and loot controls
- Chasing zombie AI and close-range damage
- Health, hunger, thirst and backpack resources
- Scavenging and basic survival loop
- Android landscape WebView wrapper

## Build an APK using GitHub Actions (phone-friendly)
1. Create a GitHub repository named `deadzone-survival`.
2. Upload the contents of this folder (not the ZIP itself) to the repository.
3. Open the repository's **Actions** tab.
4. Select **Build DEADZONE APK** and press **Run workflow**.
5. When it finishes, open the successful workflow run and download the `deadzone-debug-apk` artifact.
6. Extract the ZIP and install `app-debug.apk` on your Android phone. If Android asks, allow installs from your browser or file manager.

## Important notes
- The Three.js renderer is loaded from a CDN, so the first launch requires internet access.
- This is an early playable prototype, not a finished commercial game.
- The multiplayer button is a roadmap placeholder. Real online multiplayer needs a backend, matchmaking, authoritative game state, and anti-cheat work.
- Current progress is a prototype run; persistent cloud saves, missions, audio, advanced combat, base building and Play Store release work remain.

## Local build
Open this folder in Android Studio and build the `app` debug variant.


## WebView loading fix
The Android app loads the tested game page from the repository's raw GitHub URL. Internet access is required. The app displays a retry message if the game page cannot be loaded.
