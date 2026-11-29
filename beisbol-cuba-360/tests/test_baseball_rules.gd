extends SceneTree

const Rules = preload("res://scripts/baseball_rules.gd")
var failures := 0

func _initialize() -> void:
	_test_three_strikes_make_an_out()
	_test_four_balls_force_a_walk()
	_test_two_strike_foul_does_not_make_a_third_strike()
	_test_two_strike_bunt_foul_is_an_out()
	_test_loaded_walk_scores_exactly_one_run()
	_test_single_moves_runner_from_third_home()
	_test_three_outs_switch_sides_and_clear_bases()
	_test_home_run_scores_batter_and_all_runners()
	_test_top_of_ninth_ends_when_home_team_leads()
	_test_bottom_of_ninth_walkoff_ends_game()
	if failures == 0:
		print("BASEBALL RULES TESTS: PASS")
	else:
		push_error("BASEBALL RULES TESTS: %d failure(s)" % failures)
	quit(0 if failures == 0 else 1)

func _set_bases(rules, values: Array) -> void:
	rules.bases.clear()
	for value in values:
		rules.bases.append(bool(value))

func _expect(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		push_error("FAIL: " + message)

func _test_three_strikes_make_an_out() -> void:
	var rules = Rules.new()
	rules.apply_pitch("strike")
	rules.apply_pitch("strike")
	var result: String = rules.apply_pitch("strike")
	_expect(result == "strikeout" and rules.outs == 1 and rules.strikes == 0, "three strikes record one out and reset the count")

func _test_four_balls_force_a_walk() -> void:
	var rules = Rules.new()
	for i in range(4):
		rules.apply_pitch("ball")
	_expect(rules.bases[0] and rules.balls == 0, "four balls put the batter on first")

func _test_two_strike_foul_does_not_make_a_third_strike() -> void:
	var rules = Rules.new()
	rules.apply_pitch("strike")
	rules.apply_pitch("strike")
	rules.apply_pitch("foul")
	_expect(rules.strikes == 2 and rules.outs == 0, "ordinary foul with two strikes does not strike out")

func _test_two_strike_bunt_foul_is_an_out() -> void:
	var rules = Rules.new()
	rules.apply_pitch("strike")
	rules.apply_pitch("strike")
	var result: String = rules.apply_pitch("bunt_foul")
	_expect(result == "strikeout_on_bunt_foul" and rules.outs == 1, "bunt foul with two strikes records an out")

func _test_loaded_walk_scores_exactly_one_run() -> void:
	var rules = Rules.new()
	_set_bases(rules, [true, true, true])
	rules.apply_pitch("ball")
	rules.apply_pitch("ball")
	rules.apply_pitch("ball")
	rules.apply_pitch("ball")
	_expect(rules.away_runs == 1 and rules.bases == [true, true, true], "bases-loaded walk scores one run and leaves bases loaded")

func _test_single_moves_runner_from_third_home() -> void:
	var rules = Rules.new()
	_set_bases(rules, [false, false, true])
	rules.record_hit(1)
	_expect(rules.away_runs == 1 and rules.bases == [true, false, false], "single scores runner from third and places batter on first")

func _test_three_outs_switch_sides_and_clear_bases() -> void:
	var rules = Rules.new()
	_set_bases(rules, [true, false, true])
	rules.record_out()
	rules.record_out()
	rules.record_out()
	_expect(rules.half == "bottom" and rules.outs == 0 and rules.bases == [false, false, false], "three outs switch to bottom half and clear bases")
	rules.record_out()
	rules.record_out()
	rules.record_out()
	_expect(rules.half == "top" and rules.inning == 2, "six outs advance to top of second")

func _test_home_run_scores_batter_and_all_runners() -> void:
	var rules = Rules.new()
	_set_bases(rules, [true, true, true])
	rules.record_hit(4)
	_expect(rules.away_runs == 4 and rules.bases == [false, false, false], "grand slam scores four and clears the bases")

func _test_top_of_ninth_ends_when_home_team_leads() -> void:
	var rules = Rules.new()
	rules.inning = 9
	rules.half = "top"
	rules.home_runs = 3
	rules.away_runs = 2
	rules.record_out()
	rules.record_out()
	rules.record_out()
	_expect(rules.game_over, "top of ninth ends when home team already leads")

func _test_bottom_of_ninth_walkoff_ends_game() -> void:
	var rules = Rules.new()
	rules.inning = 9
	rules.half = "bottom"
	_set_bases(rules, [false, false, true])
	rules.record_hit(1)
	_expect(rules.home_runs == 1 and rules.game_over, "bottom of ninth walk-off ends the game immediately")
