extends Node

const SLOT_COUNT := 3
const SAVE_VERSION := 1

var current_save_data: Dictionary = {
	"world": "res://scenes/world/world.tscn",
	"player_level": 1,
	"player_exp": 0,
	"playtime_seconds": 0,
	"active_character": "Arin",
	"party": ["Arin", "Mira", "Kael", "Lyra"]
}

func _slot_path(slot: int) -> String:
	return "user://save_slot_%d.cfg" % slot

func is_valid_slot(slot: int) -> bool:
	if slot < 1 or slot > SLOT_COUNT:
		return false
	var config := ConfigFile.new()
	return config.load(_slot_path(slot)) == OK

func get_slot_summary(slot: int) -> Dictionary:
	if slot < 1 or slot > SLOT_COUNT:
		return {}
	var config := ConfigFile.new()
	if config.load(_slot_path(slot)) != OK:
		return {"exists": false}
	return {
		"exists": true,
		"level": int(config.get_value("progress", "player_level", 1)),
		"character": str(config.get_value("progress", "active_character", "Arin")),
		"playtime": int(config.get_value("progress", "playtime_seconds", 0))
	}

func save_slot(slot: int) -> Error:
	if slot < 1 or slot > SLOT_COUNT:
		return ERR_INVALID_PARAMETER

	var config := ConfigFile.new()
	config.set_value("meta", "version", SAVE_VERSION)
	config.set_value("meta", "saved_at", Time.get_datetime_string_from_system())
	config.set_value("progress", "world", str(current_save_data.get("world", "res://scenes/world/world.tscn")))
	config.set_value("progress", "player_level", int(current_save_data.get("player_level", 1)))
	config.set_value("progress", "player_exp", int(current_save_data.get("player_exp", 0)))
	config.set_value("progress", "playtime_seconds", int(current_save_data.get("playtime_seconds", 0)))
	config.set_value("progress", "active_character", str(current_save_data.get("active_character", "Arin")))
	config.set_value("progress", "party", current_save_data.get("party", ["Arin", "Mira", "Kael", "Lyra"]))
	return config.save(_slot_path(slot))

func load_slot(slot: int) -> Error:
	if slot < 1 or slot > SLOT_COUNT:
		return ERR_INVALID_PARAMETER

	var config := ConfigFile.new()
	var error := config.load(_slot_path(slot))
	if error != OK:
		return error

	current_save_data = {
		"world": str(config.get_value("progress", "world", "res://scenes/world/world.tscn")),
		"player_level": int(config.get_value("progress", "player_level", 1)),
		"player_exp": int(config.get_value("progress", "player_exp", 0)),
		"playtime_seconds": int(config.get_value("progress", "playtime_seconds", 0)),
		"active_character": str(config.get_value("progress", "active_character", "Arin")),
		"party": config.get_value("progress", "party", ["Arin", "Mira", "Kael", "Lyra"])
	}
	return OK
