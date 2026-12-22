class_name ReconnectTimer
extends Node

## Exponential backoff reconnection timer for Godot 4 multiplayer games.
## Useful for WebSocket or TCP clients recovering from mobile network drops.

signal reconnect_attempt(attempt_number: int, delay_seconds: float)
signal reconnect_exhausted(total_attempts: int)

@export var base_delay_sec: float = 1.5
@export var max_delay_sec: float = 20.0
@export var max_attempts: int = 8
@export var jitter_ratio: float = 0.2

var _attempts: int = 0
var _is_waiting: bool = false
var _remaining: float = 0.0


func _process(delta: float) -> void:
	if not _is_waiting:
		return
	_remaining -= delta
	if _remaining <= 0.0:
		_is_waiting = false
		reconnect_attempt.emit(_attempts, get_last_delay())


## Schedules the next reconnection attempt using exponential backoff with jitter.
## Returns false if max_attempts has been reached.
func schedule_next() -> bool:
	if _attempts >= max_attempts:
		_is_waiting = false
		reconnect_exhausted.emit(_attempts)
		return false

	_attempts += 1
	_remaining = get_last_delay()
	_is_waiting = true
	return true


## Returns the calculated delay for the current attempt.
func get_last_delay() -> float:
	var exp_delay: float = minf(max_delay_sec, base_delay_sec * pow(2.0, maxf(0.0, _attempts - 1)))
	var jitter: float = exp_delay * jitter_ratio * randf_range(-1.0, 1.0)
	return maxf(0.5, exp_delay + jitter)


## Call this once the connection is successfully restored.
func reset() -> void:
	_attempts = 0
	_is_waiting = false
	_remaining = 0.0


func get_attempt_count() -> int:
	return _attempts


func is_waiting() -> bool:
	return _is_waiting
