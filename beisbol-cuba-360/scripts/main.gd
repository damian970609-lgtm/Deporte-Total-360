extends Node3D

const GREEN := Color("#276b3c")
const DIRT := Color("#98603a")
const WHITE := Color("#f4f0df")
const BLUE := Color("#16477c")
const RED := Color("#bd3030")

var inning := 1
var half_inning := "ALTA"
var outs := 0
var balls := 0
var strikes := 0
var away_runs := 0
var home_runs := 0
var bases := [false, false, false]
var pitch_active := false
var pitch_elapsed := 0.0
var ball_in_play := false
var ball_velocity := Vector3.ZERO
var pitch_start := Vector3(0, 1.0, -1.5)
var pitch_end := Vector3(0, 0.8, 6.0)
var game_over := false
var ball: MeshInstance3D
var status_label: Label
var score_label: Label
var count_label: Label
var home_team_name := "Industriales"
var away_team_name := "Matanzas"
var stadium_name := "Latinoamericano"
var home_team_id := "IND"
var away_team_id := "MTZ"
var home_team_color := Color("#123B72")
var away_team_color := Color("#C62832")

func _ready() -> void:
	var root := get_tree().root
	home_team_name = String(root.get_meta("match_home_name", "Industriales"))
	away_team_name = String(root.get_meta("match_away_name", "Matanzas"))
	stadium_name = String(root.get_meta("match_stadium_name", "Latinoamericano"))
	home_team_id = String(root.get_meta("match_home_team_id", "IND"))
	away_team_id = String(root.get_meta("match_away_team_id", "MTZ"))
	_load_team_colors()
	_build_stadium()
	_build_players()
	_build_ball()
	_build_hud()
	_update_hud()

func _process(delta: float) -> void:
	if pitch_active:
		pitch_elapsed += delta
		var t := clampf(pitch_elapsed / 0.85, 0.0, 1.0)
		ball.position = pitch_start.lerp(pitch_end, t)
		if t >= 1.0:
			pitch_active = false
			strikes += 1
			status_label.text = "¡Strike!"
			if strikes >= 3:
				outs += 1
				_reset_count()
				_check_three_outs()
			_update_hud()
	if ball_in_play:
		ball.position += ball_velocity * delta
		ball_velocity.y -= 9.8 * delta
		if ball.position.y <= 0.15:
			ball.position.y = 0.15
			ball_in_play = false
			_resolve_hit()

func _load_team_colors() -> void:
	if home_team_id == "CUB":
		home_team_color = Color("#C72C37")
		away_team_color = Color("#174B87")
		return
	var file := FileAccess.open("res://data/serie_nacional_2026_27.json", FileAccess.READ)
	if file == null:
		return
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		return
	var team_data: Array = parsed.get("teams", [])
	for team_variant in team_data:
		if typeof(team_variant) != TYPE_DICTIONARY:
			continue
		var team: Dictionary = team_variant
		var uniform: Dictionary = team.get("uniform", {})
		var home_uniform: Dictionary = uniform.get("home", {})
		var away_uniform: Dictionary = uniform.get("away", {})
		if String(team.get("id", "")) == home_team_id:
			home_team_color = Color(String(home_uniform.get("primary", "#123B72")))
		if String(team.get("id", "")) == away_team_id:
			away_team_color = Color(String(away_uniform.get("primary", "#C62832")))

