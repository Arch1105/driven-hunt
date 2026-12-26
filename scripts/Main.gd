extends Control
## Menus, keys, controller and the large-print screen. Everything shown is also spoken.

const HELP := [
	"You are one of ten guns on a driven shoot. There are six drives of five minutes. After each drive you move up two pegs.",
	"Walk with W, A, S and D. Hold Shift to run between drives. Your dog barks at your next peg. F says where your peg is, and N takes you straight there.",
	"Left and right arrows swing the gun and turn you. Up and down arrows raise and lower it. What you hear in the middle is straight in front of you. Sounds behind you are duller.",
	"Listen for wings and calls, then swing until the bird is in the middle. The aim clicks get faster as you get close. High clicks mean raise the gun, low clicks mean lower it. A quick double click means shoot.",
	"Space shoots. You have two cartridges. R reloads. B changes which barrel fires first on the over and under. On the side by side, Space is the right barrel and Enter is the left.",
	"Q sends your dog to fetch a bird. E picks one up yourself if you walk to it.",
	"To play online, both players need to be on the same home network. One chooses Create a game and reads out the code. The other chooses Join a game and types it. You share a peg and the same birds, and whoever hits a bird first gets it.",
	"V tells you about the nearest bird. T gives the time and your score. C says where you are. L repeats the last thing said. Escape pauses.",
	"Choose Check for updates in the main menu to get the newest version. The game downloads it, closes, and opens again by itself.",
	"On a controller, the left stick walks and the right stick aims. Right trigger shoots, left trigger is the second trigger, X reloads, Y sends the dog, B describes the nearest bird, and A is Enter.",
]

var screen := ""
var items: Array = []
var index := 0
var game: Match
var last_summary := {}
var _trigger := [false, false]
var _stick_ready := true
var _title: Label
var _body: Label
var _typed := ""
var _type_prompt := ""
var _type_code := false
var _remind := 0.0
var _update_ready := false
var _asked := false           # the player chose to check, rather than the quiet check at the start

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().auto_accept_quit = false
	RenderingServer.set_default_clear_color(Color(0.05, 0.09, 0.06))
	var box := VBoxContainer.new()
	box.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT, Control.PRESET_MODE_MINSIZE, 60)
	box.add_theme_constant_override("separation", 30)
	add_child(box)
	_title = Label.new()
	_title.add_theme_font_size_override("font_size", 54)
	_body = Label.new()
	_body.add_theme_font_size_override("font_size", 34)
	_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	box.add_child(_title)
	box.add_child(_body)
	Speech.spoken.connect(func(t): if game: _body.text = t)
	Sfx.ambience(["amb_field", "amb_wind"])
	Net.joined.connect(_on_joined)
	Net.failed.connect(_on_failed)
	Net.left.connect(_on_left)
	Net.day_started.connect(func(peg, difficulty): _start(peg, difficulty))
	Updater.checked.connect(_on_checked)
	Updater.check_failed.connect(_on_check_failed)
	Updater.progress.connect(func(p): if screen == "updating": Speech.now("%d percent." % p))
	Updater.update_failed.connect(func(why): _main_menu(why + " ", 4))
	Updater.installing.connect(_on_installing)
	var updated := Config.last_version != "" and Updater.newer(Updater.version, Config.last_version)
	if Config.last_version != Updater.version:
		Config.last_version = Updater.version
		Config.save()
	if not OS.has_feature("editor"):
		Updater.check()
	await get_tree().create_timer(0.6).timeout
	_main_menu(("Updated to version %s. " % Updater.version if updated else "") + "Welcome to Driven Hunt. Use the up and down arrows, and Enter to choose. ")

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		get_tree().quit()

# ------------------------------------------------------------------ menus

func _show(name_: String, title: String, list: Array, intro := "", at := 0) -> void:
	screen = name_
	items = list
	index = clampi(at, 0, maxi(0, list.size() - 1))
	_title.text = title
	_draw_menu()
	Speech.now(intro + _item_text())

func _item_text() -> String:
	return "%s. %d of %d." % [items[index], index + 1, items.size()]

func _draw_menu() -> void:
	var t := ""
	for i in items.size():
		t += ("> " if i == index else "   ") + str(items[i]) + "\n"
	_body.text = t

