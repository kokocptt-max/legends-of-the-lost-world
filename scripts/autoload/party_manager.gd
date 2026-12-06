extends Node

const CHARACTER_DATA_PATH := "res://data/characters.json"
const DEFAULT_PARTY := ["arin", "mira", "kael", "lyra"]

var characters: Array = []
var active_party: Array = DEFAULT_PARTY.duplicate()
var leader_id: String = "arin"

func _ready() -> void:
	_load_characters()

func _load_characters() -> void:
	if not FileAccess.file_exists(CHARACTER_DATA_PATH):
		push_error("Character data file is missing: " + CHARACTER_DATA_PATH)
		return

	var file := FileAccess.open(CHARACTER_DATA_PATH, FileAccess.READ)
	if file == null:
		push_error("Could not open character data file.")
		return

	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY or not parsed.has("characters"):
		push_error("Character data JSON has an invalid format.")
		return

	characters = parsed["characters"]

func get_characters() -> Array:
	return characters.duplicate(true)

func get_character(character_id: String) -> Dictionary:
	for character in characters:
		if character.get("id", "") == character_id:
			return character.duplicate(true)
	return {}

func get_party() -> Array:
	var result: Array = []
	for character_id in active_party:
		var character := get_character(str(character_id))
		if not character.is_empty():
			result.append(character)
	return result

func set_leader(character_id: String) -> bool:
	if not active_party.has(character_id) or get_character(character_id).is_empty():
		return false
	leader_id = character_id
	return true

func get_leader() -> Dictionary:
	return get_character(leader_id)

func reset_party() -> void:
	active_party = DEFAULT_PARTY.duplicate()
	leader_id = "arin"
