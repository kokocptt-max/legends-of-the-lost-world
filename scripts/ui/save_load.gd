extends Control

var message_label: Label
var slots_container: VBoxContainer

func _ready() -> void:
	_build_ui()

func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = Color("#101a27")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(650, 0)
	center.add_child(panel)

	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 12)
	panel.add_child(column)

	var title := Label.new()
	title.text = "SAVE & LOAD"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	column.add_child(title)

	var note := Label.new()
	note.text = "Choose a slot. Saving replaces the selected slot."
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.add_theme_color_override("font_color", Color("#b8c9d8"))
	column.add_child(note)

	slots_container = VBoxContainer.new()
	slots_container.add_theme_constant_override("separation", 8)
	column.add_child(slots_container)
	_refresh_rows()

	message_label = Label.new()
	message_label.text = "Three independent save slots"
	message_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(message_label)

	var back := Button.new()
	back.text = "BACK TO MENU"
	back.custom_minimum_size.y = 46
	back.pressed.connect(_on_back_pressed)
	column.add_child(back)

func _add_slot_row(slot: int) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	slots_container.add_child(row)

	var summary := SaveManager.get_slot_summary(slot)
	var info := Label.new()
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	if bool(summary.get("exists", false)):
		info.text = "SLOT %d  •  Level %d  •  %s  •  %s" % [
			slot,
			int(summary.get("level", 1)),
			str(summary.get("character", "Arin")),
			_format_playtime(int(summary.get("playtime", 0)))
		]
	else:
		info.text = "SLOT %d  •  Empty" % slot
	row.add_child(info)

	var save_button := Button.new()
	save_button.text = "SAVE"
	save_button.custom_minimum_size = Vector2(90, 42)
	save_button.pressed.connect(_on_save_pressed.bind(slot))
	row.add_child(save_button)

	var load_button := Button.new()
	load_button.text = "LOAD"
	load_button.custom_minimum_size = Vector2(90, 42)
	load_button.disabled = not bool(summary.get("exists", false))
	load_button.pressed.connect(_on_load_pressed.bind(slot))
	row.add_child(load_button)

func _format_playtime(seconds: int) -> String:
	var hours := floori(seconds / 3600.0)
	var minutes := floori((seconds % 3600) / 60.0)
	return "%02d:%02d" % [hours, minutes]

func _on_save_pressed(slot: int) -> void:
	var error := SaveManager.save_slot(slot)
	if error == OK:
		message_label.text = "Slot %d saved successfully." % slot
		_refresh_rows()
	else:
		message_label.text = "Could not save slot %d." % slot

func _on_load_pressed(slot: int) -> void:
	var error := SaveManager.load_slot(slot)
	if error == OK:
		GameFlow.goto_scene(str(SaveManager.current_save_data.get("world", "res://scenes/world/world.tscn")))
	else:
		message_label.text = "Could not load slot %d." % slot

func _refresh_rows() -> void:
	for child in slots_container.get_children():
		slots_container.remove_child(child)
		child.queue_free()
	for slot in range(1, SaveManager.SLOT_COUNT + 1):
		_add_slot_row(slot)

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")
