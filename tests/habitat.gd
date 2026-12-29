extends Node
## Checks the safari's tables fit together, that animals start and stay in their own country, and that there are
## no more of them to the kilometre than there should be. Args: seed
var bad := 0
func ok(what: String, yes: bool) -> void:
	if not yes: bad += 1; print("BAD ", what)
func _ready() -> void:
	seed(int(OS.get_cmdline_user_args()[0]))
	var t0 := Time.get_ticks_msec(); Safari._map(); print("map ms ", Time.get_ticks_msec() - t0)
	ok("prices", Safari.GAME.keys().all(func(k): return Safari.WORTH.has(k)) and Safari.WORTH.size() == Safari.GAME.size())
	for k in Safari.GAME:
		var a: Dictionary = Safari.GAME[k]
		for f in ["name", "male", "female", "group", "kg", "her_kg", "points", "tough", "chest", "keen", "voice", "alarm", "speaks", "carry"]: ok(k + " " + f, a.has(f))
		for f in ["voice", "alarm"]:
			for s in (a[f] if a[f] is Array else [a[f]]): ok("%s sound %s" % [k, s], Sfx.bank.has(s))
		ok(k + " lives somewhere", Safari.LANDS.any(func(l): return l["herds"].has(k)))
		ok(k + " rack", (a["points"][1] > a["points"][0]) == a.has("rack"))
		ok(k + " has a call", k in ["giraffe", "lion"] or Safari.LURES.any(func(c): return c["for"].has(k)))
		for i in 200:
			var made: Array = Deer.born(a, k, i % 2, 2)
			ok(k + " born", made[1] > 0 and Safari._worth(k, made[1], made[2], [[1, "heart"]])["all"] > 0)
	for c in Safari.LURES: ok("call " + c["name"], Sfx.bank.has(c["sound"]) and c["for"].all(func(k): return Safari.GAME.has(k)) and (c.has("carry") or Safari.GAME.has(c["kind"])))
	for l in Safari.LANDS:
		for s in l["sound"]: ok("bed " + s, Sfx.bank.has(s))
		for e in l["life"]: ok("life " + e[0], Sfx.bank.has("life_" + e[0]))
		ok(l["name"] + " herds", l["herds"].keys().all(func(k): return Safari.GAME.has(k)))
	for i in Safari._map_camps.size(): ok("camp %d in its country" % i, Safari._land_at(Safari._map_camps[i]) == i)
	Config.atv = false
	var g := Safari.new(); g.set_up(0, 0); add_child(g); g.set_process(false)
	t0 = Time.get_ticks_msec(); g._use_map(); g._stock(); print("stock ms ", Time.get_ticks_msec() - t0, " herds ", g.asleep.size())
	var per := {}; var area := {}; var wrong := 0
	for c in Safari._where: area[c] = area.get(c, 0) + 0.0004
	for h in g.asleep:
		var l := Safari._land_at(h["at"]); per[l] = per.get(l, 0) + 1
		if not Safari.LANDS[l]["herds"].has(h["kind"]): wrong += 1
	print("started outside their country ", wrong); ok("start at home", wrong < 6)
	for l in area:
		var by: float = per.get(l, 0) / area[l]
		print("  %s %.1f km2, %d herds, %.1f to the km2, was meant %.1f, waters %d licks %d" % [Safari.LANDS[l]["name"], area[l], per.get(l, 0), by, Safari.LANDS[l]["crowd"], Safari._map_waters.filter(func(p): return Safari._land_at(p) == l).size(), Safari._map_licks.filter(func(p): return Safari._land_at(p) == l).size()])
		ok("crowding", by < Safari.LANDS[l]["crowd"] * 1.25 + 3.0 / area[l])
	# Send every kind off many times and see where it means to go.
	var gone := 0; var out := 0; var tries := 0
	for h in g.asleep.duplicate():
		if tries > 400: break
		tries += 1
		var herd := {"id": 1, "kind": h["kind"], "at": h["at"], "goal": h["at"], "plan": "browse", "until": 0.0, "pause": 0.0}
		for i in 12:
			g._set_off(herd); herd["at"] = herd["goal"]; gone += 1
			if not g._zone(herd["at"])["herds"].has(h["kind"]): out += 1
	print("walks %d, to country that is not theirs %d" % [gone, out]); ok("stay at home", out < gone * 0.01)
	g.free(); print("habitat bad=", bad); get_tree().quit(bad)
