# SimpleTV — Senior-Friendly Android TV IPTV Player

Built with **Kotlin**, [**Jetpack Compose for TV**](https://developer.android.com/jetpack/androidx/releases/tv) (`1.1.0`), and [**AndroidX Media3 ExoPlayer**](https://developer.android.com/jetpack/androidx/releases/media3) (`1.11.1`).

## Features
- **Large High-Contrast Channel Cards:** Easy-to-read typography and bright gold D-pad focus borders.
- **Pinned Favorites Row:** Hold **OK/Select** on any channel card (or press **Favorite** in the player) to pin it to the top.
- **Auto-Play Last Channel:** Automatically resumes the last watched channel on app launch.
- **Clean Category Tabs:** Automatically groups channels from your M3U `group-title` tags (`News`, `Sports`, `Movies`, etc.).
- **Now & Next EPG:** Parses XMLTV (`.xml` and `.xml.gz`) guides to show current and upcoming programs.
- **D-Pad Zapping:** Press **Up / Down** on the TV remote while watching to switch channels immediately.

## How to Build & Test Safely
1. Open `/Users/tenchii/Projects/iptv apk/SimpleIPTV` in **Android Studio**.
2. Run on an **Android TV Emulator** first—by default, the app loads **safe public sample streams** so you never risk triggering your provider's 1-device auto-ban.
3. Once you're happy with the UI, build the APK (`Build > Build Bundle(s) / APK(s) > Build APK(s)`), install it on your father's Android TV box, and open **Settings** inside the app to paste his M3U Playlist URL and EPG URL.
