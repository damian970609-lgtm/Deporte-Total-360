extends Control

const TeamCatalogScript = preload("res://scripts/team_catalog.gd")

var database: Dictionary = {}
var teams: Array = []
var mode_selector: OptionButton
var home_selector: OptionButton
var away_selector: OptionButton
var home_stadium_label: Label
var away_stadium_label: Label
var home_heading: Label
var away_heading: Label
var cuba_note: Label
var rival_input: LineEdit
var quality_selector: OptionButton
var quality_detail: Label

func _ready() -> void:
	database = TeamCatalogScript.load_database()
	teams = TeamCatalogScript.get_teams(database)
	_build_screen()
	_fill_team_selectors()
	_update_team_details()
	_update_mode()

func _build_screen() -> void:
	var background := ColorRect.new()
	background.color = Color("#071321")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(center)

	var scroll := ScrollContainer.new()
	scroll.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	# CenterContainer manages its child geometry; explicitly expand the scroll area.
	# Without these flags it can collapse to minimum size on Android, hiding the menu.
	scroll.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	center.add_child(scroll)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(320, 0)
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.add_child(panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_bottom", 22)
	panel.add_child(margin)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 12)
	margin.add_child(layout)

	var brand := Label.new()
	brand.text = "BÉISBOL CUBA 360°"
	brand.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	brand.add_theme_font_size_override("font_size", 32)
	brand.add_theme_color_override("font_color", Color("#F4F0DF"))
	layout.add_child(brand)

	var subtitle := Label.new()
	subtitle.text = "SERIE NACIONAL • SELECCIÓN CUBA"
	subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	subtitle.add_theme_color_override("font_color", Color("#D1B45A"))
	layout.add_child(subtitle)

	var divider := HSeparator.new()
	layout.add_child(divider)

	_add_heading(layout, "COMPETENCIA")
	mode_selector = OptionButton.new()
	mode_selector.add_item("65.ª Serie Nacional 2026-2027")
	mode_selector.add_item("Selección Cuba — Santo Domingo 2026")
	mode_selector.item_selected.connect(_update_mode)
	layout.add_child(mode_selector)

	home_heading = _add_heading(layout, "EQUIPO LOCAL")
	home_selector = OptionButton.new()
	home_selector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	home_selector.item_selected.connect(_update_team_details)
	layout.add_child(home_selector)
	home_stadium_label = _detail_label()
	layout.add_child(home_stadium_label)

	away_heading = _add_heading(layout, "EQUIPO VISITANTE")
	away_selector = OptionButton.new()
	away_selector.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	away_selector.item_selected.connect(_update_team_details)
	layout.add_child(away_selector)
	away_stadium_label = _detail_label()
	layout.add_child(away_stadium_label)

	cuba_note = _detail_label()
	cuba_note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	layout.add_child(cuba_note)

	_add_heading(layout, "CALIDAD GRÁFICA")
	quality_selector = OptionButton.new()
	quality_selector.add_item("Automática — según RAM del teléfono")
	quality_selector.add_item("Baja")
	quality_selector.add_item("Equilibrada")
	quality_selector.add_item("Alta")
	quality_selector.add_item("Ultra")
	quality_selector.select(DevicePerformance.selected_mode)
	quality_selector.item_selected.connect(_on_quality_selected)
	layout.add_child(quality_selector)
	quality_detail = _detail_label()
	var report := DevicePerformance.get_device_report()
	var total_ram := int(report.get("total_ram_mb", 0))
	var active_profile := String(DevicePerformance.current_profile.get("name", "Bajo"))
	if total_ram > 0:
		quality_detail.text = "RAM detectada: %.1f GB • Perfil: %s. Se ajustará durante el partido." % [float(total_ram) / 1024.0, active_profile]
	else:
		quality_detail.text = "Perfil automático conservador: %s. Se ajustará con los FPS porque esta plataforma no informa RAM exacta." % active_profile
	layout.add_child(quality_detail)

	rival_input = LineEdit.new()
	rival_input.placeholder_text = "Nombre del rival internacional"
	rival_input.text = "Rival internacional"
	layout.add_child(rival_input)

	var spacer := Control.new()
	spacer.size_flags_vertical = Control.SIZE_EXPAND_FILL
	layout.add_child(spacer)

	var start_button := Button.new()
	start_button.text = "JUGAR PARTIDO"
	start_button.custom_minimum_size = Vector2(0, 58)
	start_button.add_theme_font_size_override("font_size", 22)
	start_button.pressed.connect(_start_match)
	layout.add_child(start_button)

	var footer := Label.new()
	footer.text = "Prototipo en desarrollo • controles clásicos en implementación"
	footer.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	footer.add_theme_font_size_override("font_size", 12)
	footer.add_theme_color_override("font_color", Color("#98A5B5"))
	layout.add_child(footer)

