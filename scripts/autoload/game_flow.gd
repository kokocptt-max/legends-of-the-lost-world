extends Node

const LOADING_SCENE := "res://scenes/ui/loading_screen.tscn"

var pending_scene_path: String = ""

func goto_scene(scene_path: String) -> void:
	if not ResourceLoader.exists(scene_path):
		push_error("Scene does not exist: " + scene_path)
		return

	pending_scene_path = scene_path
	var request_error := ResourceLoader.load_threaded_request(scene_path)
	if request_error != OK and request_error != ERR_BUSY:
		push_error("Could not start loading scene: " + scene_path)
		return

	var scene_error := get_tree().change_scene_to_file(LOADING_SCENE)
	if scene_error != OK:
		push_error("Could not open loading screen.")
