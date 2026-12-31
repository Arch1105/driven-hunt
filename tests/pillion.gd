extends "res://tests/duo.gd"
## Riding on the back of a friend's ATV, with two real players. Same args as duo.gd. The host drives and the guest rides.
var begun := false
var bad := 0
var far_most := 0.0
var saw := []
var g: Safari
func expect(what: String, ok: bool) -> void:
	print("PILLION %s %s: %s" % [who, "ok " if ok else "BAD", what] + ("" if ok else "   last: " + Speech.last))
	if not ok: bad += 1
func rest(s: float) -> void: await get_tree().create_timer(s).timeout
func until(f: Callable, s: float) -> bool:
	var end: float = g.run_time + s
	while g.run_time < end and is_instance_valid(g):
		if f.call(): return true
		await get_tree().process_frame
	return f.call()
func said(t: String) -> bool: return Speech.log_lines.slice(-12).any(func(l): return t in l)
func _stalk(game: Deer) -> void:
	g = game
	if g.stance == Rabbits.BACK and g.friend_posture == Rabbits.RIDE: far_most = maxf(far_most, g._flat(g.pos, g.friend_pos))
	if begun: return
	begun = true
	g._mercy = {1: 99999.0, 2: 99999.0}
	if who == "host": _driver()
	else: _rider()
func _driver() -> void:
	g.atv(); expect("driver is on", g.stance == Rabbits.RIDE)
	expect("friend gets on", await until(func(): return g.friend_posture == Rabbits.BACK, 60.0)); expect("driver told", said("gets on the back"))
	g.where_am_i(); expect("C says so", "is on the back" in Speech.last)
	await rest(4.0)
	for i in 1: g.find_camp(); g.find_camp(); g.go_to_peg()
	await rest(25.0); expect("drove far with a passenger", g.driven > 150.0); expect("still on the back", g.friend_posture == Rabbits.BACK)
	g._walk_to = null; await until(func(): return absf(g._speed) < 0.1, 10.0)
	var n: int = g.shots; g._fire_wait = 0.0; g.fire(); expect("driver cannot shoot", g.shots == n)
	g._new_herd("impala", g.pos + Vector3(45, 0, 0), false); var h: Dictionary = g.herds[g._next_herd - 1]; h["pause"] = 90.0
	expect("friend shoots one from the back", await until(func(): return g.friend_shots > 0 and g.friend_hits > 0, 60.0)); expect("and stayed on", g.friend_posture == Rabbits.BACK)
	g._tell("knocked", [-5, 2]); await rest(1.5); expect("driver stays on when friend is knocked off", g.stance == Rabbits.RIDE and g.friend_posture == Rabbits.LIE)
	expect("friend back on", await until(func(): return g.friend_posture == Rabbits.BACK, 60.0))
	expect("friend off by themselves", await until(func(): return g.friend_posture == Rabbits.STAND, 30.0)); expect("told off", said("has got off"))
	expect("friend on a third time", await until(func(): return g.friend_posture == Rabbits.BACK, 30.0)); await rest(3.0)
	g.atv(); expect("driver off", g.stance == Rabbits.STAND); await rest(2.0); expect("friend off too", g.friend_posture == Rabbits.STAND)
	g.atv(); expect("last time on", await until(func(): return g.friend_posture == Rabbits.BACK, 30.0)); await rest(2.0)
	print("PILLION host done bad=", bad); m = null; Net.close(); get_tree().quit()
func _get_on() -> bool:
	if not await until(func(): return g.friend_posture == Rabbits.RIDE, 30.0): return false
	g.set_stance(Rabbits.STAND)
	g._walk_to = g.friend_pos
	g._asked = {"what": "friend", "pos": g.friend_pos, "at": -99.0}
	# Stopping to look at an animal stops the walk, so keep setting off.
	await until(func():
		g._walk_to = g.friend_pos if g._flat(g.pos, g.friend_pos) > 3.0 else null
		if g.stance != Rabbits.STAND: g.stance = Rabbits.STAND
		return g._flat(g.pos, g.friend_pos) < 4.0, 60.0)
	print("PILLION at %.1f m, posture %d speed %.1f stance %d phase %s downs %d" % [g._flat(g.pos, g.friend_pos), g.friend_posture, g._friend_speed, g.stance, g.phase, g.downs.size()])
	g._walk_to = null
	g.pick_up()
	return g.stance == Rabbits.BACK
func _rider() -> void:
	g.pick_up(); expect("cannot get on from far", g.stance != Rabbits.BACK)
	expect("gets on", await _get_on()); expect("told", said("You get on the back"))
	g.set_stance(Rabbits.LIE); expect("cannot lie down", g.stance == Rabbits.BACK and "Press E" in Speech.last)
	g.go_to_peg(); expect("N refused", g._walk_to == null and "is driving" in Speech.last)
	g.refuel(); expect("P refused", "Only" in Speech.last)
	expect("C says where", _where()); expect("own friend not in the way", not g._friend_in_the_way())
	expect("gathers speed", await until(func(): return g._friend_speed > 7.0, 40.0))
	g.pick_up(); expect("no jumping off at speed", g.stance == Rabbits.BACK and "slow down" in Speech.last)
	g.scan(); expect("no tracking at speed", "Slow down" in Speech.last)
	expect("one engine heard", g._friend_engine != null and g._friend_engine.gain < -5.0 and g._engine.is_empty())
	var a: float = g._friend_speed; var n: int = g.shots; g._fire_wait = 0.0
	if g.loaded() > 0 and g.reload_left <= 0.0: g.fire(); expect("shoots while moving at %.0f" % a, g.shots == n + 1)
	expect("knocked off", await until(func(): return g._down_for > 0.0, 120.0)); expect("shot one", g.hits > 0)
	print("PILLION furthest from the driver %.2f m" % far_most); expect("kept up", far_most < 6.0)
	await until(func(): return g._down_for <= 0.0, 20.0); expect("on again", await _get_on()); await rest(2.0)
	g.pick_up(); expect("E gets off", g.stance == Rabbits.STAND); await rest(3.0)
	expect("third time", await _get_on())
	expect("off when the driver gets off", await until(func(): return g.stance == Rabbits.STAND, 20.0)); await rest(0.2); expect("told why", said("so you get off too"))
	expect("fourth time", await _get_on())
	expect("friend leaves", await until(func(): return not g.online, 20.0)); await rest(0.5); expect("off, and can walk", g.stance == Rabbits.STAND)
	var p: Vector3 = g.pos; await until(func(): g._walk_to = p + Vector3(20, 0, 0); return false, 3.0); expect("walks", g._flat(p, g.pos) > 2.0)
	print("PILLION join done bad=", bad); m = null; get_tree().quit()
func _where() -> bool:
	g.where_am_i(); return "on the back of the ATV" in Speech.last
