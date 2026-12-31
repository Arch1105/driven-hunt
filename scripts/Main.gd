extends Control
## Menus, keys, controller and the large-print screen. Everything shown is also spoken.

const HELP := [
	"There are six kinds of shooting: pheasants, duck and geese, quail, rabbits, deer stalking, and an African big game safari. Each uses the gun you have picked for it in Choose your gun.",
	"On a pheasant shoot you choose where to go, how many people to shoot with, and your first peg. There are eight shoots. Ashcombe Park has by far the most birds, Thistle Bank has the fewest, Raven Combe has the highest, and Barrow Down has fast, low partridges. Carrick Moor is a grouse moor, Fell End has some drives on the moor and some below it, and Reed Hall has duck as well as pheasants. A day is six drives of three minutes, and after each drive you move up three pegs. Your card tells you which peg you will be on for every drive.",
	"Your peg matters. On every drive most of the birds cross one part of the line, so a hot peg may have birds pouring over it while a quiet peg only sees a few. The other guns shoot what comes over them. You can shoot at anything you can reach. At the end you hear how many birds were shot altogether in the day.",
	"Now and then something unexpected comes over, such as a woodcock, a snipe, a few teal, a goose, or golden plover on the moors. If it is coming near you, somebody shouts what it is.",
	"The wind on a pheasant day builds up and dies down slowly, and a gale usually lasts about two drives. It is quicker in valleys and on bare hills, and a little quicker by a wood. It can also swing round. You are told when it changes. You can also hear which side it blows from, and C tells you the wind and where the birds mostly cross. Birds with the wind behind them fly faster, a side wind pushes them along the line, and a wind from behind the guns can bring some back over from behind you. Some birds curl away, speed up, slow down, climb very high or come very low.",
	"Shooting pheasants together, you go to Alder Farm with ten guns, and each of you picks your own peg.",
	"Walk with W, A, S and D. Hold Shift to run between drives. Your dog barks at your next peg. F says where your peg is, and N takes you straight there.",
	"Left and right arrows swing the gun and turn you. Up and down arrows raise and lower it. What you hear in the middle is straight in front of you. Sounds behind you are duller.",
	"Listen for wings and calls, then swing until the bird is in the middle. The aim clicks get faster as you get close. High clicks mean raise the gun, low clicks mean lower it. A quick double click means shoot.",
	"In Settings you can make the aim clicks louder, and choose how far away they start. If they start before a bird is in range, those early clicks are dull. When they turn sharp, it is close enough to shoot.",
	"Space shoots. R reloads. B changes which barrel fires first on the over and under. On the side by side, Space is the right barrel and Enter is the left.",
	"Choose your gun is the first item in the main menu. You have a shotgun for birds, a small rifle for rabbits, and a stalking rifle for deer and big game. After the shotgun you choose the cartridge. More grams means a fuller pattern and more kick. Bigger pellets carry further and are needed for geese, but there are fewer of them, so small birds can slip through.",
	"Semi-automatic, pump and lever action guns hold three or five cartridges. R loads them one at a time, and you can shoot before it is full.",
	"In duck flighting you wait in a hide beside the water as it gets dark, with other guns hidden around it. Duck may circle before they drop in, or go straight over. Any shot makes nearby birds flare up and turn away. Some evenings are very busy and some are very quiet. You cannot shoot birds that are sitting on the water.",
	"In quail shooting you walk over open country behind a pointing dog. Press N to follow it, and N again or any walking key to stop. You hear its bell and its feet as it hunts from side to side in front of you. G tells you where it is, and pressing G again, or F, turns you to face it.",
	"When the dog finds quail it stands dead still, its collar beeps, and you are told. Now walk to where you want to be, or press N to walk up just behind it. Then press Q. The dog runs into the bushes, and the quail burst up in front of you and fly away fast. Swing on to one, shoot, and then try for another. One or two sometimes sit tight and go up late, so keep a cartridge.",
	"Do not take too long to walk up. Bobwhite and Montezuma quail sit well, but scaled and Gambel's quail often run on along the ground, and then the dog has to find them again. If you wait too long, or tread on them, they go without you.",
	"When the birds have gone, press Q again and the dog fetches everything you shot. The ones that got away come down further on, in ones and twos, and you are told where. Press N and the dog will hunt them up again. You can also hear quail calling from the bushes. There are five places and six kinds of quail. Quail are small and quick, so a light, fast gun with plenty of small pellets is best.",
	"Shooting quail together, you both hunt over the same dog, and either of you can send it in. If your friend is still a long way off, you are asked to press Q a second time. The gun will not fire if your friend is in front of it.",
	"In rabbit stalking you can go anywhere. Listen for nibbling, hopping and running. Rabbits hear your footsteps, see you move, and smell you if the wind blows from you to them. Go slowly, and get low. If one thumps its foot, the others run for their holes. Wait quietly and they come back out.",
	"Z lies down and gets up again. X kneels. B goes from standing to kneeling to lying down. The lower you are, the steadier and quieter you are, but the slower you move. Enter holds your breath for five seconds, which steadies the rifle.",
	"Rabbits spend most of their time underground. One may pop out of one warren, then two from another, then nothing for a while. You cannot watch every warren from one place, so listen for them scrabbling out, and choose where to wait. You can only see so far, and less when lying down.",
	"In rabbit stalking, F checks the warrens you can see. N creeps round to the next warren, with the wind in your face. H finds the nearest place to hide. Press H again to turn and face it, walk there, then kneel or lie down, and rabbits hardly see you. C tells you the wind. V describes the nearest rabbit you can see.",
	"A loud rifle frightens every warren that hears it, and nothing will come out for a while. Long shots at a rabbit need a very steady aim. A quiet rifle and getting close will usually shoot more.",
	"Rabbits run in zigzags and sometimes leap. When one leaps, the clicks go high, so raise the rifle, or wait for it to land. Your bullet takes time to arrive, and the clicks already allow for that. Quiet rifles let you shoot again before the rest run.",
	"Deer stalking is over a big piece of country. The deer travel between water, feeders and places to graze or lie up. You can follow their tracks, wait for them, or call them in.",
	"In deer stalking, G is the scanner. It finds footprints near you, and says what made them, how many, how old they are and which way they lead. Then press N, and you walk along the trail by yourself and scan again when you get there. Keep pressing N to follow. Press N or any walking key to stop.",
	"U tells you the nearest water, O the nearest feeder, H the nearest high seat, and F the nearest place to hide. Press the same key again to turn and face it, or N to walk there. When you are at a high seat, E climbs in, and E climbs down again. From a seat you are hidden, steady, and see further, and your scent does not carry as far.",
	"K blows your deer call, and J changes which call it is. Use the one for the kind of deer you want. If they believe it they come to look for you, but some circle round to smell you first. Call too often and they stop believing it. Feeders throw out corn now and then, and the deer know that sound.",
	"Deer smell you from a long way off if the wind blows from you to them, hear you on noisy ground, and see you move. You are told when deer come into sight. Then kneel or crawl. A stamp or a snort means they are suspicious, so keep still until they settle. In the mountains, the ridges hide you from them, and them from you.",
	"A deer does not always drop where it stood. If it leaps forward and runs, you hit it well, and it will fall before long. If it hunches its back or stumbles, it is only wounded. Press N to walk to where you hit it, then G to find the blood, and keep pressing N to follow the trail.",
	"Bright, frothy blood means it is as good as dead. Dark blood means it is badly hurt. It will lie down and die if you leave it a few minutes, but it runs again if you push it. Spots of blood mean a leg wound. That deer can still get away, so creep after it and finish it off. A second shot nearly always does it. The bleeding stops in the end, and then it has escaped.",
	"Steady shots at a deer standing still, well inside your rifle's reach, nearly always kill cleanly. Long shots, running deer, and small rifles on big deer leave more of them wounded. Q takes you back to the last one you hit. Walk up to it and press E to tag it.",
	"When you tag a deer or a safari animal, you are told where every bullet hit it. V tells you which way it is standing. Side on is best, because a bullet in the middle of the chest goes through both lungs. The heart is a little lower and towards the front legs. The liver, stomach and intestines are behind the chest, and the head and neck are forward and higher. The clicks lead you to the middle of the chest. You can aim forward and higher for the head, but it is a small mark, and you may only wound it.",
	"Every deer has its own weight, and the males have their own number of antler points. V tells you how big one looks before you shoot, and counts the points if you are close enough. When you find it you are told its weight and points, and any new record. Deer records in the main menu keeps your best of each kind.",
	"There are eleven kinds of deer, in eight places. Elk and moose are enormous, and need a powerful rifle and a close shot. Your calls change with the place, so J only goes through the ones that work there.",
	"The African safari is one huge map, six kilometres across, and it is always the same, so you can learn it. The savanna is in the middle. The Sahara desert and an oasis are to the north, rocky mountains to the north east, a salt lake to the north west, acacia bush to the east, the river delta to the west, rainforest to the south west, and green pastures to the south. Further out are the Kalahari in the far north west, the Ethiopian highlands in the far north east, dry thornland in the far east, great plains in the far south east, miombo woodland in the far south, and a papyrus swamp in the far west. You are told when you come into new country.",
	"There are forty five kinds of animal, and each lives in its own country and stays there. Everything from deer stalking works there too: tracks with G, blood trails, calls with K and J, V to size an animal up, Q for the last one you hit, and E to tag it. O finds a salt lick instead of a feeder, and H finds a lookout to climb. Horns and tusks are measured in centimetres, and Safari records keeps your best.",
	"The biggest animals need the biggest rifles. Look at the end of the rifle list for the .375, .416, .458 and the .470 double rifle. Soft point bullets are for lion, buffalo and antelope. Solid bullets are for elephant, rhino and hippo, whose skin is so thick that a soft point may not get through.",
	"Elephants, rhinos, hippos, buffalo, lions, leopards and crocodiles can charge if you wound them or get too close. Growling and snorting are a warning. When you hear Charge, press V to turn and face it, then shoot. If it reaches you, you are knocked down for a few seconds and your guide drives it off, and your aim is shaky for a while. You are safe up in a lookout, and an ATV can outrun most of them.",
	"The Store in the main menu has an ATV and petrol cans, and for now they are free. In the safari, M gets on and off the ATV, or tells you where you left it. W drives, S slows down and goes backwards, and A and D or the left and right arrows steer. N drives you by itself to the last place you asked about. Y goes through the fifteen camps, nearest first, so Y and then N is the easy way to cross the map.",
	"The ATV uses petrol. T tells you how much is left. A full tank of 20 litres takes you about six kilometres. When it runs low, stop and press P to pour in a can of 10 litres. You can carry six cans. At any camp, P fills the tank for nothing. If you run dry with no cans, walk to a camp and press P there, and they give you one. The petrol you have left is kept for next time.",
	"Animals hear the ATV from far off, so stop well short, get off, and stalk the last few hundred metres. You cannot shoot while driving. Mud, sand, forest and loose stones slow it down.",
	"Every kind sounds different. Teal whistle and come fast and low. Goldeneye wings whistle. Wigeon give a long whistle. Geese can be heard from far away. V tells you what is nearest and how far it is.",
	"Q sends your dog to fetch a bird. E picks one up yourself if you walk to it.",
	"To play online, both players need to be on the same home network. One chooses Create a game and reads out the code. The other chooses Join a game and types it. Then the one who created it chooses pheasants, duck, quail, rabbits, deer or the safari. Whoever hits a bird or a rabbit first gets it. When it is over, press Enter to shoot again together without a new code.",
	"Online, you each use the gun and ammunition you picked in the main menu, and you hear each other's guns. A small gun swings faster but needs better aim and does not reach as far. For duck, quail and rabbits you choose 3, 5 or 10 minutes, or no time limit. Pheasants are a full day of six drives.",
	"Stalking deer together lasts 3, 5, 10, 20 or 30 minutes. You start a long way apart, and may end up after the same deer. You hear each other's shots and deer calls, so not every roar is a stag. You both see the same blood, and whoever finishes a wounded deer gets it. You are only told where your friend is if you can see them.",
	"On safari together you both start at the savanna camp, each with your own ATV if you have one, and hear each other's engines. When your friend is on their ATV, walk up to it and press E to get on the back. They drive, and you can shoot, although it is much steadier once they stop. The driver cannot shoot. E or M gets you off again when it is going slowly, and if the driver gets off, so do you. It lasts from 5 to 60 minutes.",
	"Online, deer stalking and the safari are won on points, not on how many you shoot. Every animal has a value, and the rare and dangerous ones have the highest. The heavier it is, and the bigger its antlers, horns or tusks, compared with the biggest of its kind, the more is added. An animal without horns gets more for its weight instead. Together, a giant can be worth more than double.",
	"You only get the points when you walk up to the animal and press E to tag it. Anything you have not tagged when time runs out scores nothing. If one of you packs up while the other still has something to tag, the shooting stops and the other gets two minutes to tag it. You are reminded when five minutes, two minutes and one minute are left. Your shot adds to the points: half as much again for the head, 40 percent for the heart, 35 for the neck, 30 for both lungs, 25 for the spine, 15 for one lung and 5 for the liver. If it took more than one hit, the shot adds only half of that. You hear how the points were made up when you tag it, and T tells you who is winning and how many you have left to tag.",
	"Tasks are in the main menu, for deer and safari when you play by yourself. Choose one from the list, easy, medium or hard, and press Enter to hear more and accept it. You can have three at a time. They carry on from one trip to the next until they are done, except those that must be done in one trip. An animal counts when you tag it, or when you pack up. While hunting, I reads your tasks and how far you have got.",
	"Hunting rabbits together, you can go anywhere. The rabbits notice both of you, so your friend's noise can spoil your shot. C says where your friend is. The rifle will not fire if your friend is in front of it.",
	"V tells you about the nearest bird. T gives the time and your score. C says where you are. L repeats the last thing said. Escape pauses.",
	"If you miss hearing how a shot went, press comma. It tells you the newest kill, hit or miss, and pressing it again goes back through the older ones. Full stop goes forward again. This works in every mode, and online it has your friend's kills as well as your own shots. For deer and safari animals it also tells you the size, once you have found them.",
	"Choose Check for updates in the main menu to get the newest version. The game downloads it, closes, and opens again by itself.",
	"On a controller, the left stick walks and the right stick aims. Right trigger shoots, left trigger is the second trigger, X reloads, Y sends the dog, B describes the nearest bird, rabbit or deer, and A is Enter. With a rifle, left trigger holds your breath and the right shoulder button changes between standing, kneeling and lying down. For deer, the direction pad scans for tracks with up, blows the call with down, and finds water with left and a feeder with right. For quail, up on the direction pad tells you where the dog is. Pushing in the right stick walks, and pushing in the left stick gets into a seat. On safari, the left shoulder button is the ATV. While you ride it, up goes through the camps and down pours petrol.",
]

