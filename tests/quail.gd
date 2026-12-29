extends Node
## Hunts quail the way a player would, at each place. Args: place difficulty minutes seed [show]
var bad := 0
func expect(what: String, ok: bool) -> void:
	if not ok: bad += 1; print("BAD ", what, " | ", Speech.last)
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	Config.difficulty = int(a[1]); Config.gun = 0; Config.load_id = "30-6"; seed(int(a[3])); var show_ := a.size() > 4
	var g := Quail.new(); g.set_up(int(a[0]), int(a[2])); add_child(g); g.set_process(false)
	Speech.spoken.connect(func(t): if show_ and g: print("  %.0f %s" % [g.run_time, t]))
	g.begin(); expect("intro", "Press N to follow" in Speech.last)
	var dt := 1.0 / 30.0; var last := ""; var point_at := []; var state_for := {}; var t := 0.0; var far := []; var react := 0.0; var worst := 0; var alive := []; var up_t := 0.0; var up_was := false; var release_far := []
	var singles := 0; var elev := []; var shot_at := []; var most := 0
	while g.phase == "drive" and t < 3700.0:
		t += dt; var t0 := Time.get_ticks_usec(); g.step(dt); worst = maxi(worst, Time.get_ticks_usec() - t0)
		state_for[g.dog_state] = state_for.get(g.dog_state, 0.0) + dt
		if g.dog_state != last:
			if g.dog_state == "point": point_at.append(roundi(g.run_time)); far.append(roundi(g.dog_pos.distance_to(g.pos))); if g._covey(g._pointed)["few"]: singles += 1
			last = g.dog_state
		if g._up and not up_was: up_t = 0.0
		up_was = g._up; up_t += dt; most = maxi(most, g.birds.size())
		if maxf(absf(g.dog_pos.x), absf(g.dog_pos.z)) > Quail.HALF or maxf(absf(g.pos.x), absf(g.pos.z)) > Quail.HALF: expect("left the field", false)
		g.aim_in = Vector2.ZERO
		var b = g.best_target()
		if b:
			react += dt; var d: Vector3 = g.lead_point(b) - g.muzzle(); var turn := wrapf(rad_to_deg(atan2(d.x, -d.z)) - g.yaw, -180, 180); var up := rad_to_deg(atan2(d.y, Vector2(d.x, d.z).length())) - g.pitch
			if react > 0.35: g.aim_in = Vector2(clampf(turn / 14.0, -1, 1), clampf(up / 10.0, -1, 1))
			if react > 0.55 and g.error_to(b) < g._tol(b) * 0.75 and g.loaded() > 0 and randf() < 0.12: var n := g.shots; g.fire(); if g.shots > n: shot_at.append(roundi(d.length())); elev.append(roundi(g.elevation(b)))
			continue
		react = 0.0
		if g.loaded() < 2 and g.reload_left <= 0.0: g.start_reload()
		if g._up or randf() > 0.03: continue
		match g.dog_state:
			"point":
				if g.dog_pos.distance_to(g.pos) < 6.0 and not g._walk_up: release_far.append(roundi(g.dog_pos.distance_to(g.pos))); g.send_dog()
				elif not g._walk_up: g.go_to_peg(); expect("walk up", g._walk_up)
			"hunt": if not g.following: g.go_to_peg(); expect("follow", g.following)
			"wait": if g._lying() > 0: g.send_dog()
	expect("ended", g.phase == "final"); expect("sums", g.picked == g.hits and g.kill_log.filter(func(k): return k[0] != Match.JUST_A_SHOT).size() == g.hits)
	print("%s: %d min, pointed %d (%d singles) at %s" % [Quail.PLACES[g.place]["name"], int(a[2]), point_at.size(), singles, point_at])
	print("  walk up from %s m, flushed %d, most in air %d, shot %d with %d shots, ranges %s elev %s, longest %d, low %d" % [far, g.flushed, most, g.hits, g.shots, shot_at, elev, g.furthest, g.low_shots])
	print("  time %s, coveys left %d, worst step %.1f ms, kinds %s" % [state_for, g.coveys.size(), worst / 1000.0, g.by_kind])
	var got := []; g.day_over.connect(func(s): got.append(s)); g.start_or_continue(); expect("over", got.size() == 1)
	remove_child(g); g.free(); g = null; var left := 0
	for v in Sfx.voices: if v.owned: left += 1
	expect("loops left %d" % left, left == 0)
	print("QUAIL bad=", bad); get_tree().quit(bad)
