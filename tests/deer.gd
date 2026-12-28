extends Node
## Plays deer stalking by itself. Args: difficulty rifle load ground seed minutes how. how is track, seat, call, walk or still.
## The player reacts a quarter of a second late with on/off keys, and only uses what the game tells it.
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	Config.difficulty = int(a[0]); Config.deer_rifle = int(a[1]); Config.deer_load = a[2]; seed(int(a[4]))
	var minutes := int(a[5]); var how := a[6]
	var g := Deer.new(); g.set_up(int(a[3]), minutes); add_child(g); g.set_process(false)
	var out := []; g.day_over.connect(func(s): out.append(s)); g.begin()
	var dt := 1.0 / 30; var t := 0.0; var n := 0; var log := []; var last := {}; var states := {}; var old := {}; var jump := 0.0
	var next := 0.0; var loops := 0; var insight := 0.0; var reach := 0.0; var firsts := []; var sat := 0.0; var fled := 0; var plans := {}; var near := INF; var acts := {}
	var start := ""; var chased := 0.0; var wounds := 0; var had := {}
	for h in g.herds.values(): start += "%s %dm, " % [h["kind"], g._flat(h["at"], g.pos)]
	while out.is_empty() and t < minutes * 60.0 + 30.0:
		n += 1; t += dt
		if n % 900 == 0: await get_tree().process_frame
		g.aim_in = Vector2.ZERO; g.move_in = Vector2.ZERO; g.running = false
		if g.phase == "final": g.start_or_continue()
		elif g.phase == "drive" and how != "still":
			var b = g.best_target()
			if b: reach += dt
			var any := false
			for q in g.birds: any = any or q.seen
			if any: insight += dt
			if g.loaded() == 0: g.start_reload()
			var now := [Vector3.ZERO, false]
			if b:
				if g._walk_to != null: g.go_to_peg()
				if g.stance == Rabbits.STAND: g.kneel()
				var d2 = g.lead_point(b) - g.muzzle()
				var s1: bool = g.error_to(b) < g._tol(b) * 0.75
				now = [Vector3(wrapf(rad_to_deg(atan2(d2.x, -d2.z)) - g.yaw, -180, 180), rad_to_deg(atan2(d2.y, Vector2(d2.x, d2.z).length())) - g.pitch, 1), s1]
			elif t > next and g.phase == "drive":
				next = t + 1.5
				acts[how] = acts.get(how, 0) + 1
				if how != "still" and (not g.strikes.is_empty() or g._asked.has("blood")) and g.stance != Rabbits.SIT:
					if g._walk_to == null:
						if g.stance != Rabbits.STAND and not any: g.set_stance(Rabbits.STAND)
						chased += 1.5
						if not g._asked.has("blood") and not g._asked.has("struck"): g.send_dog()
						elif g._asked.has("blood"): g._scan_wait = 0.0; g.scan()
						if chased > 150.0: chased = 0.0; g.strikes.clear(); g._asked = {}
						else: g.go_to_peg()
				elif how == "track" and g._walk_to == null:
					if g.stance != Rabbits.STAND and not any: g.set_stance(Rabbits.STAND)
					g._scan_wait = 0.0; g.scan()
					if Speech.last.begins_with("No tracks") or Speech.last.contains("Too old") or Speech.last.contains("stops here"):
						if randf() < 0.5: g.find_feeder()
						else: g.find_water()
					g.go_to_peg()
				elif how == "seat":
					if g.stance != Rabbits.SIT:
						if g._walk_to == null:
							if g._seat_near(g.pos): g.pick_up()
							else: g.find_hide(); g.go_to_peg()
				elif how == "call":
					if g.stance == Rabbits.STAND:
						if g._walk_to == null:
							if g.covers.any(func(c): return g._flat(c, g.pos) < 3.0): g.kneel()
							else: g._asked = {}; g.where_is_peg(); g.go_to_peg()
					elif int(t) % 24 < 2: g.next_call(); g.use_call()
				elif how == "walk": pass
			if how == "walk" and b == null: g.move_in = Vector2(0, 1); if int(t) % 60 == 0: g.yaw += 40.0 * dt
			log.append(now)
			if log.size() > 8: log.pop_front()
			var s: Array = log[0]
			if s[0].z > 0:
				if absf(s[0].x) > 1.0: g.aim_in.x = signf(s[0].x)
				if absf(s[0].y) > 1.0: g.aim_in.y = signf(s[0].y)
				if s[1] and b: g.fire(0)
		var h0 := g.hits
		g.step(dt)
		if g.hits > h0: firsts.append(roundi(t))
		if g.phase != "drive": continue
		for w in g._wounded:
			if not had.has(w): had[w] = true; wounds += 1
		for h in g.herds.values():
			plans[h["plan"]] = plans.get(h["plan"], 0) + 1
			if h["plan"] == "flee" and old.get(h["id"], "") != "flee": fled += 1
			old[h["id"]] = h["plan"]; near = minf(near, g._flat(h["at"], g.pos))
		for b in g.birds:
			states[b.state] = states.get(b.state, 0) + 1
			if last.has(b.id): jump = maxf(jump, last[b.id].distance_to(b.pos) / dt)
			last[b.id] = b.pos
		var used := 0
		for v in Sfx.voices: used += int(v.owned)
		loops = maxi(loops, used)
	var total := 0
	for k in states: total += states[k]
	for k in states: states[k] = "%d%%" % roundi(100.0 * states[k] / total)
	total = 0
	for k in plans: total += plans[k]
	for k in plans: plans[k] = "%d%%" % roundi(100.0 * plans[k] / total)
	print("DEER %s | %s | %s %d min, %s | hits %d shots %d at %s | sighted %d herd animals, in sight %.0fs, in reach %.0fs, nearest %.0fm | answered calls %d | fled %d | %s | herds %s | fastest %.1f m/s | loops %d" % [Config.DIFFICULTIES[Config.difficulty], g.gun_text().left(34), g._place()["name"], minutes, how, g.hits, g.shots, firsts, g.seen, insight, reach, near, g.came, fled, states, plans, jump, loops])
	print("  WOUND wounded %d, healed %d, still out %d, found %d of %d, blood drops %d, biggest %s" % [wounds, g.ended.values().count("healed"), g._wounded.size(), g.downs.filter(func(d): return d["known"]).size(), g.downs.size(), g.blood.size(), g.biggest])
	print("  start: ", start)
	var tracks := g.tracks.size()
	g.free()
	var left := 0
	for v in Sfx.voices: left += int(v.owned)
	print("  tracks %d, loops left over %d, %s" % [tracks, left, out])
	for l in Speech.log_lines: print("  SAY ", l)
	get_tree().quit(0 if out.size() == 1 and left == 0 else 1)