## Playing with a friend. What to say, and how many minutes. 0 is no limit.
const ONLINE_TIMES := [["3 minutes", 3], ["5 minutes", 5], ["10 minutes", 10], ["No time limit. Either of you can finish it from the Escape menu", 0]]
const MODES := ["Pheasant shoot", "Duck flighting", "Quail shooting", "Rabbit hunting", "Deer stalking", "African big game safari"]
const MENU_SOUND := ["amb_field", "amb_wind"]

# Main menu places
enum {M_GUN, M_PHEASANT, M_DUCK, M_QUAIL, M_RABBIT, M_DEER, M_SAFARI, M_TASKS, M_STORE, M_RECORDS, M_BIG, M_ONLINE, M_SETTINGS, M_HELP, M_CHANGES, M_UPDATE, M_EXIT}

var screen := ""
var items: Array = []
var index := 0
var game: Match
var last_setup := {}          # what was being shot, for starting again
var _task := {}               # the task being looked at
var _task_mode := "deer"      # and the board it is on
var _task_at := 0
var _version_at := 0          # the version being read in the change log
var _pending := []            # the friend has already chosen the next one
var _gun_at := 0              # the gun being looked at in the gun menus
var _site := 0
var _others := 5
var _field := 0
var _ground := 0
var _shoot := 0              # the pheasant shoot, how many guns, your first peg and the order of the drives
var _line := 8
var _first_peg := 4
var _drives: Array = []
var _their_day := []         # the friend has picked a peg for pheasants, and now it is your turn
var _covert := 0             # where you last went for quail
var _chosen_time := {"rabbits": 0, "quail": 0, "online": 1, "deer": 1, "deer online": 2, "safari": 2, "safari online": 2}      # where each time menu was left
var _timing := "rabbits"      # what the time menu is for
var _arms := 0                # which guns the gun menus are showing: shotguns, rabbit rifles or deer rifles
var _trigger := [false, false]
var _stick_ready := true
var _title: Label
var _body: Label
var _typed := ""
var _type_prompt := ""
var _type_code := false
var _remind := 0.0
var _update_ready := false
var _quiet_tries := 0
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
	Tasks.tidy()
	Sfx.ambience(MENU_SOUND)
	Net.joined.connect(_on_joined)
	Net.failed.connect(_on_failed)
	Net.left.connect(_on_left)
	Net.day_started.connect(_on_day)
	Updater.checked.connect(_on_checked)
	Updater.check_failed.connect(_on_check_failed)
	Updater.progress.connect(func(p): if screen == "updating": Speech.now("%d percent." % p))
	Updater.update_failed.connect(func(why): _main_menu(why + " ", M_UPDATE))
	Updater.installing.connect(_on_installing)
	var updated := Config.last_version != "" and Updater.newer(Updater.version, Config.last_version)
	if Config.last_version != Updater.version:
		Config.last_version = Updater.version
		Config.save()
	if not OS.has_feature("editor"):
		Updater.check()
	await get_tree().create_timer(0.6).timeout
	_main_menu(("Updated to version %s. Choose Change log near the bottom of this menu to hear what is new. " % Updater.version if updated else "") + _update_news() + "Welcome to Driven Hunt. Use the up and down arrows, and Enter to choose. ")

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
	return "%s. %d of %d." % [String(items[index]).trim_suffix("."), index + 1, items.size()]