func _main_menu(intro := "", at := 0) -> void:
	_show("main", "Driven Hunt", ["Pheasant shoot", "Play online with a friend", "Settings", "How to play", "Update to version %s" % Updater.latest if _update_ready else "Check for updates", "Exit"], intro if intro != "" else "Main menu. ", at)

func _settings(at := 0, intro := "") -> void:
	_show("settings", "Settings", _settings_list(), intro, at)

func _settings_list() -> Array:
	return ["Difficulty: " + Config.DIFFICULTIES[Config.difficulty], "Gun: " + Config.GUNS[Config.gun],
		"Aim clicks: " + ("on" if Config.aim_guide else "off"), "Background volume: %d" % Config.ambience,
		"Game volume: %d" % Config.effects, "Headphone test", "Your online name: " + (Config.player_name if Config.player_name != "" else "not set"), "Back"]

func _change(by: int) -> void:
	match index:
		0: Config.difficulty = posmod(Config.difficulty + by, 3)
		1: Config.gun = posmod(Config.gun + by, 2)
		2: Config.aim_guide = not Config.aim_guide
		3: Config.ambience = clampi(Config.ambience + by, 0, 10)
		4: Config.effects = clampi(Config.effects + by, 1, 10)
		_: return
	Config.save()
	Sfx.apply_volumes()
	items = _settings_list()
	_draw_menu()
	if index == 1:
		Sfx.flat(Match.GUNS[Config.gun]["sound"], -8.0)
	elif index == 4:
		Sfx.flat("bark", -4.0)
	else:
		Sfx.flat("menu_move")
	Speech.now(items[index])

func _headphone_test() -> void:
	for t in [["Left.", -1.0], ["Middle.", 0.0], ["Right.", 1.0]]:
		if screen != "settings":
			return
		Speech.now(t[0])
		await get_tree().create_timer(0.7).timeout
		Sfx.flat("call_pheasant", 0.0, t[1])
		await get_tree().create_timer(1.8).timeout

func _choose() -> void:
	Sfx.flat("menu_select", -4.0)
	match screen:
		"main":
			match index:
				0: _pegs()
				1:
					if Config.player_name == "":
						_type("first_name", "Type your name, then press Enter. Your friend will hear it.")
					else:
						_online()
				2: _settings(0, "Settings. Left and right arrows change a setting. ")
				3: _show("help", "How to play", HELP, "How to play. Up and down arrows move through it, Escape goes back. ")
				4: _check_updates()
				5:
					Speech.now("Goodbye.")
					await get_tree().create_timer(0.8).timeout
					get_tree().quit()
		"pegs":
			if Net.connected:
				Net.send("day", [index + 1, Config.difficulty])
			_start(index + 1)
		"online":
			match index:
				0: _create()
				1: _type("code", "Type your friend's code, then press Enter.", true)
				2: _main_menu("", 1)
		"wait":
			if index == 0:
				Speech.now(_wait_text())
			else:
				_back()
		"settings":
			if index == 7:
				_main_menu("", 2)
			elif index == 6:
				_type("name", "Type your name, then press Enter.")
			elif index == 5:
				_headphone_test()
			else:
				_change(1)
		"help": _move(1)
		"checking": _back()
		"offer":
			if index == 0:
				_show("updating", "Downloading the update", ["Cancel"], "Downloading. ")
				Updater.start()
			else:
				_main_menu("", 4)
		"updating": _back()
		"pause":
			match items[index]:
				"Carry on": _resume()
				"Start the day again": _start_over()
				_: _leave()
		"results": _main_menu()

func _back() -> void:
	match screen:
		"pegs":
			Net.close()
			_main_menu()
		"results": _main_menu()
		"settings": _main_menu("", 2)
		"help": _main_menu("", 3)
		"online": _main_menu("", 1)
		"checking", "offer":
			_asked = false
			_main_menu("", 4)
		"updating":
			Updater.cancel()
			_main_menu("Update cancelled. ", 4)
		"wait":
			Net.close()
			_online()
		"pause": _resume()

func _move(by: int) -> void:
	if items.is_empty():
		return
	index = posmod(index + by, items.size())
	Sfx.flat("menu_move")
	_draw_menu()
	Speech.now(_item_text())

func _pegs(intro := "") -> void:
	var list := []
	for i in range(1, Match.PEGS + 1):
		list.append("Peg %d" % i)
	_show("pegs", "Choose your peg", list, intro + "Choose your peg. Peg 1 is the left end of the line and peg 10 is the right end. ", 4)

