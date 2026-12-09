extends RefCounted
class_name TeamCatalog

const DATA_PATH := "res://data/serie_nacional_2026_27.json"

static func load_database() -> Dictionary:
	if not FileAccess.file_exists(DATA_PATH):
		push_error("No existe el catálogo de la Serie Nacional: " + DATA_PATH)
		return {}
	var file := FileAccess.open(DATA_PATH, FileAccess.READ)
	if file == null:
		push_error("No se pudo abrir el catálogo de la Serie Nacional.")
		return {}
	var parsed: Variant = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		push_error("El catálogo de la Serie Nacional no contiene un objeto JSON válido.")
		return {}
	return parsed as Dictionary

static func get_teams(database: Dictionary) -> Array:
	var teams: Variant = database.get("teams", [])
	return teams if typeof(teams) == TYPE_ARRAY else []

static func find_team(database: Dictionary, team_id: String) -> Dictionary:
	for team_variant in get_teams(database):
		if typeof(team_variant) == TYPE_DICTIONARY:
			var team: Dictionary = team_variant
			if String(team.get("id", "")) == team_id:
				return team
	return {}

static func listed_player_count(team: Dictionary) -> int:
	var players: Variant = team.get("players", {})
	if typeof(players) != TYPE_DICTIONARY:
		return 0
	var total := 0
	for category in players.values():
		if typeof(category) == TYPE_ARRAY:
			total += category.size()
	return total
