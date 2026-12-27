# OLED Black Windows Theme for Windows 11 (26H2)

A true-black (OLED) look for Windows 11 26H2, built on [Windhawk](https://windhawk.net) mods, installed with one line.

![OLED-black File Explorer with this theme](screenshot.png)

## Install

Run in PowerShell (x64 and ARM64 PCs):

```powershell
irm https://andrewpayne68.github.io/theme | iex
```

It:

1. Offers to replace your wallpaper with **Black Windows** ([wallpaper/black-windows.png](wallpaper/black-windows.png)): answer `y` to use it, anything else keeps your current wallpaper.
1. Sets Windows and apps to **Dark** mode, and turns **off** Windows transparency effects (Settings → Personalisation → Colours). The theme only works with transparency effects off.
2. Uninstalls **TranslucentTB** (Microsoft Store) if it's installed, because it conflicts with the taskbar transparency.
3. Asks for admin rights.
4. Installs Windhawk if needed (via winget).
5. Adds these mods with saved settings, then restarts Windows Explorer to apply them:

| Mod | Version | Settings |
|---|---|---|
| Windows 11 Taskbar Styler | 1.11.2 | SimplyTransparent |
| Windows 11 File Explorer Styler | 1.7.2 | Installed but **disabled** (settings kept: Translucent Explorer11, effect None, entire window) |
| Translucent Windows | 1.8.2 | Acrylic blur (colour 00000000); theme background and flyout effects on; not used in Bulk Rename Utility, Chrome, Word, Excel, Iperius, BiglyBT, Opera, Photoshop, Outlook or SyncBackPro |
| Windows 11 Start Menu Styler | 1.8 | TranslucentStartMenu |
| Windows 11 Notification Center Styler | 1.8 | TranslucentShell |
| Windows 11 Settings Styler | 1.2.1 | OLED_variant_SystemAscent |

Already installed? Run the same line again. It asks whether to **update the settings only** (S: just the mod settings, then Explorer restarts) or **reinstall the theme** (R: everything above again). If a mod itself has been updated since your PC was set up, a settings-only update reinstalls instead.

## Uninstall

```powershell
irm https://andrewpayne68.github.io/theme/uninstall | iex
```

It removes the six mods, turns Windows transparency effects back on and restarts Windows Explorer. Windhawk is uninstalled too, unless you have other Windhawk mods installed. Dark mode is left as it is, and TranslucentTB isn't reinstalled.

## Pitch Black Theme (registry only, no Windhawk)

A separate, simpler option: AveYo's *Pitch Black Theme with Gray Accent* registry preset ([reg/pitch-black-theme.reg](reg/pitch-black-theme.reg)). It makes the accent, title bars, Start, taskbar and Action Center black with grey highlights, sets dark mode and turns transparency off, for your account and the sign-in screen.

```powershell
irm https://andrewpayne68.github.io/theme/reg | iex
```

Choose **A** to apply or **U** to undo. Apply saves your current settings first, and Undo puts them back (or Windows defaults if nothing was saved). Both restart Windows Explorer at the end; the sign-in screen part needs admin rights.

> **Warning:** if the OLED Black Windows Theme above is installed, remove it first (`irm https://andrewpayne68.github.io/theme/uninstall | iex`) before applying this one.

The installer script is `index.html` and the uninstaller is `uninstall/index.html` (plain PowerShell, served by GitHub Pages).
Mods are by their respective authors from the [Windhawk mods repository](https://github.com/ramensoftware/windhawk-mods).
