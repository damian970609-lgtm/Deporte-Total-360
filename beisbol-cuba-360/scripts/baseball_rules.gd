extends RefCounted
class_name BaseballRules

var regulation_innings: int
var inning := 1
var half := "top"
var outs := 0
var balls := 0
var strikes := 0
var home_runs := 0
var away_runs := 0
var bases: Array[bool] = [false, false, false]
var game_over := false

func _init(innings: int = 9) -> void:
	regulation_innings = maxi(1, innings)

func apply_pitch(result: String) -> String:
	if game_over:
		return "game_over"
	match result:
		"ball":
			balls += 1
			if balls >= 4:
				_apply_walk()
				_reset_count()
				_check_walk_off()
				return "walk"
			return "ball"
		"strike":
			strikes += 1
			if strikes >= 3:
				_record_out()
				return "strikeout"
			return "strike"
		"foul":
			if strikes < 2:
				strikes += 1
			return "foul"
		"bunt_foul":
			if strikes >= 2:
				_record_out()
				return "strikeout_on_bunt_foul"
			strikes += 1
			return "foul"
		"hit_by_pitch":
			_apply_walk()
			_reset_count()
			_check_walk_off()
			return "hit_by_pitch"
		_:
			push_warning("Resultado de lanzamiento desconocido: " + result)
			return "invalid_pitch_result"

func record_out() -> void:
	if game_over:
		return
	_record_out()

func record_hit(bases_taken: int) -> String:
	if game_over:
		return "game_over"
	if bases_taken < 1 or bases_taken > 4:
		return "invalid_hit"
	if bases_taken == 4:
		_score_runs(1)
		for occupied in bases:
			if occupied:
				_score_runs(1)
		bases = [false, false, false]
	else:
		var new_bases: Array[bool] = [false, false, false]
		for base_index in range(2, -1, -1):
			if bases[base_index]:
				var destination := base_index + bases_taken
				if destination >= 3:
					_score_runs(1)
				else:
					new_bases[destination] = true
		new_bases[bases_taken - 1] = true
		bases = new_bases
	_reset_count()
	_check_walk_off()
	return "home_run" if bases_taken == 4 else "hit"

func _apply_walk() -> void:
	if bases[0]:
		if bases[1]:
			if bases[2]:
				_score_runs(1)
			bases[2] = true
		bases[1] = true
	bases[0] = true

func _record_out() -> void:
	outs += 1
	_reset_count()
	if outs < 3:
		return
	outs = 0
	bases = [false, false, false]
	if half == "top":
		half = "bottom"
		if inning >= regulation_innings and home_runs > away_runs:
			game_over = true
	else:
		if inning >= regulation_innings and home_runs != away_runs:
			game_over = true
		else:
			half = "top"
			inning += 1

func _score_runs(amount: int) -> void:
	if half == "top":
		away_runs += amount
	else:
		home_runs += amount

func _check_walk_off() -> void:
	if half == "bottom" and inning >= regulation_innings and home_runs > away_runs:
		game_over = true

func _reset_count() -> void:
	balls = 0
	strikes = 0

func state() -> Dictionary:
	return {
		"inning": inning,
		"half": half,
		"outs": outs,
		"balls": balls,
		"strikes": strikes,
		"home_runs": home_runs,
		"away_runs": away_runs,
		"bases": bases.duplicate(),
		"game_over": game_over,
		"regulation_innings": regulation_innings
	}
