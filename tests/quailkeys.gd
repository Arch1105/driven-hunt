extends Node
## Quail shooting through the real menus and keys.
var m: Control
var bad := 0
func key(k: Key) -> void:
	for down in [true, false]:
		var e := InputEventKey.new(); e.physical_keycode = k; e.keycode = k; e.pressed = down; Input.parse_input_event(e); await get_tree().process_frame
	await get_tree().process_frame
func expect(what: String, ok: bool) -> void:
	if not ok: bad += 1; print("BAD ", what, " | ", Speech.last)
func until(what: String, ok: Callable, secs: float) -> void:
	var t := 0.0
	while not ok.call() and t < secs: await get_tree().process_frame; t += get_process_delta_time()
	expect(what, ok.call())
func _ready() -> void:
	seed(6); Config.last_version = Updater.version; Config.difficulty = 1; Config.gun = 0; Config.load_id = "30-6"; Config.best_quail = 0
	m = load("res://Main.tscn").instantiate(); add_child(m); await get_tree().create_timer(0.9).timeout
	for i in 3: await key(KEY_DOWN)
	expect("item", Speech.last.begins_with("Quail shooting. 4 of 17")); await key(KEY_ENTER)
	expect("places", m.screen == "coverts" and m.items.size() == 5 and "Georgia" in Speech.last); await key(KEY_ESCAPE); expect("back", m.screen == "main" and "Quail" in Speech.last)
	await key(KEY_ENTER); await key(KEY_ENTER); expect("times", m.screen == "times" and "10 minutes" in Speech.last); await key(KEY_ESCAPE); expect("back to places", m.screen == "coverts"); await key(KEY_ENTER); await key(KEY_ENTER)
	expect("started", m.game is Quail and m.game.phase == "drive" and Sfx._amb_now == ["amb_q_pines"] and "Press N" in Speech.last); var g: Quail = m.game
	await key(KEY_G); expect("G", "Your dog is waiting" in Speech.last); await key(KEY_G); expect("G twice faces it", "Facing your dog" in Speech.last); await key(KEY_F); expect("F", "Facing your dog" in Speech.last)
	await key(KEY_Q); expect("Q too soon", "Nothing down" in Speech.last); await key(KEY_C); expect("C", "facing" in Speech.last and "dog" in Speech.last); print("   ", Speech.last)
	await key(KEY_T); expect("T", "0 quail" in Speech.last); await key(KEY_V); expect("V", "dog" in Speech.last); await key(KEY_E); expect("E", "No birds of yours" in Speech.last)
	await key(KEY_N); expect("N", g.following and "Following" in Speech.last); await key(KEY_N); expect("N stops", not g.following and "Stopped" in Speech.last); await key(KEY_N)
	var c: Dictionary = g.coveys[0]; c["pos"] = g.pos + Vector3(0, 0, -40); g._target = c["id"]; var was := g.pos
	Engine.time_scale = 3.0; await until("points", func(): return g.dog_state == "point", 90.0); expect("told", Speech.log_lines.slice(-3).any(func(l): return "Point!" in l) and not g.following); expect("walked", was.distance_to(g.pos) > 5.0); print("   ", Speech.log_lines.slice(-2))
	await key(KEY_Q); expect("asks if far", g.dog_state == "point" and ("Press Q again" in Speech.last or g.dog_pos.distance_to(g.pos) <= 15.0)); expect("shot before the birds are up does nothing bad", g.hits == 0)
	await key(KEY_N); expect("walks up", g._walk_up); await until("behind the dog", func(): return not g._walk_up, 40.0); expect("close", g.dog_pos.distance_to(g.pos) < 5.0 and "Press Q" in Speech.last)
	await key(KEY_G); expect("on point", "on point" in Speech.last)
	await key(KEY_Q); expect("goes in", g.dog_state == "rush"); await until("birds up", func(): return g.birds.size() > 3, 6.0); await key(KEY_V); expect("V in the air", "metres" in Speech.last); print("   ", Speech.last)
	var ways := g.birds.map(func(b): return Match.side_name(wrapf(rad_to_deg(atan2(b.dir.x, -b.dir.z)) - g.yaw, -180, 180))); print("    they go ", ways); expect("in front of you", ways.filter(func(w): return w.begins_with("ahead")).size() > ways.size() * 0.7)
	await until("in reach", func(): return g.best_target() != null, 5.0); var b = g.best_target(); if b: g._kill(b)
	await key(KEY_Q); await until("all away", func(): return not g._up, 40.0); print("   ", Speech.log_lines.slice(-2)); await key(KEY_Q); expect("fetches", g.dog_state == "fetch"); await until("to hand", func(): return g.picked == 1, 60.0)
	await until("hunts on", func(): return g.dog_state == "hunt", 20.0); await key(KEY_COMMA); expect("history", "bobwhite" in Speech.last); Engine.time_scale = 1.0
	await key(KEY_ESCAPE); expect("pause", get_tree().paused and "Pack up" in m.items); await key(KEY_DOWN); await key(KEY_ENTER); expect("packed up", g.phase == "final" and "1 quail with" in Speech.last)
	await key(KEY_ENTER); await get_tree().create_timer(0.3).timeout; expect("results", m.screen == "results" and m.items[0] == "Quail shot: 1" and Config.best_quail == 1); print("   ", Speech.last, m.items)
	for s in Quail.KINDS: expect("sound " + s, Sfx.bank.has("quail_" + s))
	for p in Quail.PLACES:
		for l in p["life"]: expect("life " + l[0], Sfx.bank.has("life_" + l[0]))
		for w in [p["ground"], p["patch"], p["brush"]]: expect("step " + w, Sfx.bank.has("step_" + w))
		expect("amb", Sfx.bank.has(p["sound"][0]))
	print("QUAILKEYS bad=", bad); get_tree().quit(bad)
