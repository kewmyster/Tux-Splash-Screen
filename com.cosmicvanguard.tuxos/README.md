# TuxOS Splash (Plasma 6)

A minimalist black splash screen featuring Tux, a soft grey aura and a glowing yellow progress bar.

## Install locally
1. Extract the `TuxOS` folder.
2. Copy it to `~/.local/share/plasma/look-and-feel/`.
3. Open System Settings → Colors & Themes → Splash Screen.
4. Select **TuxOS Splash** and Apply.

The progress bar uses KSplash's `stage` value (mapped to six visual steps); it is not a percentage measurement of all system boot activity.

## Package contents
- `metadata.json`
- `contents/splash/Splash.qml`
- `contents/splash/images/tux.png`
- `contents/splash/images/aura.png`
- `contents/previews/splash.png`

This is an initial Plasma 6 package. Test it with the Splash Screen preview before relying on it at login.
