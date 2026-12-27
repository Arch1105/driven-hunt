extends Node
## Shoots whole evenings with a player who reacts a quarter of a second late and only has on/off keys.
## Arguments: difficulty, gun, load, site, other guns, seed, [luck]
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	Config.difficulty = int(a[0]); Config.gun = int(a[1]); Config.load_id = a[2]
	seed(int(a[5]))
	var g := Flight.new()
	g.set_up(int(a[3]), int(a[4])); add_child(g); g.set_process(false)
	var out := []
	g.day_over.connect(func(s): out.append(s))
	g.begin()
	var dt := 1.0 / 30; var t := 0.0; var n := 0; var seen := []; var reach := {}; var voices := 0; var fast := 0.0; var jump := 0.0
	var states := {}; var last := {}; var most := 0; var speeds := {}; var bad := 0
	while out.is_empty() and t < 1500.0:
		n += 1; t += dt
		if n % 900 == 0: await get_tree().process_frame
		g.aim_in = Vector2.ZERO; g.move_in = Vector2.ZERO
		if g.phase == "walk":
			var d := g.spot() - g.pos
			if g._at_peg:
				g.start_or_continue()
				if a.size() > 6: g.luck = float(a[6]); g._next_flock = 5.0
			else:
				var turn := wrapf(rad_to_deg(atan2(d.x, -d.z)) - g.yaw, -180, 180)
				if absf(turn) > 4: g.aim_in.x = signf(turn)
				if absf(turn) < 30: g.move_in.y = 1
		elif g.phase == "final":
			if g.dog_state == "heel" and g.falling.is_empty():
				if g.downs.is_empty(): g.start_or_continue()
				else: g.send_dog()
		else:
			for b in g.birds:
				if g.in_reach(b): reach[b.id] = true
				states[b.state] = states.get(b.state, 0) + 1
				if b.state == "fly" and last.has(b.id):
					var v: float = b.pos.distance_to(last[b.id]) / dt
					fast = maxf(fast, v)
					if v > 45.0: bad += 1
					var k: Array = speeds.get_or_add(b.kind, [0.0, 0]); k[0] += v; k[1] += 1
				last[b.id] = b.pos
			most = maxi(most, g.birds.size())
			var used := 0
			for v in Sfx.voices: used += int(v.owned)
			voices = maxi(voices, used)
			var b = g.best_target()
			var now := Vector3.ZERO
			if b:
				var d2 = g.lead_point(b) - g.muzzle()
				now = Vector3(wrapf(rad_to_deg(atan2(d2.x, -d2.z)) - g.yaw, -180, 180), rad_to_deg(atan2(d2.y, Vector2(d2.x, d2.z).length())) - g.pitch, 1)
			seen.append([now, b != null and g.error_to(b) < g.level["tol"] * 0.75])
			if seen.size() > 8: seen.pop_front()
			var s: Array = seen[0]
			if s[0].z > 0:
				if absf(s[0].x) > g.level["tol"] * 0.5: g.aim_in.x = signf(s[0].x)
				if absf(s[0].y) > g.level["tol"] * 0.5: g.aim_in.y = signf(s[0].y)
				if s[1]: g.fire(0 if g.gun["type"] != "sxs" or g.chamber[0] else 1)
			if g.loaded() == 0 or (b == null and g.loaded() < g.chamber.size() and g.dog_state == "heel"): g.start_reload()
			if b == null and g.dog_state == "heel" and not g.downs.is_empty(): g.send_dog()
		g.step(dt)
	var left := 0
	for v in Sfx.voices: left += int(v.owned)
	var txt := ""
	for k in speeds: txt += "%s %d, " % [k, speeds[k][0] / speeds[k][1] * 2.237]
	print("FLIGHT %s | %s | %s | luck %.2f | came %d in reach %d | hit %d/%d others %d low %d picked %d | %s" % [Config.DIFFICULTIES[Config.difficulty], g.gun_text(), Flight.SITES[g.site]["name"], g.luck, g.seen, reach.size(), g.hits, g.shots, g.others_hits, g.low_shots, g.picked, g.by_kind])
	print("   most birds %d voices %d fastest %d mph over-limit %d states %s | average mph: %s" % [most, voices, fast * 2.237, bad, states, txt])
	var missed := {}
	for l in Speech.log_lines:
		if l.begins_with("Missed"): missed[l] = missed.get(l, 0) + 1
	print("   ", missed)
	get_tree().quit(0 if out.size() == 1 and bad == 0 else 1)