# ----------------------------------------------------------------- updates

func _check_updates() -> void:
	if _update_ready:
		_offer_update()
		return
	_asked = true
	screen = "checking"
	items = ["Cancel"]
	index = 0
	_body.text = "Checking for updates"
	Speech.now("Checking for updates.")
	Updater.check()

func _on_checked(available: bool, latest: String) -> void:
	_update_ready = available
	var asked := _asked
	_asked = false
	if asked and screen == "checking":
		if available:
			_offer_update()
		else:
			_main_menu("You have the newest version, %s. " % Updater.version, 4)
	elif available and screen == "main":
		items[4] = "Update to version %s" % latest
		_draw_menu()
		Speech.queue("Version %s is ready. Choose Update near the bottom of this menu to get it." % latest)

func _on_check_failed() -> void:
	if _asked and screen == "checking":
		_main_menu("Could not check for updates. Make sure you are connected to the internet. ", 4)
	_asked = false

func _offer_update() -> void:
	_show("offer", "Update", ["Update now", "Not now"], "Version %s is ready. You have %s. The game will download it, close, and open again by itself. " % [Updater.latest, Updater.version])

func _on_installing() -> void:
	screen = "closing"
	Speech.now("Installing. The game will close now and open again by itself.")
	await get_tree().create_timer(3.5).timeout
	get_tree().quit()

# ------------------------------------------------------------------ online

func _online(intro := "") -> void:
	_show("online", "Play online", ["Create a game", "Join a game", "Back"], intro if intro != "" else "Play online. You both need to be on the same home network. ")

func _create() -> void:
	var code := Net.my_code()
	if code == "":
		_online("You are not connected to a network. Connect to your wifi and try again. ")
	elif not Net.create():
		_online("The game could not be created. Check that Driven Hunt is not already open in another window. ")
	else:
		_remind = 0.0
		_show("wait", "Waiting for your friend", ["Hear the code again: " + _spaced(code), "Cancel"], _wait_text() + " ")

func _wait_text() -> String:
	if Net.connected:
		return "Waiting for %s to choose the peg." % Net.friend
	if Net.host:
		return "Your code is %s. Tell your friend to choose Join a game and type %s. If Windows asks, choose Allow." % [_spaced(Net.my_code()), _spaced(Net.my_code())]
	return "Connecting to your friend. If Windows asks, choose Allow."

## Read digit by digit, so 64 is heard as 6 4.
func _spaced(code: String) -> String:
	return " ".join(code.split(""))

func _on_joined(friend: String) -> void:
	Sfx.flat("menu_select")
	if Net.host:
		_pegs("%s has joined. " % friend)
	else:
		_show("wait", "Connected", ["Waiting for %s" % friend, "Cancel"], "Connected to %s. " % friend)

func _on_failed(reason: String) -> void:
	if reason == "version":
		_online("You and your friend have different versions of the game. You both need the same one. ")
	else:
		_online("Could not connect. Check the code, that your friend is waiting in Create a game, and that you are both on the same network. ")

func _on_left() -> void:
	if screen in ["wait", "pegs"]:
		_online("%s has left. " % Net.friend)

## A simple typing box, spoken as you go.
func _type(name_: String, prompt: String, code := false) -> void:
	screen = name_
	_type_code = code
	_type_prompt = prompt
	_typed = "" if code else Config.player_name
	items = []
	_title.text = prompt
	_body.text = _typed
	Speech.now(prompt + ((" At the moment it is " + _typed + ".") if _typed != "" else ""))

func _typing() -> bool:
	return screen in ["code", "name", "first_name"]

func _type_key(event: InputEventKey) -> void:
	match event.keycode:
		KEY_ENTER, KEY_KP_ENTER:
			_typed_done()
			return
		KEY_ESCAPE:
			if screen == "name":
				_settings(6)
			elif screen == "code":
				_online()
			else:
				_main_menu("", 1)
			return
		KEY_BACKSPACE:
			_typed = _typed.left(-1)
		_:
			var c := char(event.unicode) if event.unicode >= 32 else ""
			if c == "" or _typed.length() >= 20 or (_type_code and not c in "0123456789."):
				return
			_typed += c
	_body.text = _typed
	Speech.now("Empty." if _typed == "" else (_spaced(_typed.replace(".", " dot ")) if _type_code else _typed))

