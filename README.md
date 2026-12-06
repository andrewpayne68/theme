# theme

One-line installer for my Windhawk setup on Windows 11 (x64).

![OLED-black File Explorer with this theme](screenshot.png)

```powershell
irm https://andrewpayne68.github.io/theme | iex
```

It asks for admin rights, installs Windhawk if needed (via winget), then adds these mods with saved settings:

| Mod | Version | Settings |
|---|---|---|
| Windows 11 Taskbar Styler | 1.11.2 | SimplyTransparent |
| Windows 11 File Explorer Styler | 1.7.2 | Translucent Explorer11, effect None, entire window |
| Translucent Windows | 1.8.2 | Blur (AccentBlurBehind) 00000000, Notepad excluded |
| Windows 11 Start Menu Styler | 1.8 | TranslucentStartMenu |
| Windows 11 Notification Center Styler | 1.8 | TranslucentShell |

The installer script is `index.html` (plain PowerShell, served by GitHub Pages).
Mods are by their respective authors from the [Windhawk mods repository](https://github.com/ramensoftware/windhawk-mods).
