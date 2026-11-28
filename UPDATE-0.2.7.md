# Safe USB Eject 0.2.7 — branding and status preview

Run `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\build.ps1` on Windows with Rust MSVC, Windows SDK and Inno Setup 6. Builds the app and installer. No binary is bundled.

The original PowerShell helper is unchanged, including its optional force-close workflow. Do not use force-close on unsaved work. Windows safe-removal notification is authoritative; amber does not authorize removal. Green means disconnection detected, not independent proof of safe ejection. The app closes after a brief completion display.

Test with a spare USB drive and disposable files: cancel, busy drive, Windows safe-removal notification, physical unplug, automatic close, failed query, desktop shortcut, taskbar and installer icon, uninstall. Compilation and Windows runtime testing pending. Existing website and original license retained.