func _typed_done() -> void:
	var text := _typed.strip_edges()
	if text == "":
		Speech.now("Nothing typed yet. " + _type_prompt)
	elif screen == "code":
		if Net.join(text):
			_remind = 0.0
			_show("wait", "Connecting", ["Connecting to %s" % text, "Cancel"], _wait_text() + " ")
		else:
			_typed = ""
			_body.text = ""
			Speech.now("That code does not work. It should be a number from 1 to 254. Try again.")
	else:
		var first := screen == "first_name"
		Config.player_name = text
		Config.save()
		if first:
			_online("Hello %s. You both need to be on the same home network. " % text)
		else:
			_settings(6)

# ------------------------------------------------------------------ playing

func _start(peg: int, difficulty := -1) -> void:
	if game:
		return
	screen = "game"
	items = []
	game = Match.new()
	game.online = Net.connected
	if difficulty >= 0:
		game.level = Match.LEVELS[difficulty]      # the same for both players
	game.process_mode = Node.PROCESS_MODE_PAUSABLE
	game.day_over.connect(_day_over)
	game.rumble.connect(func(s, t):
		for j in Input.get_connected_joypads():
			Input.start_joy_vibration(j, s, s, t))
	add_child(game)
	last_summary = {"peg": peg}
	game.begin(peg)

func _pause() -> void:
	if game.online:
		# The shoot carries on for your friend, so it cannot stop.
		game.aim_in = Vector2.ZERO
		game.move_in = Vector2.ZERO
		_show("pause", "Menu", ["Carry on", "Leave the game"], "Menu. The shoot is still going on. ")
		return
	get_tree().paused = true
	for v in Sfx.voices:
		v.player.stream_paused = true
	_show("pause", "Paused", ["Carry on", "Start the day again", "Main menu"], "Paused. ")

func _unpause() -> void:
	get_tree().paused = false
	for v in Sfx.voices:
		v.player.stream_paused = false

func _resume() -> void:
	_unpause()
	screen = "game"
	items = []
	Speech.now("Carrying on.")

func _drop_game() -> void:
	_unpause()
	if game:
		game.free()
		game = null
	Sfx.stop_world()

func _start_over() -> void:
	_drop_game()
	_start(last_summary["peg"])

func _leave() -> void:
	_drop_game()
	Net.close()
	_main_menu()

func _day_over(s: Dictionary) -> void:
	_finish.call_deferred(s)

func _finish(s: Dictionary) -> void:
	_drop_game()
	Net.close()
	var pct := roundi(100.0 * s["hits"] / s["shots"]) if s["shots"] > 0 else 0
	var list := ["Birds shot: %d" % s["hits"], "Shots fired: %d, %d percent hit" % [s["shots"], pct], "Birds picked up: %d" % s["picked"]]
	for k in s["kinds"]:
		list.append("%s: %d" % [k.capitalize(), s["kinds"][k]])
	if s["online"]:
		list.push_front("%s shot: %d, with %d shots" % [s["friend"], s["friend_hits"], s["friend_shots"]])
	for i in s["history"].size():
		list.append("Drive %d: %d birds, %d shots" % [i + 1, s["history"][i]["hits"], s["history"][i]["shots"]])
	if s["low"] > 0:
		list.append("Dangerous low shots: %d" % s["low"])
	var intro := "The day is over. "
	if s["online"]:
		if s["hits"] == s["friend_hits"]:
			intro += "It is a draw, %d birds each. " % s["hits"]
		elif s["hits"] > s["friend_hits"]:
			intro += "You win, %d birds to %d. " % [s["hits"], s["friend_hits"]]
		else:
			intro += "%s wins, %d birds to %d. " % [s["friend"], s["friend_hits"], s["hits"]]
	if s["hits"] > Config.best:
		Config.best = s["hits"]
		Config.save()
		intro += "That is your best bag yet. "
	list.append("Best bag: %d" % Config.best)
	_show("results", "Your day", list, intro + "Arrow down to read your results, and Enter for the main menu. ")

