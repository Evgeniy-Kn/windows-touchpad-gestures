# Windows Touchpad Gestures

[Русский](README.md) | **English**

A tiny background app for Windows 10/11 with a Precision Touchpad:

- **Three-finger swipe down minimizes the active window right away**, even a fullscreen one. The built-in Windows gesture first takes the window out of fullscreen and only then minimizes it.
- **One finger up/down along the right edge of the touchpad changes the volume.** The standard Windows volume indicator is shown, and the cursor stays still meanwhile.

A single Python file with no third-party libraries (only `ctypes`).

## Requirements

- Windows 10 or 11 with a Precision Touchpad
- Python 3.10+ ([python.org](https://www.python.org/downloads/) or the Microsoft Store)

## Setup

1. Download the repository (Code → Download ZIP) and unpack it to any folder.
2. Assign the gesture: **Settings → Bluetooth & devices → Touchpad → Advanced gestures → "Swipe down with three fingers" → Custom shortcut** → press `Ctrl+Alt+Shift+M`.
3. Double-click **`Запуск.cmd`** ("Launch"). The app starts in the background (no windows) and is added to startup, so it runs with Windows from then on.

The edge volume control works even without step 2.

You can run `Запуск.cmd` as many times as you like, e.g. after changing the settings: the old copy of the app is stopped and a new one is started.

## Testing and tuning

```powershell
py touchpad_gestures.pyw --debug     # prints finger coordinates and edge state
py touchpad_gestures.pyw --selftest  # checks the edge logic
```

The volume settings are at the top of `touchpad_gestures.pyw` (open it in Notepad):
- `EDGE_X = 0.93`: the fraction of the touchpad width where the volume zone starts. A larger value makes the zone narrower (e.g. `0.95` is the rightmost 5%);
- `STEP_Y = 0.05`: how much of the touchpad height you slide for one volume step (2%). A smaller value changes the volume faster.

After editing, double-click `Запуск.cmd` again.

## Uninstall

Delete the "Жесты тачпада" shortcut from the startup folder (`Win+R` → `shell:startup`) and end the `pythonw.exe` process in Task Manager. Set the gesture in Settings back to its default.

## Limitations

- Games in exclusive fullscreen mode may not minimize cleanly.
- Windows running as administrator won't be minimized unless the app itself runs as administrator.
- Windows only.

## License

[MIT](LICENSE)
