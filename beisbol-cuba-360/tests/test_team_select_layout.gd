extends SceneTree

var failures := 0

func _initialize() -> void:
	call_deferred("_run_layout_test")

func _run_layout_test() -> void:
	var packed := load("res://scenes/team_select.tscn") as PackedScene
	_expect(packed != null, "la escena inicial debe poder cargarse")
	if packed == null:
		quit(1)
		return

	var screen := packed.instantiate() as Control
	_expect(screen != null, "la escena inicial debe tener una raíz Control")
	if screen == null:
		quit(1)
		return

	root.add_child(screen)
	await process_frame
	await process_frame

	var scroll := screen.find_child("ScrollContainer", true, false) as ScrollContainer
	if scroll == null:
		for child in screen.get_children():
			print("Nodo de pantalla: ", child.name, " (", child.get_class(), ")")
	_expect(scroll != null, "el menú debe contener su área desplazable")
	if scroll != null:
		_expect((scroll.size_flags_horizontal & Control.SIZE_EXPAND) != 0, "el área debe expandirse horizontalmente")
		_expect((scroll.size_flags_vertical & Control.SIZE_EXPAND) != 0, "el área debe expandirse verticalmente")
		_expect(scroll.size.x > 0.0, "el área del menú no debe tener ancho cero")
		_expect(scroll.size.y > 0.0, "el área del menú no debe tener alto cero")
		print("Tamaño del menú: ", scroll.size)

	if failures == 0:
		print("TEAM SELECT LAYOUT TESTS: PASS")
	else:
		push_error("TEAM SELECT LAYOUT TESTS: %d failure(s)" % failures)
	quit(0 if failures == 0 else 1)

func _expect(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		push_error("FAIL: " + message)