func _build_stadium() -> void:
	var world := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#071321")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.72, 0.78, 0.88)
	env.ambient_light_energy = 0.8
	world.environment = env
	add_child(world)

	var camera := Camera3D.new()
	camera.position = Vector3(0, 14, 22)
	camera.rotation_degrees = Vector3(-28, 0, 0)
	camera.current = true
	camera.fov = 52
	add_child(camera)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48, -25, 0)
	sun.light_energy = 1.2
	sun.shadow_enabled = bool(DevicePerformance.current_profile.get("dynamic_shadows", false))
	sun.add_to_group("dynamic_shadow_light")
	add_child(sun)

	_box("Jardines", Vector3(0, -0.35, 0), Vector3(46, 0.5, 48), _material(GREEN))
	_box("Tierra del cuadro", Vector3(0, -0.07, 2), Vector3(16, 0.12, 16), _material(DIRT))
	_box("Home", Vector3(0, 0.04, 9), Vector3(1, 0.08, 0.8), _material(WHITE))
	_box("Primera", Vector3(6, 0.08, 3), Vector3(0.8, 0.16, 0.8), _material(WHITE))
	_box("Segunda", Vector3(0, 0.08, -3), Vector3(0.8, 0.16, 0.8), _material(WHITE))
	_box("Tercera", Vector3(-6, 0.08, 3), Vector3(0.8, 0.16, 0.8), _material(WHITE))
	_cylinder("Montículo", Vector3(0, 0.05, 0), 1.5, 0.25, _material(DIRT))
	_box("Cerca de jardines", Vector3(0, 2, -22), Vector3(42, 4, 0.7), _material(Color("#263b36")))
	for x in range(-18, 19, 6):
		_box("Gradas", Vector3(x, 3, -25), Vector3(5.5, 5, 2), _material(Color("#24384e")))

func _build_players() -> void:
	_player("Lanzador", Vector3(0, 0.9, -0.8), home_team_color)
	_player("Bateador", Vector3(1.2, 0.9, 7.4), away_team_color)
	_player("Receptor", Vector3(0, 0.8, 10), home_team_color)
	_player("Primera base", Vector3(6.5, 0.8, 2.5), home_team_color)
	_player("Segunda base", Vector3(1, 0.8, -3.8), home_team_color)
	_player("Tercera base", Vector3(-6.5, 0.8, 2.5), home_team_color)
	_player("Jardinero izquierdo", Vector3(-14, 0.8, -10), home_team_color)
	_player("Jardinero central", Vector3(0, 0.8, -15), home_team_color)
	_player("Jardinero derecho", Vector3(14, 0.8, -10), home_team_color)
	_player("Campocorto", Vector3(-3, 0.8, -3), home_team_color)

func _player(label: String, pos: Vector3, color: Color) -> void:
	var body := MeshInstance3D.new()
	var capsule := CapsuleMesh.new()
	capsule.radius = 0.34
	capsule.height = 1.65
	body.mesh = capsule
	body.position = pos
	body.material_override = _material(color)
	body.name = label
	add_child(body)

func _build_ball() -> void:
	ball = MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = 0.16
	mesh.height = 0.32
	ball.mesh = mesh
	ball.material_override = _material(WHITE)
	ball.position = pitch_start
	add_child(ball)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := PanelContainer.new()
	panel.set_anchors_preset(Control.PRESET_TOP_WIDE)
	panel.offset_bottom = 112
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.04, 0.09, 0.15, 0.92)
	style.set_corner_radius_all(12)
	panel.add_theme_stylebox_override("panel", style)
	layer.add_child(panel)

	var column := VBoxContainer.new()
	panel.add_child(column)
	score_label = Label.new()
	score_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	score_label.add_theme_font_size_override("font_size", 24)
	column.add_child(score_label)
	count_label = Label.new()
	count_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(count_label)
	status_label = Label.new()
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status_label.text = "Estadio: " + stadium_name + " • " + home_team_name + " vs " + away_team_name
	column.add_child(status_label)

	var buttons := HBoxContainer.new()
	buttons.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	buttons.offset_top = -96
	buttons.offset_bottom = -16
	buttons.alignment = BoxContainer.ALIGNMENT_CENTER
	buttons.add_theme_constant_override("separation", 24)
	layer.add_child(buttons)
	var pitch_button := Button.new()
	pitch_button.text = "LANZAR"
	pitch_button.custom_minimum_size = Vector2(210, 72)
	pitch_button.add_theme_font_size_override("font_size", 22)
	pitch_button.pressed.connect(_on_pitch)
	buttons.add_child(pitch_button)
	var swing_button := Button.new()
	swing_button.text = "BATEAR"
	swing_button.custom_minimum_size = Vector2(210, 72)
	swing_button.add_theme_font_size_override("font_size", 22)
	swing_button.pressed.connect(_on_swing)
	buttons.add_child(swing_button)

