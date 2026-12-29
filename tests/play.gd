extends Node
## Plays a whole day with a player who reacts late and only has on/off keys.
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	Config.difficulty = int(a[0]); Config.gun = int(a[1])
	seed(int(a[0]) * 10 + int(a[1]) + 5)
	var g := Driven.new(); g.set_up({"shoot": int(a[2]) if a.size() > 2 else 0, "guns": int(a[3]) if a.size() > 3 else 10})
	g.set_process(false)
	add_child(g)
	var out := []
	g.day_over.connect(func(s): out.append(s))
	var start := mini(8, g.line); var want := []; for i in 6: want.append((start - 1 + i * 3) % g.line + 1)
	g.begin(start)
	var dt := 1.0 / 60
	var pegs := []; var walk_ok := 0; var seen := []; var reach := 0; var spawned := {}; var walk_t := 0.0
	var t := 0.0; var on := 0.0; var routes := 0; var maxv := 0
	var n := 0
	while out.is_empty() and t < 2600.0:
		n += 1; t += dt
		if n % 1500 == 0: await get_tree().process_frame
		g.aim_in = Vector2.ZERO; g.move_in = Vector2.ZERO
		if g.phase == "walk":
			walk_t += dt
			var d := g.peg_pos(g.peg) - g.pos
			if g._at_peg:
				if g.dog_state == "heel" and g.downs.is_empty() and g.falling.is_empty() or walk_t > 90.0:
					pegs.append(g.peg); walk_ok += 1; walk_t = 0.0; g.start_or_continue()
				elif g.dog_state == "heel" and not g.downs.is_empty(): g.send_dog()
			else:
				var turn := wrapf(rad_to_deg(atan2(d.x, -d.z)) - g.yaw, -180, 180)
				if absf(turn) > 4: g.aim_in.x = signf(turn)
				if absf(turn) < 30: g.move_in.y = 1
				g.running = true
		elif g.phase == "final":
			if g.dog_state == "heel" and g.downs.is_empty() and g.falling.is_empty(): g.start_or_continue()
			elif g.dog_state == "heel" and not g.downs.is_empty(): g.send_dog()
		else:
			for b in g.birds:
				if b.mine and not spawned.has(b): spawned[b] = false
				if b.mine and g.in_reach(b) and not spawned[b]: spawned[b] = true; reach += 1
			var b = g.best_target()
			var now := Vector3.ZERO
			if b:
				var d2 = g.lead_point(b) - g.muzzle()
				now = Vector3(wrapf(rad_to_deg(atan2(d2.x, -d2.z)) - g.yaw, -180, 180), rad_to_deg(atan2(d2.y, Vector2(d2.x, d2.z).length())) - g.pitch, 1)
			seen.append([now, b != null and g.error_to(b) < g.level["tol"] * 0.75])
			if seen.size() > 15: seen.pop_front()   # quarter of a second late
			var s: Array = seen[0]
			if s[0].z > 0:
				if absf(s[0].x) > g.level["tol"] * 0.5: g.aim_in.x = signf(s[0].x)
				if absf(s[0].y) > g.level["tol"] * 0.5: g.aim_in.y = signf(s[0].y)
				if s[1]: g.fire(0 if g.gun["type"] != "sxs" or g.chamber[0] else 1)
			if g.loaded() == 0: g.start_reload()
		g.step(dt)
	var used := 0
	for v in Sfx.voices: used += int(v.owned)
	print("RESULT %s/%s time=%d pegs=%s birds=%d reachable=%d %s loops_left=%d" % [Config.DIFFICULTIES[Config.difficulty], g.gun_text(), t, pegs, spawned.size(), reach, out, used])
	if a.size() > 4:
		for l in Speech.log_lines.slice(0, 22): print("  SAY ", l)
	get_tree().quit(0 if out.size() == 1 and pegs == want else 1)