func _draw_menu() -> void:
	var t := ""
	for i in items.size():
		t += ("> " if i == index else "   ") + str(items[i]) + "\n"
	_body.text = t

func _main_menu(intro := "", at := 0) -> void:
	_show("main", "Driven Hunt", ["Choose your gun", "Pheasant shoot", "Duck flighting", "Quail shooting", "Rabbit stalking", "Deer stalking", "African big game safari", "Tasks", "Store", "Deer records", "Safari records", "Play online with a friend", "Settings", "How to play", "Change log", "Update to version %s" % Updater.latest if _update_ready else "Check for updates", "Exit"], intro if intro != "" else "Main menu. ", at)

enum {S_LEVEL, S_GUIDE, S_CLICKS, S_REACH, S_BACK, S_GAME, S_TEST, S_NAME, S_DONE}

func _settings(at := 0, intro := "") -> void:
	_show("settings", "Settings", _settings_list(), intro, at)

func _settings_list() -> Array:
	return ["Difficulty: " + Config.DIFFICULTIES[Config.difficulty],
		"Aim clicks: " + ("on" if Config.aim_guide else "off"), "Aim click volume: %d" % Config.click_volume,
		"Aim clicks start: " + ("when it is in range" if Config.click_range == 0 else "%d metres before it is in range" % (Config.click_range * 15)), "Background volume: %d" % Config.ambience,
		"Game volume: %d" % Config.effects, "Headphone test", "Your online name: " + (Config.player_name if Config.player_name != "" else "not set"), "Back"]

