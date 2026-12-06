# OLED Black Windows Theme for Windows 11 (26H2)

A true-black (OLED) look for Windows 11 26H2, built on [Windhawk](https://windhawk.net) mods, installed with one line.

![OLED-black File Explorer with this theme](screenshot.png)

## Install

Run in PowerShell (x64 PCs):

```powershell
irm https://andrewpayne68.github.io/theme | iex
```

It:

1. Sets Windows and apps to **Dark** mode, and turns **off** Windows transparency effects (Settings → Personalisation → Colours). The theme only works with transparency effects off.
2. Uninstalls **TranslucentTB** (Microsoft Store) if it's installed, because it conflicts with the taskbar transparency.
3. Asks for admin rights.
4. Installs Windhawk if needed (via winget).
5. Adds these mods with saved settings, restarts Explorer, then offers to restart Windows (a restart is needed for everything to take effect):

| Mod | Version | Settings |
|---|---|---|
| Windows 11 Taskbar Styler | 1.11.2 | SimplyTransparent |
| Windows 11 File Explorer Styler | 1.7.2 | Translucent Explorer11, effect None, entire window |
| Translucent Windows | 1.8.2 | Blur (AccentBlurBehind) 00000000, Notepad excluded |
| Windows 11 Start Menu Styler | 1.8 | TranslucentStartMenu |
| Windows 11 Notification Center Styler | 1.8 | TranslucentShell |

## Uninstall

```powershell
irm https://andrewpayne68.github.io/theme/uninstall | iex
```

It removes the five mods, turns Windows transparency effects back on, restarts Explorer and offers to restart Windows. Windhawk is uninstalled too, unless you have other Windhawk mods installed. Dark mode is left as it is, and TranslucentTB isn't reinstalled.

The installer script is `index.html` and the uninstaller is `uninstall/index.html` (plain PowerShell, served by GitHub Pages).
Mods are by their respective authors from the [Windhawk mods repository](https://github.com/ramensoftware/windhawk-mods).
