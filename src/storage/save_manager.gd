class_name SaveManager
extends Node

## Lightweight JSON save/load manager for Godot 4 mobile games.
## Stores user settings (audio, haptics, language, etc.) safely in user://.

signal data_saved(path: String)
signal data_loaded(path: String, data: Dictionary)
signal save_error(message: String)

const DEFAULT_SAVE_PATH: String = "user://settings.json"


## Saves a Dictionary as formatted JSON to the specified path.
func save_data(data: Dictionary, path: String = DEFAULT_SAVE_PATH) -> bool:
	var file := FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		var err: String = "Failed to open file for writing: %s" % error_string(FileAccess.get_open_error())
		save_error.emit(err)
		return false

	var json_string: String = JSON.stringify(data, "\t")
	file.store_string(json_string)
	file.close()
	data_saved.emit(path)
	return true


## Loads a Dictionary from a JSON file. Returns defaults if file does not exist or is invalid.
func load_data(defaults: Dictionary = {}, path: String = DEFAULT_SAVE_PATH) -> Dictionary:
	if not FileAccess.file_exists(path):
		return defaults.duplicate(true)

	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		var err: String = "Failed to open file for reading: %s" % error_string(FileAccess.get_open_error())
		save_error.emit(err)
		return defaults.duplicate(true)

	var content: String = file.get_as_text()
	file.close()

	var json := JSON.new()
	var parse_result: Error = json.parse(content)
	if parse_result != OK or typeof(json.data) != TYPE_DICTIONARY:
		save_error.emit("Invalid JSON format in save file: %s" % path)
		return defaults.duplicate(true)

	var result: Dictionary = defaults.duplicate(true)
	result.merge(json.data, true)
	data_loaded.emit(path, result)
	return result


## Checks if a save file exists at the given path.
func has_save(path: String = DEFAULT_SAVE_PATH) -> bool:
	return FileAccess.file_exists(path)


## Deletes the save file if it exists.
func delete_save(path: String = DEFAULT_SAVE_PATH) -> bool:
	if not FileAccess.file_exists(path):
		return false
	var err: Error = DirAccess.remove_absolute(path)
	return err == OK