func _change(by: int) -> void:
	match index:
		S_LEVEL: Config.difficulty = posmod(Config.difficulty + by, 3)
		S_GUIDE: Config.aim_guide = not Config.aim_guide
		S_CLICKS: Config.click_volume = clampi(Config.click_volume + by, 1, 10)
		S_REACH: Config.click_range = clampi(Config.click_range + by, 0, 10)
		S_BACK: Config.ambience = clampi(Config.ambience + by, 0, 10)
		S_GAME: Config.effects = clampi(Config.effects + by, 1, 10)
		_: return
	Config.save()
	Sfx.apply_volumes()
	items = _settings_list()
	_draw_menu()
	if index == S_GAME:
		Sfx.flat("bark", -4.0)
	elif index == S_CLICKS:
		for i in 3:
			get_tree().create_timer(0.15 * i).timeout.connect(func(): Sfx.click("guide", -13.0))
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
				M_GUN: _kinds()
				M_PHEASANT: _shoots()
				M_DUCK: _sites()
				M_QUAIL: _coverts()
				M_RABBIT: _fields()
				M_DEER: _grounds()
				M_SAFARI: _times("safari")
				M_TASKS: _tasks()
				M_STORE: _store()
				M_RECORDS: _records()
				M_BIG: _safari_records()
				M_ONLINE:
					if Config.player_name == "":
						_type("first_name", "Type your name, then press Enter. Your friend will hear it.")
					else:
						_online()
				M_SETTINGS: _settings(0, "Settings. Left and right arrows change a setting. ")
				M_HELP: _show("help", "How to play", HELP + [Deer.points_help(), Safari.points_help()], "How to play. Up and down arrows move through it, Escape goes back. ")
				M_CHANGES: _changes()
				M_UPDATE: _check_updates()
				M_EXIT:
					Speech.now("Goodbye.")
					await get_tree().create_timer(0.8).timeout
					get_tree().quit()
		"pegs":
			_first_peg = index + 1
			if not _their_day.is_empty():
				var day := _their_day
				_their_day = []
				day[0]["friend_peg"] = int(day[0].get("peg", 5))
				day[0]["peg"] = _first_peg
				_begin(day[0], day[1])
			elif Net.connected:
				_launch({"mode": "pheasant", "peg": _first_peg, "wind": [randf_range(3.0, 20.0), randf_range(-PI, PI)]})
			else:
				_shuffle_drives()
				_card()
		"shoots":
			_shoot = index
			_line_menu()
		"line":
			_line = index + Driven.LEAST_GUNS
			_pegs()
		"card":
			if index == 0:
				_launch({"mode": "pheasant", "shoot": _shoot, "guns": _line, "peg": _first_peg, "order": _drives.duplicate()})
			elif index <= Match.DRIVES:
				Speech.now("%s Birds mostly cross %s." % [_drive_info(index - 1)["about"], Driven.where_hot(Driven.hot_of(Driven.SHOOTS[_shoot], _drives[index - 1]))])
			elif index == Match.DRIVES + 1:
				_shuffle_drives()
				_card("The drives are in a new order. ", index)
			else:
				_pegs()
		"modes":
			match index:
				0: _pegs()
				1: _sites(_site)
				2: _coverts()
				3: _fields()
				4: _grounds()
				5: _times("safari")
		"store": _buy()
		"tasks": _choose_task_list()
		"board": _choose_offer()
		"task": _choose_task()
		"kinds":
			if index == 3:
				_main_menu("", M_GUN)
			else:
				_arms = index
				_gun_menu()
		"fields":
			_field = index
			_times("rabbits")
		"coverts":
			_covert = index
			_times("quail")
		"grounds":
			_ground = index
			_times("deer")
		"times":
			_chosen_time[_time_key()] = index
			var minutes: int = _time_list()[index][1]
			if _timing == "flight":
				_launch({"mode": "flight", "site": _site, "others": _others, "minutes": minutes})
			elif _timing == "deer":
				_launch({"mode": "deer", "site": _ground, "minutes": minutes})
			elif _timing == "quail":
				_launch({"mode": "quail", "site": _covert, "minutes": minutes})
			elif _timing == "safari":
				_launch({"mode": "safari", "minutes": minutes})
			else:
				_launch({"mode": "rabbits", "site": _field, "minutes": minutes})
		"guns":
			_gun_at = index
			if _arms > 0:
				Sfx.flat(_book().sound(_gun_at, _book().LIST[_gun_at]["load"]), -6.0)
			else:
				Sfx.flat(Guns.LIST[_gun_at]["sound"], -8.0, 0.0, Guns.LIST[_gun_at]["tone"])
			_load_menu()
		"loads":
			if _arms == 2:
				Config.deer_rifle = _gun_at
				Config.deer_load = DeerRifles.loads_for(_gun_at)[index]
			elif _arms == 1:
				Config.rifle = _gun_at
				Config.rifle_load = Rifles.loads_for(_gun_at)[index]
			else:
				Config.gun = _gun_at
				Config.load_id = Guns.loads_for(_gun_at)[index]
			Config.save()
			Sfx.flat("round_in" if _arms > 0 else "shell_in", -4.0)
			_main_menu("You have the %s. " % [_gun_text(), _rifle_text(), _deer_rifle_text()][_arms], [M_GUN, M_RABBIT, M_DEER][_arms])
		"sites":
			_site = index
			_others_menu()
		"others":
			_others = index + Flight.LEAST_GUNS
			if Net.connected:
				_times("flight")
			else:
				_launch({"mode": "flight", "site": _site, "others": _others, "minutes": Flight.FLIGHT_MINUTES})
		"online":
			match index:
				0: _create()
				1: _type("code", "Type your friend's code, then press Enter.", true)
				2: _main_menu("", M_ONLINE)
		"wait":
			if index == 0:
				Speech.now(_wait_text())
			else:
				_back()
		"settings":
			if index == S_DONE:
				_main_menu("", M_SETTINGS)
			elif index == S_NAME:
				_type("name", "Type your name, then press Enter.")
			elif index == S_TEST:
				_headphone_test()
			else:
				_change(1)
		"help", "records", "big", "version", "finished": _move(1)
		"changes": _version(index)
		"checking": _back()
		"offer":
			if index == 0:
				_show("updating", "Downloading the update", ["Cancel"], "Downloading. ")
				Updater.start()
			else:
				_main_menu("", M_UPDATE)
		"updating": _back()
		"pause":
			match items[index]:
				"Carry on": _resume()
				"Start the day again", "Start the flight again", "Start again": _start_over()
				"Pack up early", "Pack up":
					_unpause()
					screen = "game"
					items = []
					game.pack_up()
				"Finish now, for both of you", "Pack up. Your friend gets two minutes if they still have something to tag":
					_unpause()
					screen = "game"
					items = []
					game.pack_up_both()
				_: _leave()
		"results": _next_round()

func _back() -> void:
	match screen:
		"pegs":
			if not _their_day.is_empty():
				_their_day = []
				Net.close()
				_online()
			elif Net.connected:
				_modes("", 0)
			else:
				_line_menu()
		"shoots": _main_menu("", M_PHEASANT)
		"line": _shoots()
		"card": _pegs()
		"modes":
			Net.close()
			_online()
		"kinds": _main_menu("", M_GUN)
		"guns": _kinds(_arms)
		"fields":
			if Net.connected:
				_modes("", 3)
			else:
				_main_menu("", M_RABBIT)
		"grounds":
			if Net.connected:
				_modes("", 4)
			else:
				_main_menu("", M_DEER)
		"coverts":
			if Net.connected:
				_modes("", 2)
			else:
				_main_menu("", M_QUAIL)
		"times":
			if _timing == "flight":
				_others_menu()
			elif _timing == "deer":
				_grounds()
			elif _timing == "safari":
				if Net.connected:
					_modes("", 5)
				else:
					_main_menu("", M_SAFARI)
			elif _timing == "quail":
				_coverts()
			else:
				_fields(_field)
		"loads": _gun_menu(_gun_at)
		"sites":
			if Net.connected:
				_modes("", 1)
			else:
				_main_menu("", M_DUCK)
		"others": _sites(_site)
		"results":
			Net.close()
			_pending = []
			_main_menu()
		"settings": _main_menu("", M_SETTINGS)
		"help": _main_menu("", M_HELP)
		"changes": _main_menu("", M_CHANGES)
		"version": _changes(_version_at)
		"records": _main_menu("", M_RECORDS)
		"big": _main_menu("", M_BIG)
		"store": _main_menu("", M_STORE)
		"tasks": _main_menu("", M_TASKS)
		"board": _tasks("", Config.tasks.size() + Tasks.MODES.find(_task_mode))
		"finished": _tasks("", Config.tasks.size() + 2)
		"task":
			if _task in Config.tasks:
				_tasks("", Config.tasks.find(_task))
			else:
				_board(_task_at)
		"online": _main_menu("", M_ONLINE)
		"checking", "offer":
			_asked = false
			_main_menu("", M_UPDATE)
		"updating":
			Updater.cancel()
			_main_menu("Update cancelled. ", M_UPDATE)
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
	var guns := Driven.MOST_GUNS if Net.connected else _line
	for i in range(1, guns + 1):
		list.append("Peg %d" % i)
	_show("pegs", "Choose your peg", list, intro + "Choose your peg for the first drive. Peg 1 is the left end of the line and peg %d is the right end. You move up %d pegs after each drive. " % [guns, Driven.MOVE_UP], clampi(_first_peg, 1, guns) - 1)

func _shoots() -> void:
	var list := []
	for s in Driven.SHOOTS:
		var best: int = Config.best_shoots.get(s["id"], 0)
		list.append("%s. %s%s" % [s["name"], s["about"], " Your best bag there is %d" % best if best > 0 else ""])
	_show("shoots", "Pheasant shooting", list, "Pheasant shooting. Choose which shoot to go to. ", _shoot)

func _line_menu() -> void:
	var list := []
	for n in range(Driven.LEAST_GUNS, Driven.MOST_GUNS + 1):
		list.append("%d other guns, %d pegs" % [n - 1, n])
	_show("line", "How many people", list, "%s. How many people do you want to shoot with? With fewer, more of the birds come to you. " % Driven.SHOOTS[_shoot]["name"], _line - Driven.LEAST_GUNS)

func _shuffle_drives() -> void:
	var was := _drives.duplicate()
	while _drives == was or _drives.is_empty():
		_drives = range(Match.DRIVES)
		_drives.shuffle()

func _drive_info(n: int) -> Dictionary:
	return Driven.drives_of(Driven.SHOOTS[_shoot])[_drives[n]]

