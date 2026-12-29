extends Node
## Half of a real two-player session through the real menus. Args: host|join port mode[,mode] minutesIndex gun load outfile [speed] [leave|finish]
## Both halves write down where everything is every five seconds, so the two can be compared.
var m: Control
var who := ""
var modes := []
var minutes := 0
var out := []
var speed := 4.0
var special := ""
var last_mark := 0
var seen_game = null
var rounds := 0
var acted := false
var heard := {}
var file := ""
var idle := 0.0
var near := 0.0
var ground := 2
var marks := ""
var kills := []
var score := []
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	who = a[0]; Net.port = int(a[1]); modes = a[2].split(","); minutes = int(a[3]); file = a[6]
	if a.size() > 7: speed = float(a[7])
	if a.size() > 8: special = a[8]
	if a.size() > 9: ground = int(a[9])
	Config.best_deer = 99999; Config.best_safari = 99999; Config.atv = true; Config.petrol = 20.0; Config.cans = 2
	if ground >= 5: Config.deer_rifle = 1; Config.deer_load = "243-80"
	seed(11 if who == "host" else 77)
	Config.last_version = Updater.version
	Config.player_name = "Harry" if who == "host" else "Gina"
	Config.best = 99999; Config.best_flight = 99999; Config.best_rabbits = 99999
	Config.difficulty = 1 if who == "host" else 2
	Config.gun = int(a[4]); Config.load_id = a[5].split("+")[0]
	Config.rifle = int(a[5].split("+")[1]); Config.rifle_load = a[5].split("+")[2]
	m = load("res://scripts/Main.gd").new(); add_child(m)
	Net.friend_shot.connect(func(g, l): heard[str([g, l])] = heard.get(str([g, l]), 0) + 1)
	get_tree().create_timer(85.0, true, false, true).timeout.connect(func(): print(who, " TIMEOUT screen=", m.screen, " phase=", m.game.phase if m.game else "none"); finish())
	await get_tree().create_timer(1.0).timeout
	if who == "host": m._create()
	else:
		await get_tree().create_timer(0.5).timeout
		m.screen = "code"; m._typed = Net.my_code(); m._typed_done()
func finish() -> void:
	var f := FileAccess.open(file, FileAccess.WRITE); f.store_string(JSON.stringify(out)); f.close()
	if marks != "": print("DUO %s %s%s" % [who, marks, extra + extra2])
	print("DUO %s heard friend's shots: %s" % [who, heard]); Net.close(); get_tree().quit()
func pick(i: int) -> void:
	m.index = i; m._choose()
func _process(d: float) -> void:
	if m == null: return
	match m.screen:
		"modes": pick({"pheasant": 0, "flight": 1, "quail": 2, "rabbits": 3, "deer": 4, "safari": 5}[modes[rounds]])
		"pegs": pick(4 if ground == 1 or who == "host" else 6)
		"sites": pick(1)
		"others": pick(2)
		"fields": pick(3)
		"coverts": pick(ground)
		"grounds": pick(ground)
		"times": pick(minutes)
		"results":
			Engine.time_scale = 1.0
			idle += d
			if idle > 0.6:
				idle = 0.0; rounds += 1
				print("KILLS %s %d logged, score %s, %s; last: %s" % [who, kills.size(), score, "right" if kills.size() == score[0] + score[1] else "WRONG", kills.slice(-3).map(func(k): return k[1])])
				print("SHOT NOTES ", shot_notes.size(), " ", shot_notes.slice(-4).map(func(k): return k[1]))
				print("DUO %s results: %s" % [who, m.items]); print("   ", Speech.last.left(330))
				if rounds >= modes.size(): m = null; get_tree().create_timer(0.8).timeout.connect(finish); return
				pick(0)
		"wait": if rounds > 0 and not Net.connected: finish()
	var g: Match = m.game
	if g == null: return
	if g != seen_game:
		seen_game = g; last_mark = 0; Engine.time_scale = speed; Engine.max_fps = 120
		if modes[rounds] == "pheasant": g.drive_seconds = 25.0
	if g is Deer: extra2 = " | points %d to %d, sums %s" % [g.points, g.friend_points, "ok" if g.top[0] <= g.points else "BAD"]
	kills = g.kill_log.filter(func(k): return k[0] != Match.JUST_A_SHOT); shot_notes = g.kill_log.filter(func(k): return k[0] == Match.JUST_A_SHOT); score = [g.hits, g.friend_hits]
	g.aim_in = Vector2.ZERO
	if g is Quail and g.phase == "drive": _walk_up(g)
	if g is Driven: marks = "peg %d friend %d, wind %.1f to %.2f, others %d, day %d, birds %d, last %s" % [g.peg, g.friend_peg, g._wind_want, g._wind_to_want, g.line_bag, g.day_bag(), g.line_over, g.history.map(func(h): return [h["peg"], h["hits"], h["friend"]])]
	if g is Deer and g.phase == "drive": _stalk(g)
	if special in ["pack", "packj"] and g is Deer and g.phase == "drive":
		if g.closing > 0 and closed_at < 0.0: closed_at = g.run_time; print("CLOSING %s at %.0f, time left %.0f, %s" % [who, g.run_time, g.time_left, Speech.last]); var n: int = g.shots; g.fire(); if g.shots > n: print("BAD shot after packing up")
		if who == ("join" if special == "packj" else "host") and g.closing == 0 and not g._friend_waiting.is_empty() and g.run_time > 20.0: g.pack_up_both()
	if g.phase == "final" and closed_at >= 0.0: print("CLOSED %s after %.0f seconds: %s" % [who, g.run_time - closed_at, Speech.last.left(260)]); closed_at = -1.0
	if g.phase == "walk" and not g is Rabbits:
		if not g._at_peg: g.go_to_peg()
		elif not g._me_ready: g.start_or_continue()
	elif g.phase == "final": g.start_or_continue()
	elif g.phase == "drive":
		if special == "leave" and who == "host" and g.run_time > (12.0 if g is Driven else 40.0): print("host leaves"); Net.close(); get_tree().quit(); m = null; return
		if special == "finish" and who == "join" and g.run_time > 60.0 and not acted: acted = true; g.pack_up_both()
		if special == "leave" and g.run_time > (110.0 if g is Quail else 220.0): g.pack_up()
		if g.run_time < 1.0: last_mark = 0
		var mark := int(g.run_time / 5.0)
		if mark > last_mark:
			last_mark = mark
			var row := {}
			for b in g.birds: row[str(b.id)] = [b.pos.x, b.pos.y, b.pos.z, b.get("state") if "state" in b else ""]
			out.append([rounds, g.drive, g.run_time, row])
		if g is Rabbits and not g is Deer and g.stance != Rabbits.LIE and g.run_time > 2.0: g.set_stance(Rabbits.LIE)
		var b = g.best_target()
		if g is Rabbits and not g is Deer and b == null: g.go_to_peg()
		if g.loaded() == 0: g.start_reload()
		if b and randf() < 0.1:
			var d2 = g.lead_point(b) - g.muzzle()
			g.yaw = rad_to_deg(atan2(d2.x, -d2.z)); g.pitch = rad_to_deg(atan2(d2.y, Vector2(d2.x, d2.z).length()))
			if randf() < 0.3: g.fire(0 if g.gun["type"] != "sxs" or g.chamber[0] else 1)

