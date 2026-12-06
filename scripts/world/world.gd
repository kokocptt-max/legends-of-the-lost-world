extends Control

var details_label: Label
var leader_label: Label

func _ready() -> void:
	_build_interface()
	_show_character("arin")

func _build_interface() -> void:
	var background := ColorRect.new()
	background.color = Color("#182b2a")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_bottom", 22)
	add_child(margin)

	var main_column := VBoxContainer.new()
	main_column.add_theme_constant_override("separation", 14)
	margin.add_child(main_column)

	var heading := Label.new()
	heading.text = "GREENWILD KINGDOM  •  PARTY CAMP"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 28)
	main_column.add_child(heading)

	var subtitle := Label.new()
	subtitle.text = "Choose a hero to inspect their role, attributes, and abilities."
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_font_size_override("font_size", 15)
	main_column.add_child(subtitle)

	var party_row := HBoxContainer.new()
	party_row.alignment = BoxContainer.ALIGNMENT_CENTER
	party_row.add_theme_constant_override("separation", 10)
	main_column.add_child(party_row)

	for character in PartyManager.get_party():
		var hero_button := Button.new()
		hero_button.text = str(character.get("name", "Hero")) + "\n" + str(character.get("class", ""))
		hero_button.custom_minimum_size = Vector2(210, 76)
		hero_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var character_id := str(character.get("id", ""))
		hero_button.pressed.connect(_show_character.bind(character_id))
		party_row.add_child(hero_button)

	var leader_panel := PanelContainer.new()
	leader_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	main_column.add_child(leader_panel)

	var panel_column := VBoxContainer.new()
	panel_column.add_theme_constant_override("separation", 10)
	leader_panel.add_child(panel_column)

	leader_label = Label.new()
	leader_label.add_theme_font_size_override("font_size", 23)
	panel_column.add_child(leader_label)

	details_label = Label.new()
	details_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	details_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	details_label.add_theme_font_size_override("font_size", 16)
	panel_column.add_child(details_label)

	var footer := HBoxContainer.new()
	footer.alignment = BoxContainer.ALIGNMENT_CENTER
	footer.add_theme_constant_override("separation", 12)
	main_column.add_child(footer)

	var back_button := Button.new()
	back_button.text = "BACK TO MAIN MENU"
	back_button.custom_minimum_size = Vector2(220, 48)
	back_button.pressed.connect(_on_back_pressed)
	footer.add_child(back_button)

func _show_character(character_id: String) -> void:
	var character := PartyManager.get_character(character_id)
	if character.is_empty():
		return

	PartyManager.set_leader(character_id)
	leader_label.text = str(character.get("name", "Hero")) + "  —  " + str(character.get("class", ""))
	var stats: Dictionary = character.get("stats", {})
	var ability_lines: Array[String] = []
	for ability in character.get("abilities", []):
		ability_lines.append("• " + str(ability.get("name", "Ability")) + ": " + str(ability.get("description", "")))

	details_label.text = str(character.get("description", "")) + "\n\nROLE: " + str(character.get("role", "")) + "\n\nATTRIBUTES\nHP: " + str(stats.get("hp", 0)) + "    ATTACK: " + str(stats.get("attack", 0)) + "    DEFENSE: " + str(stats.get("defense", 0)) + "    SPEED: " + str(stats.get("speed", 0)) + "\n\nABILITIES\n" + "\n".join(ability_lines) + "\n\nCurrent leader: " + str(character.get("name", "Hero"))

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/ui/main_menu.tscn")