func _process(delta: float) -> void:
	if screen == "wait":
		_remind += delta
		if _remind > 25.0:
			_remind = 0.0
			Speech.now(_wait_text())
	var stick := Vector2.ZERO
	var look := Vector2.ZERO
	var pull := [false, false]
	for j in Input.get_connected_joypads():
		stick = Vector2(Input.get_joy_axis(j, JOY_AXIS_LEFT_X), -Input.get_joy_axis(j, JOY_AXIS_LEFT_Y))
		look = Vector2(Input.get_joy_axis(j, JOY_AXIS_RIGHT_X), -Input.get_joy_axis(j, JOY_AXIS_RIGHT_Y))
		pull = [Input.get_joy_axis(j, JOY_AXIS_TRIGGER_RIGHT) > 0.5, Input.get_joy_axis(j, JOY_AXIS_TRIGGER_LEFT) > 0.5]
		break
	if screen != "game" or game == null:
		if absf(stick.y) < 0.4:
			_stick_ready = true
		elif _stick_ready and absf(stick.y) > 0.6:
			_stick_ready = false
			_move(-1 if stick.y > 0 else 1)
		_trigger = pull
		return
	for i in 2:
		if pull[i] and not _trigger[i]:
			game.fire(i)
	_trigger = pull
	var aim := Vector2(_axis(KEY_LEFT, KEY_RIGHT), _axis(KEY_DOWN, KEY_UP))
	var walk := Vector2(_axis(KEY_A, KEY_D), _axis(KEY_S, KEY_W))
	if look.length() > 0.18:
		aim = look * look.length()
	if stick.length() > 0.2:
		walk = stick
	game.aim_in = aim.limit_length(1.0) if look.length() > 0.18 else aim
	game.move_in = walk
	game.running = Input.is_physical_key_pressed(KEY_SHIFT) or stick.length() > 0.95

func _axis(neg: Key, plus: Key) -> float:
	return float(Input.is_physical_key_pressed(plus)) - float(Input.is_physical_key_pressed(neg))

const PAD := {JOY_BUTTON_A: KEY_ENTER, JOY_BUTTON_B: KEY_V, JOY_BUTTON_X: KEY_R, JOY_BUTTON_Y: KEY_Q, JOY_BUTTON_START: KEY_ESCAPE,
	JOY_BUTTON_DPAD_UP: KEY_UP, JOY_BUTTON_DPAD_DOWN: KEY_DOWN, JOY_BUTTON_DPAD_LEFT: KEY_LEFT, JOY_BUTTON_DPAD_RIGHT: KEY_RIGHT,
	JOY_BUTTON_LEFT_SHOULDER: KEY_F, JOY_BUTTON_RIGHT_SHOULDER: KEY_B, JOY_BUTTON_BACK: KEY_T, JOY_BUTTON_LEFT_STICK: KEY_E, JOY_BUTTON_RIGHT_STICK: KEY_N}

func _input(event: InputEvent) -> void:
	var key := KEY_NONE
	if _typing():
		if event is InputEventKey and event.pressed:
			_type_key(event)
		elif event is InputEventJoypadButton and event.pressed and event.button_index == JOY_BUTTON_B:
			_main_menu("", 1)
		return
	if event is InputEventKey and event.pressed and not event.echo:
		key = event.physical_keycode if event.physical_keycode != KEY_NONE else event.keycode
	elif event is InputEventJoypadButton and event.pressed:
		key = PAD.get(event.button_index, KEY_NONE)
		if screen != "game" and event.button_index == JOY_BUTTON_B:
			key = KEY_ESCAPE
	if key == KEY_NONE or screen == "":
		return
	if screen == "game":
		_game_key(key)
		return
	match key:
		KEY_UP: _move(-1)
		KEY_DOWN: _move(1)
		KEY_HOME: _move(-index)
		KEY_END: _move(items.size() - 1 - index)
		KEY_LEFT: if screen == "settings": _change(-1)
		KEY_RIGHT: if screen == "settings": _change(1)
		KEY_ENTER, KEY_KP_ENTER, KEY_SPACE: _choose()
		KEY_ESCAPE: _back()
		KEY_L: Speech.repeat_last()

func _game_key(key: Key) -> void:
	match key:
		KEY_SPACE: game.fire(0)
		KEY_ENTER, KEY_KP_ENTER: game.start_or_continue()
		KEY_R: game.start_reload()
		KEY_B: game.select_barrel()
		KEY_Q: game.send_dog()
		KEY_E: game.pick_up()
		KEY_V: game.call_bird()
		KEY_T: game.status()
		KEY_C: game.where_am_i()
		KEY_F: game.where_is_peg()
		KEY_N: game.go_to_peg()
		KEY_L: Speech.repeat_last()
		KEY_ESCAPE: _pause()
