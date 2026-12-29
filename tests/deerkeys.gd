extends "res://tests/keys.gd"
## Deer stalking through the real menus, with key events only.
func hear(what: String, k: Key, part: String) -> void:
	await key(k); expect(what, Speech.log_lines.slice(-4).any(func(l): return part in l))
func _ready() -> void:
	Config.deer_records = {}; Config.best_deer = 0
	Config.deer_rifle = 0; Config.deer_load = "308-150"
	Net.port = 58291
	m = load("res://Main.tscn").instantiate()
	add_child(m)
	await get_tree().create_timer(0.9).timeout
	await key(KEY_ENTER); await key(KEY_DOWN); await key(KEY_DOWN); expect("stalking rifle choice", "Stalking rifle, for deer" in Speech.last)
	await key(KEY_ENTER); expect("deer rifle menu", m.screen == "guns" and m.items.size() == DeerRifles.LIST.size() and "Sako" in Speech.last)
	await key(KEY_END); await key(KEY_ENTER); expect("deer load menu", m.screen == "loads" and m.items.size() == 2)
	await key(KEY_ESCAPE); expect("escape to rifles", m.screen == "guns"); await key(KEY_ENTER); await key(KEY_DOWN); await key(KEY_ENTER)
	expect("deer rifle chosen", Config.deer_rifle == DeerRifles.LIST.size() - 1 and Config.deer_load == "470-500s" and Config.rifle == 0 and "Deer stalking" in Speech.last)
	await key(KEY_ENTER); expect("grounds", m.screen == "grounds" and m.items.size() == 8 and "Old oak forest" in Speech.last)
	await key(KEY_ESCAPE); expect("escape to main", m.screen == "main" and "Deer stalking" in Speech.last); await key(KEY_ENTER)
	await key(KEY_DOWN); await key(KEY_ENTER); expect("times", m.screen == "times" and m.items.size() == 4)
	await key(KEY_ESCAPE); expect("escape to grounds", m.screen == "grounds"); await key(KEY_ENTER)
	await key(KEY_HOME); expect("three minutes first", "3 minutes" in Speech.last); await key(KEY_END); expect("unlimited", "No time limit" in Speech.last)
	await key(KEY_ENTER)
	var g = m.game
	expect("deer set up", g is Deer and g.place == 1 and g.endless() and g.birds.size() > 8 and "fresh tracks" in Speech.last and Sfx._amb_now == ["amb_pines"])
	await hear("scanner finds the first trail", KEY_G, "tracks")
	await key(KEY_N); expect("sets off along it", g._walk_to != null and "Following the tracks" in Speech.last)
	var p: Vector3 = g.pos
	await get_tree().create_timer(1.5).timeout; expect("walks by itself", g.pos.distance_to(p) > 1.0)
	await hear("N stops", KEY_N, "Stopped")
	await hear("water", KEY_U, "orest pool, "); await hear("faces the water", KEY_U, "Facing the forest pool")
	await hear("feeder", KEY_O, "eeder, "); await hear("cover", KEY_F, "oung pines, "); await hear("seat", KEY_H, "igh seat, ")
	await hear("next call", KEY_J, ", for "); await key(KEY_K); expect("call blown", g._call_wait > 0.0)
	await hear("where am I", KEY_C, "wind is blowing"); await key(KEY_V); expect("V answers", "eer" in Speech.last or "sight" in Speech.last or "metres" in Speech.last)
	await hear("no deer down", KEY_Q, "no deer lying"); await hear("nothing to tag", KEY_E, "Nothing here")
	g.pos = g._down(g._nearest(g.seats)); await key(KEY_E); expect("in the seat", g.stance == Rabbits.SIT and Speech.log_lines.slice(-4).any(func(l): return "climb into" in l))
	await hear("no scanning up there", KEY_G, "cannot scan"); await get_tree().create_timer(2.1).timeout
	p = g.pos; await key(KEY_W, 0.4); expect("cannot walk in the seat", g.pos.distance_to(p) < 0.1)
	await key(KEY_E); expect("climbs down", g.stance == Rabbits.STAND); await get_tree().create_timer(1.8).timeout
	await key(KEY_X); expect("kneel", g.stance == Rabbits.KNEEL); await key(KEY_Z); expect("lie", g.stance == Rabbits.LIE)
	# Put one in front of you, and shoot it with the space bar.
	var b = g.birds[0]
	for o in g.birds.duplicate(): if o != b: g._quiet(o); g.birds.erase(o)
	g.herds = {b.herd: g.herds[b.herd]}; g.herds[b.herd]["pause"] = 60.0
	b.ground = g._down(g.pos + Vector3(0, 0, -40)); b.to = b.ground; b.pace = 0.0; b.state = "feed"; g.set_stance(Rabbits.KNEEL); g._puff = 0.0
	for i in 40: 
		b.ground = g._down(g.pos + Vector3(i * 1.5 - 30, 0, -40)); b.to = b.ground; b.pos = b.ground + Vector3(0, b.chest, 0)
		if g._clear(g.muzzle(), b.pos): break
	await get_tree().create_timer(0.5).timeout; expect("told it is in sight", b.seen and Speech.log_lines.slice(-6).any(func(l): return "in sight" in l))
	var spot: Vector3 = b.ground
	await hear("V describes it", KEY_V, "metres")
	for i in 5:
		if b.shot: break
		if b.wound != "": b.ground = spot; b.to = spot; b.pace = 0.0; b.pos = spot + Vector3(0, b.chest, 0); g.herds[b.herd]["pause"] = 60.0
		b.fear = 0.0
		var d2 = b.pos - g.muzzle(); g.yaw = rad_to_deg(atan2(d2.x, -d2.z)); g.pitch = rad_to_deg(atan2(d2.y, Vector2(d2.x, d2.z).length()))
		await key(KEY_ENTER); await key(KEY_SPACE); await get_tree().create_timer(1.6).timeout
		if g.loaded() == 0: await key(KEY_R); await get_tree().create_timer(3.8).timeout
	if g.hits != 1: print("   shots ", g.shots, " log ", g.kill_log, " state ", b.state, " wound ", b.wound, " at ", b.pos.distance_to(g.muzzle()), " clear ", g._clear(g.muzzle(), b.pos), " said ", Speech.log_lines.slice(-14))
	expect("deer shot", g.hits == 1); await get_tree().create_timer(16.0).timeout
	expect("it falls", g.downs.size() == 1); g.pos = g._down(g.downs[0]["pos"] + Vector3(7, 0, 0)); await get_tree().create_timer(0.5).timeout
	expect("size told when found", g.downs[0]["known"] and Speech.log_lines.slice(-4).any(func(l): return "weighs" in l and "Your first" in l)); await hear("Q finds it", KEY_Q, "press E to tag it")
	g.pos = g.downs[0]["pos"]; await hear("tagged", KEY_E, "You tag the"); expect("counted", g.picked == 1)
	await hear("score", KEY_T, "1 deer")
	await key(KEY_ESCAPE); expect("pause", get_tree().paused); await key(KEY_DOWN); await key(KEY_ENTER); expect("packed up", g.phase == "final" and "1 deer" in Speech.last)
	await key(KEY_ENTER); await get_tree().create_timer(0.3).timeout
	expect("results", m.screen == "results" and m.items[0] == "Deer shot: 1" and m.items.any(func(x): return x.begins_with("Deer you tagged: 1")) and Config.best_deer == 1)
	print("   ", m.items)
	await key(KEY_ENTER); await key(KEY_HOME); for i in 9: await key(KEY_DOWN)
	expect("records item", Speech.last.begins_with("Deer records")); await key(KEY_ENTER)
	expect("records", m.screen == "records" and m.items.size() >= 13 and "Heaviest of all" in Speech.last and Config.deer_records.size() == 1); print("   ", m.items)
	await key(KEY_ESCAPE); expect("back from records", m.screen == "main" and "Deer records" in Speech.last)
	print("DEERKEYS bad=", bad)
	get_tree().quit(bad)
