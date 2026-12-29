extends Node
## Plays the safari by itself. Args: difficulty rifle load seed minutes how. how is walk, ride or bold.
## walk stalks tracks, ride drives round the camps and stalks from there, bold walks straight at dangerous animals.
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	Config.difficulty = int(a[0]); Config.deer_rifle = int(a[1]); Config.deer_load = a[2]; seed(int(a[3]))
	var minutes := int(a[4]); var how := a[5]
	Config.atv = true; Config.petrol = 20.0; Config.cans = 2
	var t0 := Time.get_ticks_msec()
	var g := Safari.new(); g.set_up(0, minutes); add_child(g); g.set_process(false)
	var out := []; g.day_over.connect(func(s): out.append(s)); g.begin()
	print("start ms ", Time.get_ticks_msec() - t0, " awake ", g.herds.size(), " asleep ", g.asleep.size(), " tracks ", g.tracks.size())
	if a.size() > 7: g._arrive_at(g._map_camps[int(a[7])] + Vector3(5, 0, 5)); g._wake_near(99)
	var said := []; Speech.spoken.connect(func(s): said.append(s))
	var dt := 1.0 / 30; var t := 0.0; var n := 0; var next := 0.0; var worst := 0; var total := 0; var most := 0; var lands := {}; var bad := []; var stops := 0; var states := {}
	while out.is_empty() and t < minutes * 60.0 + 30.0:
		n += 1; t += dt
		if n % 900 == 0: await get_tree().process_frame
		g.aim_in = Vector2.ZERO; g.move_in = Vector2.ZERO
		if g.phase == "final": g.start_or_continue()
		elif g.phase == "drive":
			lands[g._zone(g.pos)["name"]] = true; most = maxi(most, g.birds.size())
			for b in g.birds: states[b.state] = states.get(b.state, 0) + 1
			var b = g.best_target()
			if how == "bold" and b == null:
				for q in g.birds:
					if g.GAME[q.kind].has("temper") and q.seen: g._asked = {"what": q.label, "pos": q.ground, "at": -99.0}
			if g.stance == Rabbits.RIDE:
				if Config.petrol < 5.0 and Config.cans > 0 and absf(g._speed) < 0.4: g.refuel()
				if t > next:
					next = t + 1.0
					if g._walk_to == null and g._pouring <= 0.0:
						stops += 1
						if stops % 2 == 0: g.atv()
						else: g.find_camp(); g.go_to_peg()
			elif g.loaded() == 0: g.start_reload()
			elif b and g._down_for <= 0.0:
				if g._walk_to != null: g.go_to_peg()
				if g.stance == Rabbits.STAND and b.state != "charge": g.kneel()
				if b.state == "charge": g.call_bird()
				var d = g.lead_point(b) - g.muzzle()
				g.aim_in = Vector2(clampf(wrapf(rad_to_deg(atan2(d.x, -d.z)) - g.yaw, -180, 180) / 6.0, -1, 1), clampf((rad_to_deg(atan2(d.y, Vector2(d.x, d.z).length())) - g.pitch) / 4.0, -1, 1))
				if g.error_to(b) < g._tol(b) * 0.7: g.fire()
			elif t > next:
				next = t + 1.5
				if g.stance != Rabbits.STAND and g.stance != Rabbits.SIT: g.set_stance(Rabbits.STAND)
				if not g.downs.is_empty() or not g.strikes.is_empty():
					if g._walk_to == null: g.send_dog(); g.pick_up(); g.go_to_peg()
				elif how == "ride" and fmod(t, 150.0) < 3.0 and g._walk_to == null:
					g._ask("ATV", g.atv_pos); g.go_to_peg()
					if g._flat(g.atv_pos, g.pos) < 6.0: g.atv()
				elif g._walk_to == null:
					if how == "bold" and g._asked.has("pos") and g._asked["what"] != "tracks" and g._flat(g._asked["pos"], g.pos) > 8.0: g.go_to_peg()
					else:
						g.scan()
						if g._asked.get("what", "") != "tracks": g.find_water()
						g.go_to_peg()
					if randf() < 0.1: g.use_call()
		var s0 := Time.get_ticks_usec(); g.step(dt); var us := Time.get_ticks_usec() - s0
		worst = maxi(worst, us); total += us
		if not g.pos.is_finite() or absf(g.pos.x) > 3001: bad.append(g.pos)
	print("worst ms %.1f mean ms %.2f birds most %d tracks %d herds %d asleep %d bad %d" % [worst / 1000.0, total / 1000.0 / n, most, g.tracks.size(), g.herds.size(), g.asleep.size(), bad.size()])
	print("lands ", lands.keys(), " states ", states)
	print("petrol %.1f cans %d knocks %d driven %d" % [Config.petrol, Config.cans, g.knocks, g.driven])
	print(out[0] if not out.is_empty() else "NOT FINISHED")
	var loops := 0
	for v in Sfx.voices: loops += int(v.owned)
	var show := []; for s in said: if show.size() < int(a[6]) and (show.is_empty() or show[-1] != s): show.append(s)
	for s in show: print("  ", s)
	g.free(); print("loops left ", Sfx.voices.filter(func(v): return v.owned).size(), " before free ", loops)
	get_tree().quit()
