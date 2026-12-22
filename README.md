# Godot Mobile Utilities

Lightweight, plug-and-play utility scripts and UI helpers built for **Godot 4** mobile games (Android & iOS).

## Modules

### 1. `ChatCooldownManager` (`src/chat/chat_cooldown_manager.gd`)
An anti-spam rate limiter for in-game chat systems.
- Independent cooldown timers for `free_text` and `quick_chat` channels
- Built-in client-side player mute/unmute list
- Signals: `cooldown_started`, `cooldown_finished`, `message_blocked`

### 2. `SafeAreaMargin` (`src/ui/safe_area_margin.gd`)
A drop-in `MarginContainer` extension that automatically applies OS safe-area insets (notches, rounded corners, home indicator bars) on Android and iOS.
- Configurable top, bottom, left, and right inset toggles
- Optional extra padding in pixels
- Automatically updates on viewport size changes

## Installation
1. Copy the desired scripts from `src/` into your Godot 4 project (e.g. `res://addons/mobile_utilities/`).
2. Add them to your scene tree or reference them via their `class_name`.

## License
Released under the [MIT License](LICENSE).
