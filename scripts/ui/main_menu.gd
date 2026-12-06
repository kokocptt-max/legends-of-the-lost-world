extends Control

const WORLD_SCENE := "res://scenes/world/world.tscn"

var status_label: Label

func _ready() -> void:
	_build_interface()

func _build_interface() -> void:
	var background := ColorRect.new()
	background.color = Color("#101a27")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(420, 0)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#1c2b3d")
	panel_style.border_color = Color("#7892a8")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(12)
	panel_style.content_margin_left = 30
	panel_style.content_margin_right = 30
	panel_style.content_margin_top = 28
	panel_style.content_margin_bottom = 28
	panel.add_theme_stylebox_override("panel", panel_style)
	center.add_child(panel)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 14)
	panel.add_child(layout)

	var title := Label.new()
	title.text = "LEGENDS OF THE\nLOST WORLD"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 30)
	layout.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "A JOURNEY BEYOND THE SEVEN SEALS"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_color_override("font_color", Color("#b8c9d8"))
	subtitle.add_theme_font_size_override("font_size", 12)
	layout.add_child(subtitle)

	var spacer := Control.new()
	spacer.custom_minimum_size.y = 12
	layout.add_child(spacer)

	_add_menu_button(layout, "START ADVENTURE", _on_start_pressed)
	_add_menu_button(layout, "SETTINGS", _on_settings_pressed)
	_add_menu_button(layout, "EXIT", _on_exit_pressed)

	status_label = Label.new()
	status_label.text = "DEVELOPMENT BUILD • CHAPTER 0"
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status_label.add_theme_color_override("font_color", Color("#8fa4b8"))
	status_label.add_theme_font_size_override("font_size", 11)
	layout.add_child(status_label)

func _add_menu_button(parent: VBoxContainer, caption: String, action: Callable) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(0, 54)
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.add_theme_font_size_override("font_size", 16)

	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#314a61")
	normal.border_color = Color("#91a9bd")
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(7)
	normal.content_margin_top = 10
	normal.content_margin_bottom = 10
	button.add_theme_stylebox_override("normal", normal)

	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#426784")
	button.add_theme_stylebox_override("hover", hover)
	button.pressed.connect(action)
	parent.add_child(button)

func _on_start_pressed() -> void:
	status_label.text = "ENTERING THE LOST WORLD..."
	var result := get_tree().change_scene_to_file(WORLD_SCENE)
	if result != OK:
		status_label.text = "Unable to open the world scene."

func _on_settings_pressed() -> void:
	status_label.text = "SETTINGS WILL BE ADDED IN A LATER STAGE."

func _on_exit_pressed() -> void:
	get_tree().quit()
