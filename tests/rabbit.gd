extends Node
## Plays an evening of rabbits. Args: difficulty rifle load place seed [still]. The player reacts a
## quarter of a second late with on/off keys. With "still" nobody shoots, to watch how rabbits behave.
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	Config.difficulty = int(a[0]); Config.rifle = int(a[1]); Config.rifle_load = a[2]; seed(int(a[4]))
	var still := a.size() > 5
	var g := Rabbits.new(); g.set_up(int(a[3]), 10); add_child(g); g.set_process(false)
	var out := []; g.day_over.connect(func(s): out.append(s)); g.begin()
	var dt := 1.0 / 60; var t := 0.0; var n := 0; var seen := []; var states := {}; var outside := 0; var fast := 0.0; var high := 0.0; var jump := 0.0
	var loops := 0; var last := {}; var dry := 0.0; var longest := 0.0; var bolts := 0; var was := {}; var creep := -99.0; var under := 0.0
	while out.is_empty() and t < 1500.0:
		if t > 600.0 and g.phase == "drive": g.pack_up()
		n += 1; t += dt
		if n % 1200 == 0: await get_tree().process_frame
		g.aim_in = Vector2.ZERO; g.move_in = Vector2.ZERO
		if g.phase == "final":
			if g.dog_state == "heel":
				if g.downs.is_empty(): g.start_or_continue()
				else: g.send_dog()
		elif not still:
			var b = g.best_target()
			if b == null and t - creep > 20.0 and g.reload_left <= 0.0:
				creep = t; g.go_to_peg()
				if g.stance != Rabbits.LIE: g.lie_down()
			if g.loaded() == 0: g.start_reload()
			var now := [Vector3.ZERO, false]
			if b:
				var d2 = g.lead_point(b) - g.muzzle()
				now = [Vector3(wrapf(rad_to_deg(atan2(d2.x, -d2.z)) - g.yaw, -180, 180), rad_to_deg(atan2(d2.y, Vector2(d2.x, d2.z).length())) - g.pitch, 1), g.error_to(b) < g.level["tol"] * 0.75]
			seen.append(now)
			if seen.size() > 15: seen.pop_front()
			var s: Array = seen[0]
			if s[0].z > 0:
				if absf(s[0].x) > g.level["tol"] * 0.5: g.aim_in.x = signf(s[0].x)
				if absf(s[0].y) > g.level["tol"] * 0.5: g.aim_in.y = signf(s[0].y)
				if s[1]: g.fire(0)
		g.step(dt)
		outside += g.birds.size()
		if g.birds.is_empty() and g.phase == "drive": dry += dt; longest = maxf(longest, dry)
		else: dry = 0.0
		for b in g.birds:
			states[b.state] = states.get(b.state, 0) + 1
			high = maxf(high, b.pos.y); under = minf(under, b.pos.y)
			if b.state == "bolt" and was.get(b.id, "") != "bolt": bolts += 1
			was[b.id] = b.state
			if last.has(b.id): jump = maxf(jump, last[b.id].distance_to(b.pos) / dt)
			fast = maxf(fast, Vector2(b.vel.x, b.vel.z).length()); last[b.id] = b.pos
		var used := 0
		for v in Sfx.voices: used += int(v.owned)
		loops = maxi(loops, used)
	var total := 0
	for k in states: total += states[k]
	for k in states: states[k] = "%d%%" % roundi(100.0 * states[k] / total)
	var left := 0
	print("RABBITS %s | %s | %s | out on average %.1f, longest with none %.0fs, went to ground %d | %s | top speed %.1f m/s, moved at most %.1f m/s, highest %.2f lowest %.2f | loops %d | hits %d shots %d picked %d down %d dog %s | %s" % [Config.DIFFICULTIES[Config.difficulty], g.gun_text(), Rabbits.PLACES[g.place]["name"], float(outside) / n, longest, bolts, states, fast, jump, high, under, loops, g.hits, g.shots, g.picked, g.downs.size(), g.dog_state, out])
	g.free()
	for v in Sfx.voices: left += int(v.owned)
	print("  loops left over ", left)
	if not still:
		for l in Speech.log_lines.slice(3, 21): print("  SAY ", l)
	get_tree().quit(0 if out.size() == 1 and left == 0 else 1)
