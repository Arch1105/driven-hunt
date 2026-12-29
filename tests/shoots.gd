extends Node
## What each shoot is like when nobody shoots at your peg. Args: shoot guns seed
func _ready() -> void:
	var a := OS.get_cmdline_user_args(); seed(int(a[2])); Config.difficulty = 1
	var which := int(a[0]); var guns := int(a[1]); var bad := 0
	print("SHOOT ", Driven.SHOOTS[which]["name"], ", ", guns, " guns")
	var all := []; var speeds := []; var heights := []; var turns := 0; var routes := {}; var worst := 0.0; var hot_seen := {}
	for day in 2:
		var g := Driven.new(); var o := range(6); o.shuffle(); g.set_up({"shoot": which, "guns": guns, "order": o}); add_child(g); g.set_process(false); g.begin(1 + day * 3 % guns)
		for d in 6:
			g.go_to_peg(); g._start_drive(); g.time_left = 180.0
			var over := {}; var pegs := []; pegs.resize(guns + 1); pegs.fill(0); var most := 0; var reach := {}; var said := Speech.log_lines.size(); var line0 := g._wind_text(); var first := {}
			while g.phase == "drive":
				var t0 := Time.get_ticks_usec(); g.step(0.05); worst = maxf(worst, (Time.get_ticks_usec() - t0) / 1000.0)
				most = maxi(most, g.birds.size())
				for b in g.birds:
					if not first.has(b.id): first[b.id] = true; var w := "front" if b.start.z < -60 else ("behind" if b.start.z > 60 else ("left" if b.dir.x > 0 else "right")); routes[w] = routes.get(w, 0) + 1; if absf(b.bend) > 0.55: turns += 1
					if g.in_reach(b): reach[b.id] = true
					if not over.has(b.id) and b.pos.distance_to(g.muzzle()) < 200 and absf(b.pos.z) < 3.0:
						over[b.id] = true; speeds.append(b.vel.length() * 2.237); heights.append(b.pos.y); var n := clampi(roundi(b.pos.x / 25.0 + (guns + 1) / 2.0), 1, guns); pegs[n] += 1
						if b.pos.y < 5.0 or b.vel.length() > 45.0 or b.vel.length() < 4.0: bad += 1; print("BAD bird ", b.kind, " ", b.pos, " ", b.vel.length())
			var info: Dictionary = Driven.drives_of(g.shoot)[o[d]]
			print("  %s: %d birds, by peg %s, most up %d | you on %d: %d in reach, %s | others shot %d | %s | wind news %d" % [info["name"], g.line_over, pegs.slice(1), most, g.history[-1]["peg"], reach.size(), Driven.peg_worth(g.history[-1]["peg"], guns, Driven.hot_of(g.shoot, o[d])), g.line_drive, line0, Speech.log_lines.slice(said).filter(func(l): return "The wind is" in l).size()])
			all.append(g.line_over); hot_seen[Driven.peg_worth(g.history[-1]["peg"], guns, Driven.hot_of(g.shoot, o[d]))] = hot_seen.get(Driven.peg_worth(g.history[-1]["peg"], guns, Driven.hot_of(g.shoot, o[d])), []) + [reach.size()]
		for i in 3: Sfx.release(null)
		if day == 0: print("  SAID ", Speech.log_lines.slice(-3))
		g.free(); await get_tree().process_frame
	speeds.sort(); heights.sort()
	var pc := func(l: Array, p: float) -> int: return roundi(l[int((l.size() - 1) * p)])
	print("  speed mph 5/50/95/max %d %d %d %d | height %d %d %d %d | curling %d of %d | %s | reach by peg kind %s | worst step %.1f ms" % [pc.call(speeds, .05), pc.call(speeds, .5), pc.call(speeds, .95), speeds[-1], pc.call(heights, .05), pc.call(heights, .5), pc.call(heights, .95), heights[-1], turns, speeds.size(), routes, hot_seen, worst])
	for s in Driven.SHOOTS:
		if Driven.drives_of(s).size() != 6: bad += 1; print("BAD drives")
		for d in Driven.drives_of(s):
			for l in d["life"]:
				if not Sfx.bank.has(Match.LIFE.get(l[0], "life_" + l[0])): bad += 1; print("BAD no sound ", l[0])
			for x in d["sound"] + ["step_" + d["ground"]]:
				if not Sfx.bank.has(x): bad += 1; print("BAD no sound ", x)
	print("SHOOTS bad=", bad); get_tree().quit(bad)
