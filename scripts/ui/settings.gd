extends Control

var volume_slider: HSlider
var fullscreen_check: CheckBox
var status_label: Label

func _ready() -> void:
	_build_ui()
	_load_settings()

func _build_ui() -> void:
	var background := ColorRect.new()
	background.color = Color("#101a27")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(520, 0)
	center.add_child(panel)

	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 16)
	panel.add_child(column)

	var title := Label.new()
	title.text = "SETTINGS"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	column.add_child(title)

	var volume_title := Label.new()
	volume_title.text = "MASTER VOLUME"
	column.add_child(volume_title)

	volume_slider = HSlider.new()
	volume_slider.min_value = 0
	volume_slider.max_value = 100
	volume_slider.step = 1
	volume_slider.value = 80
	volume_slider.value_changed.connect(_on_volume_changed)
	column.add_child(volume_slider)

	fullscreen_check = CheckBox.new()
	fullscreen_check.text = "Fullscreen"
	fullscreen_check.toggled.connect(_on_fullscreen_toggled)
	column.add_child(fullscreen_check)

	status_label = Label.new()
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(status_label)

	var back := Button.new()
	back.text = "BACK TO MENU"
	back.custom_minimum_size.y = 46
	back.pressed.connect(_on_back_pressed)
	column.add_child(back)

func _load_settings() -> void:
	var config := ConfigFile.new()
	config.load("user://settings.cfg")
	volume_slider.set_value_no_signal(float(config.get_value("audio", "master_volume", 80.0)))
	fullscreen_check.set_pressed_no_signal(bool(config.get_value("display", "fullscreen", false)))
	_apply_volume(volume_slider.value)
	_apply_fullscreen(fullscreen_check.button_pressed)

func _save_settings() -> void:
	var config := ConfigFile.new()
	config.set_value("audio", "master_volume", volume_slider.value)
	config.set_value("display", "fullscreen", fullscreen_check.button_pressed)
	var error := config.save("user://settings.cfg")
	status_label.text = "Settings saved." if error == OK else "Could not save settings."

func _on_volume_changed(value: float) -> void:
	_apply_volume(value)
	_save_settings()

func _apply_volume(value: float) -> void:
	var bus_index := AudioServer.get_bus_index("Master")
	if bus_index >= 0:
		AudioServer.set_bus_volume_db(bus_index, linear_to_db(maxf(value / 100.0, 0.001)))

func _on_fullscreen_toggled(enabled: bool) -> void:
	_apply_fullscreen(enabled)
	_save_settings()

func _apply_fullscreen(enabled: bool) -> void:
	DisplayServer.window_set_mode(
		DisplayServer.WINDOW_MODE_FULLSCREEN if enabled else DisplayServer.WINDOW_MODE_WINDOWED
	)

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")
