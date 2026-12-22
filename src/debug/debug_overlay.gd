class_name DebugOverlay
extends CanvasLayer

## Lightweight on-screen performance overlay for Godot 4 mobile debugging.
## Displays live FPS, static memory usage (MB), and active node count.

@export var update_interval_sec: float = 0.5
@export var start_visible: bool = true
@export var font_size: int = 16

var _label: Label
var _timer: float = 0.0


func _ready() -> void:
	layer = 100
	_label = Label.new()
	_label.position = Vector2(16, 16)
	_label.add_theme_font_size_override("font_size", font_size)
	_label.add_theme_color_override("font_color", Color(0.2, 1.0, 0.4))
	_label.add_theme_color_override("font_outline_color", Color.BLACK)
	_label.add_theme_constant_override("outline_size", 4)
	add_child(_label)
	visible = start_visible
	_update_stats()


func _process(delta: float) -> void:
	if not visible:
		return
	_timer += delta
	if _timer >= update_interval_sec:
		_timer = 0.0
		_update_stats()


func _update_stats() -> void:
	var fps: int = int(Engine.get_frames_per_second())
	var mem_mb: float = Performance.get_monitor(Performance.MEMORY_STATIC) / (1024.0 * 1024.0)
	var nodes: int = int(Performance.get_monitor(Performance.OBJECT_NODE_COUNT))
	_label.text = "FPS: %d | MEM: %.1f MB | NODES: %d" % [fps, mem_mb, nodes]


## Toggles the visibility of the debug overlay.
func toggle() -> void:
	visible = not visible
