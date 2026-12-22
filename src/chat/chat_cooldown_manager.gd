class_name ChatCooldownManager
extends Node

## Lightweight anti-spam cooldown manager for Godot 4 mobile games.
## Handles independent rate limits for free-text chat, quick-chat presets,
## and muted player lists.

signal cooldown_started(channel: String, duration: float)
signal cooldown_finished(channel: String)
signal message_blocked(channel: String, remaining_time: float)

@export var free_text_cooldown_sec: float = 6.0
@export var quick_chat_cooldown_sec: float = 6.0

var _cooldowns: Dictionary = {}
var _muted_players: Dictionary = {}


func _process(delta: float) -> void:
	var finished_channels: Array[String] = []
	for channel in _cooldowns.keys():
		_cooldowns[channel] -= delta
		if _cooldowns[channel] <= 0.0:
			finished_channels.append(channel)
	for channel in finished_channels:
		_cooldowns.erase(channel)
		cooldown_finished.emit(channel)


## Returns true if the message can be sent on the given channel ("free_text" or "quick_chat").
func can_send(channel: String = "free_text") -> bool:
	return not _cooldowns.has(channel) or _cooldowns[channel] <= 0.0


## Returns remaining cooldown in seconds (0.0 if ready).
func get_remaining_time(channel: String = "free_text") -> float:
	if not _cooldowns.has(channel):
		return 0.0
	return maxf(0.0, _cooldowns[channel])


## Attempts to consume a chat slot. Returns true if allowed and starts the cooldown.
func try_send(channel: String = "free_text") -> bool:
	if not can_send(channel):
		message_blocked.emit(channel, get_remaining_time(channel))
		return false

	var duration: float = free_text_cooldown_sec if channel == "free_text" else quick_chat_cooldown_sec
	_cooldowns[channel] = duration
	cooldown_started.emit(channel, duration)
	return true


## Mute/unmute helpers for client-side filtering.
func mute_player(player_id: String) -> void:
	_muted_players[player_id] = true


func unmute_player(player_id: String) -> void:
	_muted_players.erase(player_id)


func is_player_muted(player_id: String) -> bool:
	return _muted_players.has(player_id)