## The card for the day: every drive, and the peg you will be on.
func _card(intro := "", at := 0) -> void:
	var list := ["Start the day"]
	var on := _first_peg
	var pegs := []
	for i in Match.DRIVES:
		pegs.append(str(on))
		list.append("Drive %d, %s, peg %d. %s" % [i + 1, _drive_info(i)["name"], on, _up(Driven.peg_worth(on, _line, Driven.hot_of(Driven.SHOOTS[_shoot], _drives[i])))])
		on = Driven.move_up(on, _line)
	list.append_array(["Put the drives in a different order", "Back"])
	_show("card", "Your day", list, intro if intro != "" else "Your day at %s. Your pegs are %s. Arrow down to hear each drive, or press Enter to start. " % [Driven.SHOOTS[_shoot]["name"], ", ".join(pegs)], at)

# ---------------------------------------------------------- guns and flighting

func _gun_text() -> String:
	return "%s, with %s" % [Guns.LIST[Config.gun]["name"], Guns.LOADS[Config.load_id]["name"]]

func _rifle_text() -> String:
	return "%s, with %s" % [Rifles.LIST[Config.rifle]["name"], Rifles.LOADS[Config.rifle_load]["name"]]

func _deer_rifle_text() -> String:
	return "%s, with %s" % [DeerRifles.LIST[Config.deer_rifle]["name"], DeerRifles.LOADS[Config.deer_load]["name"]]

## The list of rifles being looked at.
func _book() -> GDScript:
	return DeerRifles if _arms == 2 else Rifles

func _kinds(at := 0) -> void:
	_show("kinds", "Choose your gun", ["Shotgun, for pheasants, duck, geese and quail. You have the %s" % _gun_text(), "Rifle, for rabbits. You have the %s" % _rifle_text(), "Stalking rifle, for deer and big game. You have the %s" % _deer_rifle_text(), "Back"], "Choose your gun. ", at)

func _gun_menu(at := -1) -> void:
	var list := []
	for g in (_book().LIST if _arms > 0 else Guns.LIST):
		list.append("%s. %s" % [g["name"], g["about"]])
	var now: int = [Config.gun, Config.rifle, Config.deer_rifle][_arms]
	_show("guns", "Choose your rifle" if _arms > 0 else "Choose your shotgun", list, ["Choose your shotgun. ", "Choose your rabbit rifle. ", "Choose your stalking rifle. "][_arms], now if at < 0 else at)

func _fields(at := -1) -> void:
	var list := []
	for p in Rabbits.PLACES:
		list.append("%s. %s" % [p["name"], p["about"]])
	_show("fields", "Rabbit stalking", list, "Rabbit stalking. Choose where to go. ", _field if at < 0 else at)

func _coverts() -> void:
	var list := []
	for p in Quail.PLACES:
		list.append("%s. %s" % [p["name"], p["about"]])
	_show("coverts", "Quail shooting", list, "Quail shooting, with a pointing dog. Choose where to go. ", _covert)

## What was new in each version. The newest is first.
func _changes(at := -1) -> void:
	_show("changes", "Change log", Changes.versions(), "Change log. Newest first. Press Enter on a version to hear what was new in it, or Escape to go back. " if at < 0 else "", maxi(at, 0))

func _version(which: int) -> void:
	_version_at = which
	var v: Array = Changes.LIST[which]
	_show("version", "Version " + v[0], v[2], "Version %s. Up and down arrows move through it, Escape goes back. " % v[0])

## The biggest of each kind you have shot, alone or online.
func _records() -> void:
	var top := [0, "", 0, ""]
	var list := []
	for k in Deer.KINDS:
		var name: String = Deer.KINDS[k]["name"]
		var best: Array = Config.deer_records.get(k, [])
		if best.is_empty():
			list.append("%s: none yet" % (name.left(1).to_upper() + name.substr(1)))
			continue
		list.append("%s: heaviest %d kilos, %s" % [name.left(1).to_upper() + name.substr(1), best[0], "most antler points %d" % best[1] if best[1] > 0 else "no antlers yet"])
		if best[0] > top[0]:
			top[0] = best[0]
			top[1] = name
		if best[1] > top[2]:
			top[2] = best[1]
			top[3] = name
	if top[0] > 0:
		list.push_front("Heaviest of all: %s, %d kilos" % [top[1], top[0]])
	if top[2] > 0:
		list.insert(1, "Most antler points of all: %s, %d" % [top[3], top[2]])
	list.append("Most deer in one stalk: %d" % Config.best_deer)
	_show("records", "Deer records", list, "Deer records. Up and down arrows move through them, Escape goes back. ")

func _safari_records() -> void:
	var list := []
	var top := [0, "", 0, ""]
	for k in Safari.GAME:
		var name: String = Safari.GAME[k]["name"]
		var said := name.left(1).to_upper() + name.substr(1)
		var best: Array = Config.safari_records.get(k, [])
		if best.is_empty():
			list.append("%s: none yet" % said)
			continue
		var rack: String = Safari.GAME[k].get("rack", "")
		list.append("%s: heaviest %d kilos%s" % [said, best[0], ", longest %s%d centimetres" % ["" if rack == "body" else rack + " ", best[1]] if rack != "" and best[1] > 0 else ""])
		if best[0] > top[0]:
			top[0] = best[0]
			top[1] = name
		if best[1] > top[2] and rack != "body":
			top[2] = best[1]
			top[3] = "%s, %s" % [name, rack]
	if top[0] > 0:
		list.push_front("Heaviest of all: %s, %d kilos" % [top[1], top[0]])
	if top[2] > 0:
		list.insert(1, "Longest of all: %s %d centimetres" % [top[3], top[2]])
	list.append("Kinds of animal shot: %d of %d" % [Config.safari_records.size(), Safari.GAME.size()])
	list.append("Most animals in one safari: %d" % Config.best_safari)
	_show("big", "Safari records", list, "Safari records. Up and down arrows move through them, Escape goes back. ")

# ------------------------------------------------------------------- the store

func _store(at := 0, intro := "") -> void:
	_show("store", "Store", [
		"ATV. A four wheel drive for crossing the African safari, alone or online. " + ("You own this" if Config.atv else "Free"),
		"Petrol can, 10 litres, for the ATV. Free. You have %d of %d" % [Config.cans, Safari.MOST_CANS],
		"Back"], intro if intro != "" else "Store. Everything is free for now. ", at)

func _buy() -> void:
	match index:
		0:
			if Config.atv:
				Speech.now("You already own the ATV. It is waiting for you at the savanna camp.")
				return
			Config.atv = true
			Config.petrol = Safari.TANK
			Config.save()
			Sfx.flat("atv_start", -6.0)
			_store(0, "The ATV is yours, with a full tank. On safari, press M to get on and off. ")
		1:
			if Config.cans >= Safari.MOST_CANS:
				Speech.now("You have %d cans, and cannot carry more." % Config.cans)
				return
			Config.cans += 1
			Config.save()
			Sfx.flat("stance", -4.0)
			_store(1, "You have %s. On safari, stop and press P to pour one in. " % Match._count(Config.cans, "petrol can"))
		_: _main_menu("", M_STORE)

# ---------------------------------------------------------------------- tasks

func _tasks(intro := "", at := 0) -> void:
	var list: Array = Config.tasks.map(func(t): return "Your %s task. %s %s" % ["safari" if t["mode"] == "safari" else "deer", Tasks.describe(t), "" if t["trip"] else Tasks.progress(t)])
	list.append_array(["New deer tasks", "New safari tasks", "Finished tasks: %d" % Config.tasks_done, "Back"])
	_show("tasks", "Tasks", list, intro if intro != "" else ("Tasks, for deer and safari when you play by yourself. You can have %d at a time. " % Tasks.MOST if at == 0 else ""), at)

