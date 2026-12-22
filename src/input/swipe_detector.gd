class_name SwipeDetector
extends Node

## Lightweight touch/mouse swipe gesture detector for Godot 4 mobile games.
## Emits directional signals for left, right, up, and down swipes.

signal swiped(direction: Vector2, start_pos: Vector2, end_pos: Vector2)
signal swiped_left
signal swiped_right
signal swiped_up
signal swiped_down

@export var min_swipe_distance_px: float = 60.0
@export var max_swipe_time_sec: float = 0.6
@export var allow_mouse_for_testing: bool = true

var _is_dragging: bool = false
var _start_pos: Vector2 = Vector2.ZERO
var _start_time_msec: int = 0


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if event.pressed:
			_begin_drag(event.position)
		elif _is_dragging:
			_end_drag(event.position)
	elif allow_mouse_for_testing and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_begin_drag(event.position)
		elif _is_dragging:
			_end_drag(event.position)


func _begin_drag(pos: Vector2) -> void:
	_is_dragging = true
	_start_pos = pos
	_start_time_msec = Time.get_ticks_msec()


func _end_drag(pos: Vector2) -> void:
	_is_dragging = false
	var elapsed_sec: float = (Time.get_ticks_msec() - _start_time_msec) / 1000.0
	if elapsed_sec > max_swipe_time_sec:
		return

	var delta: Vector2 = pos - _start_pos
	if delta.length() < min_swipe_distance_px:
		return

	var direction: Vector2
	if absf(delta.x) > absf(delta.y):
		direction = Vector2.RIGHT if delta.x > 0.0 else Vector2.LEFT
		if direction == Vector2.RIGHT:
			swiped_right.emit()
		else:
			swiped_left.emit()
	else:
		direction = Vector2.DOWN if delta.y > 0.0 else Vector2.UP
		if direction == Vector2.DOWN:
			swiped_down.emit()
		else:
			swiped_up.emit()

	swiped.emit(direction, _start_pos, pos)