func _on_pitch() -> void:
	if game_over or pitch_active or ball_in_play:
		return
	pitch_active = true
	pitch_elapsed = 0.0
	ball.position = pitch_start
	status_label.text = "¡Lanzamiento! Pulsa BATEAR en el momento justo."

func _on_swing() -> void:
	if game_over:
		return
	if pitch_active:
		if pitch_elapsed >= 0.42 and pitch_elapsed <= 0.78:
			pitch_active = false
			ball_in_play = true
			ball_velocity = Vector3(randf_range(-4, 4), 7.5, randf_range(-13, -8))
			status_label.text = "¡Contacto! La pelota está en juego."
		else:
			status_label.text = "Swing fuera de tiempo."
			strikes += 1
			pitch_active = false
			ball.position = pitch_start
			if strikes >= 3:
				outs += 1
				_reset_count()
				_check_three_outs()
			_update_hud()
	elif not ball_in_play:
		status_label.text = "Espera el lanzamiento."

func _resolve_hit() -> void:
	var result := randi_range(1, 4)
	if result == 1:
		status_label.text = "¡Hit sencillo!"
		_advance_runners(1)
	elif result == 2:
		status_label.text = "¡Doble!"
		_advance_runners(2)
	elif result == 3:
		status_label.text = "¡Triple!"
		_advance_runners(3)
	else:
		status_label.text = "¡Jonrón!"
		_award_runs(1)
		for occupied in bases:
			if occupied:
				_award_runs(1)
		bases = [false, false, false]
	_reset_count()
	ball.position = pitch_start
	_update_hud()

func _advance_runners(distance: int) -> void:
	for i in range(2, -1, -1):
		if bases[i]:
			var destination := i + distance
			if destination >= 3:
				_award_runs(1)
			else:
				bases[destination] = true
			bases[i] = false
	if distance >= 3:
		_award_runs(1)
	else:
		bases[distance - 1] = true

func _reset_count() -> void:
	balls = 0
	strikes = 0

func _check_three_outs() -> void:
	if outs >= 3:
		outs = 0
		bases = [false, false, false]
		if half_inning == "ALTA":
			half_inning = "BAJA"
		else:
			half_inning = "ALTA"
			inning += 1
		if inning > 9:
			game_over = true
			status_label.text = "Final del juego. %s %d - %d %s" % [home_team_name, home_runs, away_runs, away_team_name]

func _award_runs(amount: int) -> void:
	if half_inning == "ALTA":
		away_runs += amount
	else:
		home_runs += amount

func _update_hud() -> void:
	score_label.text = "%s  %d  -  %d  %s" % [home_team_name, home_runs, away_runs, away_team_name]
	count_label.text = "%s %d  |  Bolas: %d  Strikes: %d  Outs: %d  Bases: %s" % [half_inning, inning, balls, strikes, outs, _bases_text()]

func _bases_text() -> String:
	var names: Array[String] = []
	for i in range(3):
		names.append("●" if bases[i] else "○")
	return " ".join(names)

func _material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.82
	return material

func _box(label: String, pos: Vector3, size: Vector3, material: Material) -> void:
	var node := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	node.mesh = mesh
	node.position = pos
	node.material_override = material
	node.name = label
	add_child(node)

func _cylinder(label: String, pos: Vector3, radius: float, height: float, material: Material) -> void:
	var node := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius
	mesh.height = height
	node.mesh = mesh
	node.position = pos
	node.material_override = material
	node.name = label
	add_child(node)