func _choose_task_list() -> void:
	var n: int = Config.tasks.size()
	if index < n:
		_look_at(Config.tasks[index])
	elif index < n + 2:
		_task_mode = Tasks.MODES[index - n]
		_board()
	elif index == n + 2:
		if Config.task_log.is_empty():
			Speech.now("You have not finished any tasks yet.")
		else:
			_show("finished", "Finished tasks", Config.task_log.map(func(e): return "%s. %s" % [Tasks.LEVELS[e[0]], e[1]]), "Finished tasks, newest first. Escape goes back. ")
	else:
		_back()

func _board(at := -1, intro := "") -> void:
	var list := Tasks.board(_task_mode).map(func(t): return "%s. %s" % [Tasks.LEVELS[t["level"]], Tasks.describe(t)])
	Config.save()
	_show("board", "New tasks", list + ["Swap all of these for different ones", "Back"], intro if intro != "" or at >= 0 else "New %s tasks. Press Enter on one to hear more or accept it. " % _task_mode, maxi(at, 0))

func _choose_offer() -> void:
	var offers := Tasks.board(_task_mode)
	if index < offers.size():
		_task_at = index
		_look_at(offers[index])
	elif index == offers.size():
		Tasks.swap(_task_mode)
		_board(0, "Here are some different ones. ")
	else:
		_back()

func _look_at(t: Dictionary, intro := "") -> void:
	_task = t
	var taken: bool = t in Config.tasks
	_show("task", "Task", ["Go hunting for it now", "Give up this task", "Back"] if taken else ["Accept this task", "Back"],
		intro + "%s. %s %s%s" % [Tasks.LEVELS[t["level"]], Tasks.describe(t), Tasks.progress(t) + " " if taken and not t["trip"] else "", Tasks.hint(t)])

func _choose_task() -> void:
	match items[index]:
		"Accept this task":
			if Config.tasks.size() >= Tasks.MOST:
				Speech.now("You already have %d tasks. Finish one, or give one up, before you take another." % Tasks.MOST)
				return
			_look_at(Tasks.accept(_task_mode, _task_at), "Accepted. ")
		"Go hunting for it now":
			if _task["mode"] == "safari":
				_times("safari")
				return
			for i in Deer.GROUNDS.size():
				if _task["kinds"].any(func(k): return Deer.GROUNDS[i]["herds"].has(k)):
					_ground = i
					break
			_grounds()
		"Give up this task":
			Tasks.give_up(_task)
			_tasks("You gave up that task. ")
		_: _back()

func _grounds() -> void:
	var list := []
	for g in Deer.GROUNDS:
		list.append("%s. %s" % [g["name"], g["about"]])
	_show("grounds", "Deer stalking", list, "Deer stalking. Choose where to go. ", _ground)

func _time_list() -> Array:
	if _timing == "deer":
		return Deer.ONLINE_LENGTHS if Net.connected else Deer.LENGTHS
	if _timing == "safari":
		return Safari.ONLINE_TRIPS if Net.connected else Safari.TRIPS
	return ONLINE_TIMES if Net.connected else Rabbits.TIMES

func _time_key() -> String:
	return (_timing + " online" if Net.connected else _timing) if _timing in ["deer", "safari"] else ("online" if Net.connected else ("quail" if _timing == "quail" else "rabbits"))

func _times(what: String) -> void:
	_timing = what
	_show("times", "How long", _time_list().map(func(t): return t[0]), ("African big game safari. You have the %s. " % _deer_rifle_text() if what == "safari" else "") + "How long do you want? ", _chosen_time[_time_key()])

func _load_menu() -> void:
	if _arms > 0:
		var rounds: Array = _book().loads_for(_gun_at)
		var names := rounds.map(func(id): return "%s. %s" % [_book().LOADS[id]["name"], _book().LOADS[id]["for"]])
		_show("loads", "Choose your ammunition", names, "%s. Now choose your ammunition. " % _book().LIST[_gun_at]["name"], maxi(0, rounds.find(Config.deer_load if _arms == 2 else Config.rifle_load)))
		return
	var ids := Guns.loads_for(_gun_at)
	var list := []
	for id in ids:
		list.append("%s. %s" % [Guns.LOADS[id]["name"], Guns.LOADS[id]["for"]])
	var want: String = Config.load_id if _gun_at == Config.gun else Guns.LIST[_gun_at]["load"]
	_show("loads", "Choose your cartridge", list, "%s. Now choose your cartridge. Steel must be used for duck and geese. " % Guns.LIST[_gun_at]["name"], ids.find(want))

func _sites(at := 0) -> void:
	var list := []
	for s in Flight.SITES:
		list.append("%s. %s" % [s["name"], s["about"]])
	_show("sites", "Duck flighting", list, "Duck flighting. Choose where to go. ", at)

func _others_menu() -> void:
	var list := []
	for n in range(Flight.LEAST_GUNS, Flight.MOST_GUNS + 1):
		list.append("%d other guns" % n)
	_show("others", "How many other guns", list, "How many other guns do you want around the water? ", _others - Flight.LEAST_GUNS)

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
			_main_menu("You have the newest version, %s. " % Updater.version, M_UPDATE)
	elif available and screen == "main":
		items[M_UPDATE] = "Update to version %s" % latest
		_draw_menu()
		Speech.queue(_update_news())

func _update_news() -> String:
	return "Version %s is ready. Choose Update near the bottom of this menu to get it. " % Updater.latest if _update_ready else ""

func _on_check_failed() -> void:
	if not _asked and _quiet_tries < 3:
		# Quietly try again in case the internet was slow to wake up.
		_quiet_tries += 1
		await get_tree().create_timer(10.0).timeout
		if not Updater.busy and not _asked and not _update_ready:
			Updater.check()
		return
	if _asked and screen == "checking":
		_main_menu("Could not check for updates. Make sure you are connected to the internet. ", M_UPDATE)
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
		return "Waiting for %s to choose what to shoot." % Net.friend
	if Net.host:
		return "Your code is %s. Tell your friend to choose Join a game and type %s. If Windows asks, choose Allow." % [_spaced(Net.my_code()), _spaced(Net.my_code())]
	return "Connecting to your friend. If Windows asks, choose Allow."

## Read digit by digit, so 64 is heard as 6 4.
func _spaced(code: String) -> String:
	return " ".join(code.split(""))

func _on_joined(friend: String) -> void:
	Sfx.flat("menu_select")
	if Net.host:
		_modes("%s has joined. " % friend)
	else:
		_wait_for_choice("Connected to %s. " % friend)

func _wait_for_choice(intro := "") -> void:
	_remind = 0.0
	_show("wait", "Connected", ["Waiting for %s to choose what to shoot" % Net.friend, "Cancel"], intro)

func _modes(intro := "", at := 0) -> void:
	_show("modes", "What do you want to shoot", MODES, intro + "Choose what to shoot. Each of you uses the gun you picked in the main menu. ", at)

## The creator of the game has chosen. If you are still busy with the last one, it waits for you.
func _on_day(setup: Dictionary, difficulty: int) -> void:
	if game == null and screen != "results":
		_join_day(setup, difficulty)
		return
	_pending = [setup, difficulty]
	if screen == "results":
		Speech.queue("%s has chosen what to shoot next. Press Enter to join in." % Net.friend)
	else:
		Speech.queue("%s has finished, and is waiting for you to start the next one." % Net.friend)

## For pheasants, each of you picks a peg. Anything else starts straight away.
func _join_day(setup: Dictionary, difficulty: int) -> void:
	if setup.get("mode", "") != "pheasant":
		_begin(setup, difficulty)
		return
	_their_day = [setup.duplicate(), difficulty]
	_pegs("%s has chosen pheasants, and is on peg %d. " % [Net.friend, int(setup.get("peg", 5))])

