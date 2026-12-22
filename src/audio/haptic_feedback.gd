class_name HapticFeedback
extends Node

## Lightweight haptic/vibration feedback helper for Godot 4 mobile games.
## Provides semantic presets (light tap, medium, heavy, success, error)
## with a built-in enable/disable toggle.

@export var enabled: bool = true


func _is_mobile() -> bool:
	return OS.get_name() == "Android" or OS.get_name() == "iOS"


## Triggers a short, subtle vibration for UI button taps.
func tap_light() -> void:
	if enabled and _is_mobile():
		Input.vibrate_handheld(20)


## Triggers a medium vibration for game actions (e.g., placing a tile or card).
func tap_medium() -> void:
	if enabled and _is_mobile():
		Input.vibrate_handheld(45)


## Triggers a stronger vibration for important events (e.g., winning a round).
func tap_heavy() -> void:
	if enabled and _is_mobile():
		Input.vibrate_handheld(85)


## Double-pulse pattern for errors or invalid moves.
func play_error() -> void:
	if not (enabled and _is_mobile()):
		return
	Input.vibrate_handheld(40)
	await get_tree().create_timer(0.08).timeout
	Input.vibrate_handheld(40)


## Toggle haptics on/off from game settings.
func set_enabled(value: bool) -> void:
	enabled = value
