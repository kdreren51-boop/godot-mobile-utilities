class_name SafeAreaMargin
extends MarginContainer

## Automatically applies mobile safe area insets (notches, rounded corners,
## home indicator bars) to a MarginContainer in Godot 4.

@export var apply_top: bool = true
@export var apply_bottom: bool = true
@export var apply_left: bool = true
@export var apply_right: bool = true
@export var extra_padding_px: int = 0


func _ready() -> void:
	apply_safe_area()
	get_viewport().size_changed.connect(apply_safe_area)


## Reads the OS safe area and updates container margins accordingly.
func apply_safe_area() -> void:
	if not (OS.get_name() == "Android" or OS.get_name() == "iOS"):
		return

	var safe_area: Rect2i = DisplayServer.get_display_safe_area()
	var window_size: Vector2i = DisplayServer.window_get_size()

	var top_inset: int = safe_area.position.y if apply_top else 0
	var left_inset: int = safe_area.position.x if apply_left else 0
	var bottom_inset: int = (window_size.y - (safe_area.position.y + safe_area.size.y)) if apply_bottom else 0
	var right_inset: int = (window_size.x - (safe_area.position.x + safe_area.size.x)) if apply_right else 0

	add_theme_constant_override("margin_top", maxi(0, top_inset) + extra_padding_px)
	add_theme_constant_override("margin_left", maxi(0, left_inset) + extra_padding_px)
	add_theme_constant_override("margin_bottom", maxi(0, bottom_inset) + extra_padding_px)
	add_theme_constant_override("margin_right", maxi(0, right_inset) + extra_padding_px)