var _acts := 0
## The guest rides the ATV for a while. With "charge", the host sends buffalo at each player in turn.
func _drive_about(g: Safari) -> bool:
	if special == "charge" and who == "host" and _acts < 4 and g.run_time > 45.0 + 45.0 * _acts:
		_acts += 1
		var at: Vector3 = g.friend_pos if _acts % 2 == 1 else g.pos
		g._new_herd("buffalo", at + Vector3(45, 0, 0), false)
		g._charge(g.herds[g._next_herd - 1], 2 if _acts % 2 == 1 else 1)
	extra = " knocks %d driven %d petrol %.1f asleep %d tracks %d friend posture %d engine %s" % [g.knocks, g.driven, Config.petrol, g.asleep.size(), g.tracks.size(), g.friend_posture, g._friend_engine != null]
	if g._down_for > 0.0 or g._pouring > 0.0: return true
	if who == "join" and special != "charge" and g.run_time < 130.0:
		if g.stance != Rabbits.RIDE:
			if g._walk_to == null: g.atv(); if g.stance != Rabbits.RIDE: g.go_to_peg()
		elif g._walk_to == null: g.find_camp(); g.go_to_peg()
		return true
	if g.stance == Rabbits.RIDE: g._walk_to = null; g.atv(); return true
	return false
var extra := ""
var closed_at := -1.0
var flushes := 0
## Both follow the shared dog. The host sends it in, and the guest sends it to fetch.
func _walk_up(g: Quail) -> void:
	marks = "quail found %d flushed %d picked %d of %d, still down %d and %d, dog %s at %s" % [g.found, g.flushed, g.picked, g.hits, g.downs.size(), g.friend_downs.size(), g.dog_state, g.dog_pos.round()]
	if g.loaded() < 2 and g.birds.is_empty(): g.start_reload()
	if g._up or randf() > 0.05: return
	match g.dog_state:
		"point":
			if g.dog_pos.distance_to(g.pos) > 7.0:
				if not g._walk_up: g.go_to_peg()
			elif not g.online or who == ("host" if g.flushed % 2 == 0 else "join"): g.send_dog()
		"hunt": if not g.following: g.go_to_peg()
		"wait": if who == "join" and g._lying() > 0: g.send_dog()
var shot_notes := []
var extra2 := ""

## Follow tracks towards deer, and blow the call now and then.
func _stalk(g: Deer) -> void:
	if g is Safari and _drive_about(g): return
	# Tags most of what it shoots, but leaves whatever falls near the end.
	var mine: Array = g.downs.filter(func(d): return d["mine"])
	if (special == "pack" and who == "join" or special == "packj" and who == "host") and g.closing == 0: mine = []
	if not mine.is_empty() and g.time_left > 12.0 and randf() < 0.05:
		if g.stance == Rabbits.SIT: g.pick_up(); return
		var was: Vector3 = g.pos; g.pos = g._down(mine[0]["pos"]); g.pick_up(); g.pos = was
	marks = "blood %d, wounded by me %d, trails ended %s, my biggest %s, friend's %s" % [g.blood.size(), g._wounded.size(), g.ended.values(), g.biggest, g.friend_biggest]
	if g.best_target():
		if g.stance == Rabbits.STAND: g.kneel()
	elif g.stance != Rabbits.STAND: g.set_stance(Rabbits.STAND)
	elif g._walk_to == null:
		if not g.strikes.is_empty() and not g._asked.has("blood") and not g._asked.has("struck"): g.send_dog(); g.go_to_peg(); return
		g.scan()
		if g._asked.is_empty() or Speech.last.begins_with("No tracks") or "stops here" in Speech.last: g.find_feeder()
		g.go_to_peg()
	if randf() < 0.002: g.use_call()
