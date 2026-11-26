#Requires AutoHotkey v2.0
#SingleInstance Force

; Entry point. Double-click this file to start.
; CapsLock is the "leader" key: CapsLock + right click opens the menu.
; No app uses CapsLock as a modifier, so these never clash with built-in shortcuts.

SetCapsLockState "AlwaysOff"   ; CapsLock alone no longer toggles caps

; Shift + CapsLock = toggle caps lock on/off (the only way to change caps state)
+CapsLock:: SetCapsLockState GetKeyState("CapsLock", "T") ? "AlwaysOff" : "AlwaysOn"

; Order matters: config first (data), then menu (engine with startup code)
#Include "config.ahk"
#Include "menu.ahk"
