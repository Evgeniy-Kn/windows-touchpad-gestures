@echo off
rem Double-click: (re)start touchpad gestures in the background and add them to Windows startup.
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install_autostart.ps1"
if errorlevel 1 pause
