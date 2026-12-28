extends "res://tests/deerkeys.gd"
## The store and the safari through the real menus, with key events only.
func tap(b: JoyButton) -> void:
	for down in [true, false]:
		var e := InputEventJoypadButton.new(); e.button_index = b; e.pressed = down
		Input.parse_input_event(e); await get_tree().create_timer(0.05).timeout
func _ready() -> void:
	Config.safari_records = {}; Config.best_safari = 0; Config.atv = false; Config.cans = 0; Config.petrol = 3.0
	Config.deer_rifle = 13; Config.deer_load = "458-500s"; Config.difficulty = 1
	m = load("res://Main.tscn").instantiate(); add_child(m)
	await get_tree().create_timer(0.9).timeout
	for i in 5: await key(KEY_DOWN)
	expect("safari item", Speech.last.begins_with("African big game safari")); await key(KEY_ENTER)
	expect("how long", m.screen == "times" and m.items.size() == 5 and ".458" in Speech.last); await key(KEY_HOME); await key(KEY_END); await key(KEY_ENTER)
	expect("starts without an ATV", m.game is Safari and Speech.log_lines.slice(-4).any(func(l): return "no ATV" in l) and Sfx._amb_now == ["amb_af_savanna"])
	await hear("M says get one", KEY_M, "do not have an ATV"); await hear("P too", KEY_P, "do not have an ATV")
	await key(KEY_ESCAPE); await key(KEY_END); await key(KEY_ENTER); expect("main menu again", m.screen == "main" and m.game == null)
	for i in 6: await key(KEY_DOWN)
	expect("store item", Speech.last.begins_with("Store")); await key(KEY_ENTER); expect("store", m.screen == "store" and "ATV" in Speech.last and "Free" in Speech.last)
	await key(KEY_ENTER); expect("ATV bought", Config.atv and Config.petrol == 20.0 and "yours" in Speech.last); await hear("not twice", KEY_ENTER, "already own")
	await key(KEY_DOWN); for i in 6: await key(KEY_ENTER)
	expect("six cans", Config.cans == 6 and "6 petrol cans" in Speech.last); await hear("no more", KEY_ENTER, "cannot carry more")
	await key(KEY_ESCAPE); expect("leaves the store", m.screen == "main" and "Store" in Speech.last)
	await key(KEY_UP); await key(KEY_ENTER); await key(KEY_ENTER); var g = m.game
	expect("second safari", g is Safari and Speech.log_lines.slice(-4).any(func(l): return "Your ATV is behind you" in l)); await get_tree().create_timer(0.3).timeout
	await hear("on the ATV", KEY_M, "You start the ATV"); expect("riding", g.stance == Rabbits.RIDE and g._engine.size() == 2)
	await hear("cannot shoot", KEY_SPACE, "cannot shoot from the ATV"); await hear("cannot kneel", KEY_X, "Press M to get off")
	var p: Vector3 = g.pos; await key(KEY_W, 2.0); expect("W drives", g.pos.distance_to(p) > 5.0 and Config.petrol < 20.0)
	var turned: float = g.yaw; await key(KEY_D, 0.7); expect("D steers", g.yaw > turned + 4.0); await key(KEY_S, 1.8); await get_tree().create_timer(0.4).timeout
	await hear("next camp", KEY_Y, "camp, "); var one: String = g._asked["what"]; await hear("and the next", KEY_Y, "camp, "); expect("another camp", g._asked["what"] != one)
	await hear("N drives there", KEY_N, "Driving to the"); await get_tree().create_timer(3.0).timeout; expect("up to speed", g._speed > 8.0)
	await hear("not at speed", KEY_M, "Slow down first"); await key(KEY_N); await get_tree().create_timer(2.5).timeout; expect("stopped", absf(g._speed) < 0.1)
	Config.petrol = 5.0; await hear("pours a can", KEY_P, "pour in a can"); await get_tree().create_timer(5.6).timeout; expect("fuller", Config.cans == 5 and Config.petrol > 14.5 and g._engine.size() == 2)
	await hear("petrol in the score", KEY_T, "petrol"); await hear("where am I", KEY_C, "camp is")
	expect("no rifle while riding", not "Rifle" in Speech.last)
	await hear("off", KEY_M, "You get off"); expect("engine off", g._engine.is_empty() and g.stance == Rabbits.STAND)
	g.pitch = 7.0; await hear("rifle up", KEY_C, "Rifle 7 degrees up"); g.pitch = -4.0; await hear("rifle down", KEY_C, "Rifle 4 degrees down"); g.pitch = 0.0; await hear("rifle level", KEY_C, "Rifle level")
	await tap(JOY_BUTTON_LEFT_SHOULDER); expect("controller gets on", g.stance == Rabbits.RIDE); await tap(JOY_BUTTON_DPAD_UP); expect("controller camps", "camp, " in Speech.last); await tap(JOY_BUTTON_LEFT_SHOULDER); expect("controller gets off", g.stance == Rabbits.STAND)
	await hear("water", KEY_U, "metres"); await hear("salt lick", KEY_O, "alt lick, "); await hear("lookout", KEY_H, "ookout, "); await hear("cover", KEY_F, "metres"); await hear("next call", KEY_J, "."); await key(KEY_K); expect("call blown", g._call_wait > 0.0)
	g.pos = g._down(g._nearest(g.seats)); await key(KEY_E); expect("up the lookout", Speech.log_lines.slice(-4).any(func(l): return "climb into the lookout" in l)); await get_tree().create_timer(2.1).timeout; await key(KEY_E); await get_tree().create_timer(1.8).timeout
	# Shoot an elephant.
	for o in g.birds.duplicate(): g._quiet(o); g.birds.erase(o)
	g.herds.clear(); g.asleep.clear(); g._newcomers.clear(); g._mercy = {1: 9999.0, 2: 9999.0}
	g._new_herd("elephant", g.pos + Vector3(0, 0, -45), false); var b = g.birds[0]
	for o in g.birds.duplicate(): if o != b: g.birds.erase(o)
	g.herds[b.herd]["pause"] = 60.0; await key(KEY_X); await get_tree().create_timer(0.5).timeout
	await hear("V sizes it up", KEY_V, "tusks"); expect("which way it stands", "facing" in Speech.last.to_lower() or "looking straight" in Speech.last); print("   ", Speech.last)
	for i in 5:
		if b.shot: break
		b.fear = 0.0; var d2 = b.pos - g.muzzle(); g.yaw = rad_to_deg(atan2(d2.x, -d2.z)); g.pitch = rad_to_deg(atan2(d2.y, Vector2(d2.x, d2.z).length()))
		await key(KEY_ENTER); await key(KEY_SPACE); await get_tree().create_timer(1.6).timeout
		if g.loaded() == 0: await key(KEY_R); await get_tree().create_timer(4.0).timeout
	expect("elephant shot", g.hits == 1); await get_tree().create_timer(12.0).timeout
	expect("it falls", g.downs.size() == 1); g.set_stance(Rabbits.STAND); g.pos = g._down(g.downs[0]["pos"] + Vector3(3, 0, 0)); await get_tree().create_timer(0.5).timeout
	expect("size told", Speech.log_lines.slice(-6).any(func(l): return "tusks" in l and "kilos" in l and "Your first elephant" in l)); await hear("kill history", KEY_COMMA, "You shot a"); expect("history has the size", "kilos" in Speech.last and "1 of 1" in Speech.last and not "Not found" in Speech.last); await hear("tagged", KEY_E, "You tag the")
	await key(KEY_ESCAPE); await key(KEY_DOWN); await key(KEY_ENTER); expect("packed up", g.phase == "final" and "1 animal with" in Speech.last)
	await key(KEY_ENTER); await get_tree().create_timer(0.3).timeout; expect("results", m.screen == "results" and m.items[0] == "Animals shot: 1" and Config.best_safari == 1); print("   ", Speech.last, m.items)
	await key(KEY_ENTER); for i in 8: await key(KEY_DOWN)
	expect("records item", Speech.last.begins_with("Safari records")); await key(KEY_ENTER); expect("records", m.screen == "big" and "Heaviest of all: elephant" in Speech.last); print("   ", m.items)
	await key(KEY_ESCAPE); expect("back", m.screen == "main" and "Safari records" in Speech.last)
	print("SAFARIKEYS bad=", bad); get_tree().quit(bad)
