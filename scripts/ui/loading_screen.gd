extends Control

var progress_bar: ProgressBar
var detail_label: Label
var load_started := false

func _ready() -> void:
	_build_ui()
	load_started = true

func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = Color("#101a27")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var column := VBoxContainer.new()
	column.custom_minimum_size = Vector2(420, 0)
	column.add_theme_constant_override("separation", 18)
	center.add_child(column)

	var title := Label.new()
	title.text = "PREPARING THE LOST WORLD"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 25)
	column.add_child(title)

	detail_label = Label.new()
	detail_label.text = "Gathering the memories of Elyndra..."
	detail_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	detail_label.add_theme_color_override("font_color", Color("#b8c9d8"))
	column.add_child(detail_label)

	progress_bar = ProgressBar.new()
	progress_bar.custom_minimum_size = Vector2(0, 18)
	progress_bar.min_value = 0.0
	progress_bar.max_value = 1.0
	progress_bar.value = 0.0
	column.add_child(progress_bar)

func _process(_delta: float) -> void:
	if not load_started or GameFlow.pending_scene_path.is_empty():
		return

	var progress: Array = []
	var status := ResourceLoader.load_threaded_get_status(GameFlow.pending_scene_path, progress)
	if not progress.is_empty():
		progress_bar.value = float(progress[0])

	if status == ResourceLoader.THREAD_LOAD_LOADED:
		var packed_scene := ResourceLoader.load_threaded_get(GameFlow.pending_scene_path) as PackedScene
		if packed_scene == null:
			detail_label.text = "Could not load this area."
			return
		GameFlow.pending_scene_path = ""
		get_tree().change_scene_to_packed(packed_scene)
	elif status == ResourceLoader.THREAD_LOAD_FAILED:
		detail_label.text = "Loading failed. Please return to the menu."
