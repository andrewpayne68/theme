# OLED Black Windows Theme for Windows 11 (26H2)

A true-black (OLED) look for Windows 11 26H2, built on [Windhawk](https://windhawk.net) mods, installed with one line.

![OLED-black File Explorer with this theme](screenshot.png)

## Install

Run in PowerShell (x64 PCs):

```powershell
irm https://andrewpayne68.github.io/theme | iex
```

It:

1. Turns **off** Windows transparency effects (Settings → Personalisation → Colours → Transparency effects). The theme only works with this off.
2. Uninstalls **TranslucentTB** (Microsoft Store) if it's installed, because it conflicts with the taskbar transparency.
3. Asks for admin rights.
4. Installs Windhawk if needed (via winget).
5. Adds these mods with saved settings, then restarts Explorer:

| Mod | Version | Settings |
|---|---|---|
| Windows 11 Taskbar Styler | 1.11.2 | SimplyTransparent |
| Windows 11 File Explorer Styler | 1.7.2 | Translucent Explorer11, effect None, entire window |
| Translucent Windows | 1.8.2 | Blur (AccentBlurBehind) 00000000, Notepad excluded |
| Windows 11 Start Menu Styler | 1.8 | TranslucentStartMenu |
| Windows 11 Notification Center Styler | 1.8 | TranslucentShell |

Use Dark mode (Settings → Personalisation → Colours → Choose your mode) for the full effect.

The installer script is `index.html` (plain PowerShell, served by GitHub Pages).
Mods are by their respective authors from the [Windhawk mods repository](https://github.com/ramensoftware/windhawk-mods).
