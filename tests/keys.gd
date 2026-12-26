extends Node
## Drives the real menus and game with key events only.
var m
var bad := 0
func key(k: Key, hold := 0.0) -> void:
	for down in [true, false]:
		var e := InputEventKey.new()
		e.physical_keycode = k; e.keycode = k; e.pressed = down
		Input.parse_input_event(e)
		await get_tree().create_timer(maxf(hold, 0.05) if down else 0.05).timeout
func letter(c: String) -> void:
	var e := InputEventKey.new()
	e.unicode = c.unicode_at(0); e.keycode = OS.find_keycode_from_string(c.to_upper()); e.pressed = true
	Input.parse_input_event(e)
	await get_tree().create_timer(0.05).timeout
func expect(what: String, ok: bool) -> void:
	print("ok   " if ok else "FAIL ", what, "   | NVDA: ", Speech.last.left(110))
	bad += int(not ok)
func _ready() -> void:
	var real_name := Config.player_name
	Config.player_name = ""
	var saved := [Config.difficulty, Config.gun, Config.aim_guide]
	Net.port = 58290
	m = load("res://Main.tscn").instantiate()
	add_child(m)
	await get_tree().create_timer(0.9).timeout
	expect("main menu spoken", "Pheasant shoot. 1 of 6" in Speech.last)
	await key(KEY_DOWN); await key(KEY_DOWN); expect("down to settings", Speech.last.begins_with("Settings"))
	await key(KEY_ENTER); expect("settings open", "Difficulty" in Speech.last)
	await key(KEY_RIGHT); expect("difficulty changes", Config.difficulty == (saved[0] + 1) % 3)
	await key(KEY_LEFT); await key(KEY_ESCAPE); expect("escape goes back", m.screen == "main")
	await key(KEY_DOWN); await key(KEY_ENTER); expect("how to play", m.screen == "help")
	await key(KEY_ESCAPE); await key(KEY_HOME); await key(KEY_ENTER); expect("peg menu", "Peg 5" in Speech.last)
	for i in 3: await key(KEY_DOWN)
	await key(KEY_ENTER); expect("starts at peg 8", m.screen == "game" and m.game.peg == 8)
	var p: Vector3 = m.game.pos
	await key(KEY_W, 1.0); expect("W walks forward", m.game.pos.z < p.z - 1.5)
	await key(KEY_D, 0.6); expect("D steps right", m.game.pos.x > p.x + 1.0)
	await key(KEY_RIGHT, 0.6); expect("right arrow turns", m.game.yaw > 15.0)
	await key(KEY_UP, 0.4); expect("up arrow raises gun", m.game.pitch > 35.0)
	await key(KEY_SPACE); expect("no shooting between drives", "No shooting" in Speech.last)
	await key(KEY_F); expect("where is my peg", "metres" in Speech.last)
	await key(KEY_N); await key(KEY_ENTER); expect("drive starts", m.game.phase == "drive")
	m.game.pitch = 40.0
	await key(KEY_SPACE); await key(KEY_SPACE, 0.35); await key(KEY_SPACE); expect("two shots only", m.game.shots == 2 and not m.game.chamber[0] and not m.game.chamber[1])
	await key(KEY_R); await get_tree().create_timer(3.2).timeout; expect("reloads both", m.game.chamber == [true, true])
	m.game.spawn("pheasant", true, 0, "left"); await key(KEY_V); expect("describes bird", "heasant" in Speech.last and "metres" in Speech.last)
	await key(KEY_ESCAPE); expect("pause", get_tree().paused)
	var c: float = m.game.time_left
	await get_tree().create_timer(0.3).timeout; expect("clock stops in pause", m.game.time_left == c)
	await key(KEY_ENTER); expect("resume", not get_tree().paused and m.screen == "game")
	m.game.downs.append({"pos": m.game.pos + Vector3(12, 0, -8), "label": "hen pheasant"})
	await key(KEY_Q); await get_tree().create_timer(4.5).timeout; expect("dog fetches", m.game.picked == 1)
	m.game.time_left = 0.05; await get_tree().create_timer(0.2).timeout; expect("results and next peg 10", "with 2 shots" in Speech.last and "peg 10" in Speech.last)
	m.game.drive = 5; m.game.phase = "final"; await key(KEY_ENTER); await get_tree().create_timer(0.2).timeout
	expect("end of day results", m.screen == "results" and m.game == null)
	await key(KEY_ENTER); expect("back to main menu", m.screen == "main")
	await key(KEY_DOWN); await key(KEY_ENTER); expect("asks for name", "Type your name" in Speech.last)
	for ch in "Jo": await letter(ch)
	expect("name read back", Speech.last == "Jo")
	await key(KEY_ENTER); expect("online menu", "Hello Jo" in Speech.last and "Create a game" in Speech.last)
	await key(KEY_ENTER); expect("code spoken", "Your code is" in Speech.last and Net.host)
	await key(KEY_ESCAPE); expect("cancel closes game", m.screen == "online" and not Net.active)
	await key(KEY_DOWN); await key(KEY_ENTER); for ch in "9x99": await letter(ch)
	expect("digits only", Speech.last == "9 9 9")
	await key(KEY_ENTER); expect("bad code refused", "does not work" in Speech.last)
	for ch in "250": await letter(ch)
	await key(KEY_ENTER); expect("tries to connect", "Connecting" in Speech.last and Net.active)
	await key(KEY_ESCAPE); expect("can cancel joining", m.screen == "online" and not Net.active)
	await key(KEY_ESCAPE); for i in 3: await key(KEY_DOWN)
	expect("update item", Speech.last.begins_with("Check for updates"))
	await key(KEY_ENTER); expect("says checking", "Checking for updates" in Speech.last)
	await key(KEY_ESCAPE); expect("can cancel checking", m.screen == "main")
	m._asked = true; m.screen = "checking"; Updater._on_checked(0, 200, [], JSON.stringify({"tag_name": "v99.0.0", "assets": [{"name": Updater.ASSET, "browser_download_url": "https://x", "digest": null}]}).to_utf8_buffer())
	expect("offers update", "Update now" in Speech.last and "99.0.0" in Speech.last)
	await key(KEY_DOWN); await key(KEY_ENTER); expect("not now", "Update to version 99.0.0" in Speech.last)
	m._asked = true; m.screen = "checking"; Updater._on_checked(0, 200, [], JSON.stringify({"tag_name": "v" + Updater.version, "assets": []}).to_utf8_buffer())
	expect("already newest", "newest version" in Speech.last)
	m._asked = true; m.screen = "checking"; Updater._on_checked(2, 0, [], PackedByteArray())
	expect("no internet", "Could not check" in Speech.last)
	expect("1.10 newer than 1.9", Updater.newer("1.10.0", "1.9.0") and not Updater.newer("1.2.0", "1.2.0") and not Updater.newer("1.1.9", "1.2"))
	Config.player_name = real_name; Config.save()
	print("KEYS bad=", bad)
	get_tree().quit(bad)