func _next_round() -> void:
	if not Net.connected:
		_main_menu()
	elif not _pending.is_empty():
		var p := _pending
		_pending = []
		_join_day(p[0], p[1])
	elif Net.host:
		_modes()
	else:
		_wait_for_choice()

func _on_failed(reason: String) -> void:
	if reason == "version":
		_online("You and your friend have different versions of the game. You both need the same one. ")
	else:
		_online("Could not connect. Check the code, that your friend is waiting in Create a game, and that you are both on the same network. ")

func _on_left() -> void:
	_pending = []
	_their_day = []
	if screen in ["wait", "modes", "pegs", "sites", "others", "fields", "coverts", "grounds", "times"]:
		_online("%s has left. " % Net.friend)
	elif screen == "results":
		Speech.queue("%s has left." % Net.friend)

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
				_settings(S_NAME)
			elif screen == "code":
				_online()
			else:
				_main_menu("", M_ONLINE)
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
			_settings(S_NAME)

# ------------------------------------------------------------------ playing

## Starts a game alone, or for both players if a friend is connected.
func _launch(setup: Dictionary) -> void:
	if Net.connected:
		Net.send("day", [setup, Config.difficulty])
	_begin(setup, Config.difficulty)

func _begin(setup: Dictionary, difficulty: int) -> void:
	if game:
		return
	var m: Match
	var minutes := clampf(float(setup.get("minutes", 0)), 0.0, 60.0)
	match setup.get("mode", ""):
		"flight":
			m = Flight.new()
			(m as Flight).set_up(int(setup.get("site", 0)), int(setup.get("others", 5)))
			m.set_minutes(minutes)
		"rabbits":
			m = Rabbits.new()
			(m as Rabbits).set_up(int(setup.get("site", 0)), int(minutes))
		"quail":
			m = Quail.new()
			(m as Quail).set_up(int(setup.get("site", 0)), int(minutes))
		"safari":
			m = Safari.new()
			(m as Safari).set_up(0, int(minutes))
		"deer":
			m = Deer.new()
			(m as Deer).set_up(int(setup.get("site", 0)), int(minutes))
		_:
			m = Driven.new()
			(m as Driven).set_up(setup)
			(m as Driven).friend_peg = clampi(int(setup.get("friend_peg", 0)), 0, m.line)
	m.online = Net.connected
	m.use_level(difficulty)      # the same for both players
	last_setup = setup
	_play(m)
	m.begin(clampi(int(setup.get("peg", 5)), 1, m.line))

func _play(m: Match) -> void:
	screen = "game"
	items = []
	game = m
	game.process_mode = Node.PROCESS_MODE_PAUSABLE
	game.day_over.connect(_day_over)
	game.rumble.connect(func(s, t):
		for j in Input.get_connected_joypads():
			Input.start_joy_vibration(j, s, s, t))
	add_child(game)

func _pause() -> void:
	if game.online:
		# The shoot carries on for your friend, so it cannot stop.
		game.aim_in = Vector2.ZERO
		game.move_in = Vector2.ZERO
		var list := ["Carry on", "Leave the game"]
		if game.phase == "drive" and game is Deer:
			list.insert(1, "Pack up. Your friend gets two minutes if they still have something to tag")
		elif game.phase == "drive" and (game is Flight or game is Rabbits or game is Quail):
			list.insert(1, "Finish now, for both of you")
		_show("pause", "Menu", list, "Menu. The shoot is still going on. ")
		return
	get_tree().paused = true
	for v in Sfx.voices:
		v.player.stream_paused = true
	_show("pause", "Paused", ["Carry on", "Pack up early", "Start the flight again", "Main menu"] if game is Flight else ["Carry on", "Pack up", "Start again", "Main menu"] if game is Rabbits or game is Quail else ["Carry on", "Start the day again", "Main menu"], "Paused. ")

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
	Sfx.ambience(MENU_SOUND)

func _start_over() -> void:
	_drop_game()
	_begin(last_setup, Config.difficulty)

func _leave() -> void:
	_drop_game()
	Net.close()
	_pending = []
	_main_menu()

func _day_over(s: Dictionary) -> void:
	_finish.call_deferred(s)

