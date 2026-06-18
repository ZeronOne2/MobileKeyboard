# MobileKeyboard

A custom iOS keyboard built with **UIKit**. The project ships a host app plus a
Keyboard Extension that provides a working QWERTY keyboard you can enable
system-wide.

## Features

- QWERTY letters plane with shift / caps-lock (double-tap shift)
- Numbers & symbols plane (`123` / `ABC` toggle)
- Backspace, space, and return keys
- Globe key to switch to the next system keyboard
- Auto-capitalisation at the start of input
- Host app screen with setup instructions and a text field to try the keyboard

## Project structure

```
MobileKeyboard.xcodeproj        Xcode project (two targets)
MobileKeyboard/                 Host app (UIKit)
├── AppDelegate.swift
├── SceneDelegate.swift
├── ViewController.swift         Instructions + try-it-out text field
├── Assets.xcassets
├── Base.lproj/LaunchScreen.storyboard
└── Info.plist
KeyboardExtension/              Keyboard extension (the keyboard itself)
├── KeyboardViewController.swift Principal class; typing + shift logic
├── KeyboardView.swift           Builds the key grid, reports taps
├── KeyButton.swift              A single key (UIButton subclass)
├── KeyboardLayout.swift         Key model + row definitions
└── Info.plist                   Registers the keyboard service
```

## Requirements

- macOS with **Xcode 15** or later
- iOS 15.0+ deployment target

## Build & run

1. Open `MobileKeyboard.xcodeproj` in Xcode.
2. Select your development team under **Signing & Capabilities** for both the
   `MobileKeyboard` and `KeyboardExtension` targets (bundle IDs default to
   `com.example.MobileKeyboard` and `com.example.MobileKeyboard.Keyboard` —
   change them to something unique under your team).
3. Select the `MobileKeyboard` scheme and run on a simulator or device.

## Enable the keyboard

On the device/simulator:

1. **Settings → General → Keyboard → Keyboards → Add New Keyboard…**
2. Choose **MobileKeyboard**.
3. In any text field, long-press the globe (🌐) key and switch to MobileKeyboard.

> The keyboard does **not** request open access (`RequestsOpenAccess = false`),
> so it has no network access and cannot read what you type outside the current
> text field.

## Notes

- This environment (Linux) cannot build iOS apps; the project is meant to be
  opened and built on a Mac with Xcode.
