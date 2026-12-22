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

### 3. `ReconnectTimer` (`src/network/reconnect_timer.gd`)
An exponential backoff reconnection timer with jitter for WebSocket/TCP multiplayer clients recovering from mobile network drops.
- Configurable base delay, max delay, max attempts, and jitter ratio
- Signals: `reconnect_attempt`, `reconnect_exhausted`

### 4. `HapticFeedback` (`src/audio/haptic_feedback.gd`)
A mobile haptic/vibration feedback helper with semantic presets.
- Presets: `tap_light()`, `tap_medium()`, `tap_heavy()`, `play_error()`
- Built-in enable/disable toggle for settings screens

### 5. `SaveManager` (`src/storage/save_manager.gd`)
A lightweight JSON save/load manager for safely storing user preferences (audio, haptics, language) in `user://`.
- Automatic fallback to default values if the file is missing or corrupted
- Signals: `data_saved`, `data_loaded`, `save_error`

### 6. `SwipeDetector` (`src/input/swipe_detector.gd`)
A touch and mouse swipe gesture detector for mobile UI navigation and gameplay.
- Directional signals: `swiped_left`, `swiped_right`, `swiped_up`, `swiped_down`, and `swiped`
- Configurable minimum distance, maximum duration, and desktop mouse testing toggle

### 7. `DebugOverlay` (`src/debug/debug_overlay.gd`)
A lightweight on-screen performance overlay for mobile debugging.
- Displays live FPS, static memory usage (MB), and active node count
- Adjustable update interval, font size, and visibility toggle

## Installation
1. Copy the desired scripts from `src/` into your Godot 4 project (e.g. `res://addons/mobile_utilities/`).
2. Add them to your scene tree or reference them via their `class_name`.

## License
Released under the [MIT License](LICENSE).
