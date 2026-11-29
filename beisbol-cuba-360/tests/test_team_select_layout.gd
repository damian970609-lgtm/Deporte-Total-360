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

	var scroll := _find_scroll_container(screen)
	if scroll == null:
		_print_tree(screen, 0)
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

func _find_scroll_container(node: Node) -> ScrollContainer:
	if node is ScrollContainer:
		return node as ScrollContainer
	for child in node.get_children():
		var found := _find_scroll_container(child)
		if found != null:
			return found
	return null

func _print_tree(node: Node, depth: int) -> void:
	print("  ".repeat(depth), node.get_class(), " name=", node.name)
	for child in node.get_children():
		_print_tree(child, depth + 1)