func _finish(s: Dictionary) -> void:
	_drop_game()
	var pct := roundi(100.0 * s["hits"] / s["shots"]) if s["shots"] > 0 else 0
	var rabbits: bool = s.get("mode", "") == "rabbits"
	var safari: bool = s.get("mode", "") == "safari"
	var deer: bool = s.get("mode", "") == "deer" or safari
	var rifle := rabbits or deer
	var quail: bool = s.get("mode", "") == "quail"
	var what := "Quail" if quail else "Rabbits" if rabbits else ("Animals" if safari else ("Deer" if deer else "Birds"))
	var how_many := func(n: int) -> String: return Quail._tally(n) if quail else Deer._deer(n) if deer and not safari else Match._count(n, what.to_lower().trim_suffix("s"))
	var list := ["%s shot: %d" % [what, s["hits"]], "Shots fired: %d, %d percent hit" % [s["shots"], pct], "%s: %d" % [what + " you tagged" if deer else what + " picked up", s["picked"]]]
	for who in ([["", s["biggest"]]] + ([[s["friend"], s["friend_biggest"]]] if s["online"] else []) if deer else []):
		var whose: String = "Your" if who[0] == "" else who[0] + "'s"
		if who[1][0] > 0:
			list.append("%s heaviest: %s, %d kilos" % [whose, who[1][1], who[1][0]])
		if who[1][2] > 0:
			list.append(("%s longest horn or tusk: %d centimetres, %s" if safari else "%s most antler points: %d, on a %s") % [whose, who[1][2], who[1][3]])
	for k in s["kinds"]:
		list.append("%s: %d" % [k.left(1).to_upper() + k.substr(1), s["kinds"][k]])
	if s["online"]:
		if s["friend_gun"] != "":
			list.push_front("%s used the %s" % [s["friend"], s["friend_gun"]])
		list.push_front("%s shot: %d, with %d shots" % [s["friend"], s["friend_hits"], s["friend_shots"]])
		if deer:
			for who in [[s["friend"], s["friend_top"]], ["", s["top"]]]:
				if who[1][0] > 0:
					list.push_front("%s best: %s, %d points" % ["Your" if who[0] == "" else who[0] + "'s", who[1][1], who[1][0]])
			for who in [[s["friend"], s["friend_untagged"]], ["You", s["untagged"]]]:
				if who[1] > 0:
					list.push_front("%s did not tag %s, so no points for %s" % [who[0], how_many.call(who[1]), "it" if who[1] == 1 else "them"])
			list.push_front("%s's points: %d" % [s["friend"], s["friend_points"]])
			list.push_front("Your points: %d" % s["points"])
	var at_task := 3
	for line in s.get("tasks", []):
		list.insert(at_task, line)
		at_task += 1
	var flight: bool = s.get("mode", "") == "flight"
	var pheasant: bool = s.get("mode", "") == "pheasant"
	if pheasant:
		list.append("The other %d guns shot: %d" % [s["guns"], s["others"]])
		var day_key: String = s["shoot"] + " day"
		var biggest: bool = s["day"] > Config.best_shoots.get(day_key, 0)
		if biggest:
			Config.best_shoots[day_key] = s["day"]
			Config.save()
		list.push_front("Shot altogether today: %s. You %d, %sthe other %d guns %d" % [Match._count(s["day"], "bird"), s["hits"], "%s %d, " % [s["friend"], s["friend_hits"]] if s["online"] else "", s["guns"], s["others"]])
		list.append("Biggest day at %s: %d" % [s["shoot_name"], Config.best_shoots[day_key]])
	if flight:
		list.append("The other %d guns shot: %d" % [s["guns"], s["others"]])
		list.append("Duck and geese that came: %d" % s["seen"])
	if quail:
		if s["furthest"] > 0:
			list.append("Longest shot: %d metres" % s["furthest"])
		list.append("Times your dog found quail: %d" % s["found"])
	if rabbits:
		list.append("Shot while running or jumping: %d" % s["moving"])
		if s["furthest"] > 0:
			list.append("Longest shot: %d metres" % s["furthest"])
		list.append("Rabbits you got near: %d" % s["seen"])
	if deer:
		list.append("Shot on the run: %d" % s["moving"])
		if s["furthest"] > 0:
			list.append("Longest shot: %d metres" % s["furthest"])
		list.append("Wounded and lost: %d" % s["lost"])
		list.append("%s you saw: %d" % [what, s["seen"]])
		list.append("Herds that answered your call: %d" % s["came"])
	if safari:
		list.append("Times you were knocked down: %d" % s["knocks"])
		if s["driven"] > 50.0:
			list.append("Driven on the ATV: %.1f kilometres" % (s["driven"] / 1000.0))
	for i in s["history"].size():
		var h: Dictionary = s["history"][i]
		list.append("Drive %d%s: %s, %s" % [i + 1, ", %s, peg %d" % [h["name"], h["peg"]] if h.has("name") else "", Match._count(h["hits"], "bird"), Match._count(h["shots"], "shot")])
	if s["low"] > 0:
		list.append(("Shots with no ground behind them: %d" if rifle else "Dangerous low shots: %d") % s["low"])
	var intro := "The flight is over. " if flight else ("You head home. " if rifle or quail else "The day is over. ")
	if pheasant:
		intro += "Altogether, %s shot today. " % ("%d birds were" % s["day"] if s["day"] != 1 else "1 bird was")
	if s["online"] and deer:
		if s["points"] == s["friend_points"]:
			intro += "It is a draw, %d points each. " % s["points"]
		elif s["points"] > s["friend_points"]:
			intro += "You win, %d points to %d. " % [s["points"], s["friend_points"]]
		else:
			intro += "%s wins, %d points to %d. " % [s["friend"], s["friend_points"], s["points"]]
	elif s["online"]:
		if s["hits"] == s["friend_hits"]:
			intro += "It is a draw, %s each. " % how_many.call(s["hits"])
		elif s["hits"] > s["friend_hits"]:
			intro += "You win, %s to %d. " % [how_many.call(s["hits"]), s["friend_hits"]]
		else:
			intro += "%s wins, %s to %d. " % [s["friend"], how_many.call(s["friend_hits"]), s["hits"]]
	var best_key := "best_quail" if quail else "best_flight" if flight else ("best_rabbits" if rabbits else ("best_safari" if safari else ("best_deer" if deer else "best")))
	var outing := "day with quail" if quail else "flight" if flight else ("evening" if rabbits else ("safari" if safari else ("stalk" if deer else "bag")))
	if pheasant:
		# Every shoot keeps its own best, because some have so many more birds.
		outing = "bag at " + s["shoot_name"]
		if s["hits"] > Config.best_shoots.get(s["shoot"], 0):
			Config.best_shoots[s["shoot"]] = s["hits"]
			Config.save()
			intro += "That is your best %s yet. " % outing
	elif s["hits"] > Config.get(best_key):
		Config.set(best_key, s["hits"])
		Config.save()
		intro += "That is your best %s yet. " % outing
	list.append("Best %s: %d" % [outing, Config.best_shoots.get(s["shoot"], 0) if pheasant else Config.get(best_key)])
	_show("results", "Your quail" if quail else "Your flight" if flight else ("Your evening" if rabbits else ("Your safari" if safari else ("Your stalk" if deer else "Your day"))), list, intro + (("%s has already chosen the next one. " % Net.friend if not _pending.is_empty() else "") + "Arrow down to read your results. Enter to shoot again with %s, or Escape to leave. " % Net.friend if Net.connected else "Arrow down to read your results, and Enter for the main menu. "))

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

const PAD_DEER := {JOY_BUTTON_DPAD_UP: KEY_G, JOY_BUTTON_DPAD_DOWN: KEY_K, JOY_BUTTON_DPAD_LEFT: KEY_U, JOY_BUTTON_DPAD_RIGHT: KEY_O, JOY_BUTTON_LEFT_SHOULDER: KEY_H}
const PAD_RIDE := {JOY_BUTTON_DPAD_UP: KEY_Y, JOY_BUTTON_DPAD_DOWN: KEY_P}
const PAD := {JOY_BUTTON_A: KEY_ENTER, JOY_BUTTON_B: KEY_V, JOY_BUTTON_X: KEY_R, JOY_BUTTON_Y: KEY_Q, JOY_BUTTON_START: KEY_ESCAPE,
	JOY_BUTTON_DPAD_UP: KEY_UP, JOY_BUTTON_DPAD_DOWN: KEY_DOWN, JOY_BUTTON_DPAD_LEFT: KEY_LEFT, JOY_BUTTON_DPAD_RIGHT: KEY_RIGHT,
	JOY_BUTTON_LEFT_SHOULDER: KEY_F, JOY_BUTTON_RIGHT_SHOULDER: KEY_B, JOY_BUTTON_BACK: KEY_T, JOY_BUTTON_LEFT_STICK: KEY_E, JOY_BUTTON_RIGHT_STICK: KEY_N}

func _input(event: InputEvent) -> void:
	var key := KEY_NONE
	if _typing():
		if event is InputEventKey and event.pressed:
			_type_key(event)
		elif event is InputEventJoypadButton and event.pressed and event.button_index == JOY_BUTTON_B:
			_main_menu("", M_ONLINE)
		return
	if event is InputEventKey and event.pressed and not event.echo:
		key = event.physical_keycode if event.physical_keycode != KEY_NONE else event.keycode
	elif event is InputEventJoypadButton and event.pressed:
		key = PAD.get(event.button_index, KEY_NONE)
		if screen == "game" and game is Deer:
			key = PAD_DEER.get(event.button_index, key)
			if game is Safari:
				if event.button_index == JOY_BUTTON_LEFT_SHOULDER:
					key = KEY_M
				elif game.stance == Rabbits.RIDE:
					key = PAD_RIDE.get(event.button_index, key)
		elif screen == "game" and game is Quail and event.button_index == JOY_BUTTON_DPAD_UP:
			key = KEY_G
		elif screen == "game" and game is Rabbits and event.button_index == JOY_BUTTON_DPAD_UP:
			key = KEY_H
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
		KEY_Z: if game is Rabbits: game.lie_down()
		KEY_X: if game is Rabbits: game.kneel()
		KEY_H: if game is Rabbits: game.find_hide()
		KEY_G:
			if game is Deer: game.scan()
			elif game is Quail: game.see_dog()
		KEY_K: if game is Deer: game.use_call()
		KEY_J: if game is Deer: game.next_call()
		KEY_U: if game is Deer: game.find_water()
		KEY_O: if game is Deer: game.find_feeder()
		KEY_I: if game is Deer: game.tell_tasks()
		KEY_M: if game is Safari: game.atv()
		KEY_P: if game is Safari: game.refuel()
		KEY_Y: if game is Safari: game.find_camp()
		KEY_L: Speech.repeat_last()
		KEY_COMMA: game.look_back(-1)
		KEY_PERIOD: game.look_back(1)
		KEY_ESCAPE: _pause()

func _up(text: String) -> String:
	return text.left(1).to_upper() + text.substr(1)