func _on_quality_selected(index: int) -> void:
	DevicePerformance.set_quality_mode(index)
	quality_detail.text = "Perfil activo: " + String(DevicePerformance.current_profile.get("name", "Automático"))

func _add_heading(parent: VBoxContainer, text_value: String) -> Label:
	var label := Label.new()
	label.text = text_value
	label.add_theme_color_override("font_color", Color("#D1B45A"))
	parent.add_child(label)
	return label

func _detail_label() -> Label:
	var label := Label.new()
	label.add_theme_font_size_override("font_size", 13)
	label.add_theme_color_override("font_color", Color("#AFC0D2"))
	return label

func _fill_team_selectors() -> void:
	for option in [home_selector, away_selector]:
		option.clear()
		for team_variant in teams:
			if typeof(team_variant) != TYPE_DICTIONARY:
				continue
			var team: Dictionary = team_variant
			var label := "%s — %s" % [String(team.get("name", "Equipo")), String(team.get("nickname", ""))]
			option.add_item(label)
	home_selector.select(_find_team_index("IND"))
	away_selector.select(_find_team_index("MTZ"))

func _find_team_index(team_id: String) -> int:
	for index in range(teams.size()):
		if String(teams[index].get("id", "")) == team_id:
			return index
	return 0

func _selected_team(option: OptionButton) -> Dictionary:
	if option.selected < 0 or option.selected >= teams.size():
		return {}
	var value: Variant = teams[option.selected]
	return value if typeof(value) == TYPE_DICTIONARY else {}

func _update_team_details(_index: int = -1) -> void:
	var home := _selected_team(home_selector)
	var away := _selected_team(away_selector)
	home_stadium_label.text = "Estadio: " + String(home.get("stadium", "Por definir"))
	away_stadium_label.text = "Visitante: " + String(away.get("city", "Por definir"))

func _update_mode(_index: int = -1) -> void:
	var cuba_mode := mode_selector.selected == 1
	home_selector.visible = not cuba_mode
	away_selector.visible = not cuba_mode
	home_stadium_label.visible = not cuba_mode
	away_stadium_label.visible = not cuba_mode
	home_heading.visible = not cuba_mode
	away_heading.visible = not cuba_mode
	rival_input.visible = cuba_mode
	cuba_note.visible = cuba_mode
	if cuba_mode:
		var national: Dictionary = database.get("nationalTeam", {})
		var tournaments: Array = national.get("tournaments", [])
		var tournament: Dictionary = tournaments[0] if not tournaments.is_empty() else {}
		var roster: Dictionary = tournament.get("roster", {})
		var player_count := 0
		for group in roster.values():
			if group is Array:
				player_count += group.size()
		cuba_note.text = "Convocatoria histórica cargada: Santo Domingo 2026 • %d jugadores • Mánager: %s. El partido actual todavía usa modelos 3D provisionales; la selección de titulares se conectará en la siguiente etapa." % [player_count, String(tournament.get("manager", "No confirmado"))]
	else:
		cuba_note.text = ""

func _start_match() -> void:
	var root := get_tree().root
	var home_name := "Industriales"
	var away_name := "Matanzas"
	var stadium := "Latinoamericano"
	var competition := "serie_nacional"
	var home_id := "IND"
	var away_id := "MTZ"
	if mode_selector.selected == 1:
		home_name = "Selección Cuba"
		away_name = rival_input.text.strip_edges()
		if away_name.is_empty():
			away_name = "Rival internacional"
		stadium = "Estadio por seleccionar"
		competition = "seleccion_cuba"
		home_id = "CUB"
		away_id = "OPP"
	else:
		var home := _selected_team(home_selector)
		var away := _selected_team(away_selector)
		home_name = String(home.get("name", home_name))
		away_name = String(away.get("name", away_name))
		home_id = String(home.get("id", home_id))
		away_id = String(away.get("id", away_id))
		stadium = String(home.get("stadium", stadium))
	root.set_meta("match_home_name", home_name)
	root.set_meta("match_away_name", away_name)
	root.set_meta("match_stadium_name", stadium)
	root.set_meta("match_home_team_id", home_id)
	root.set_meta("match_away_team_id", away_id)
	root.set_meta("competition_mode", competition)
	var error := get_tree().change_scene_to_file("res://scenes/main.tscn")
	if error != OK:
		push_error("No se pudo abrir la escena del partido. Error: " + str(error))
