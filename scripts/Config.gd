extends Node
## Player settings and best score, kept between games.

const PATH := "user://settings.cfg"
const DIFFICULTIES := ["Beginner", "Normal", "Expert"]

var difficulty := 1
var gun := 0
var load_id := "30-6"
var rifle := 0
var rifle_load := "22-sub"
var deer_rifle := 0
var deer_load := "308-150"
var aim_guide := true
var click_volume := 6      # 1 to 10
var click_range := 0       # 0 is only in range, then 15 metres further for each step
var ambience := 7
var effects := 10
var best := 0
var best_shoots := {}       # the best bag at each pheasant shoot
var best_flight := 0
var best_quail := 0
var best_rabbits := 0
var best_deer := 0
var deer_records := {}      # kind: [heaviest in kilos, most antler points]
var best_safari := 0
var safari_records := {}    # kind: [heaviest in kilos, longest horn or tusk in centimetres]
var atv := false            # from the store
var petrol := 20.0          # litres in its tank
var cans := 0
var tasks: Array = []       # the ones you have accepted
var task_board := {"deer": [], "safari": []}
var task_log: Array = []    # finished ones, newest first: [level, what it was]
var tasks_done := 0
var player_name := ""
var last_version := ""

func _ready() -> void:
	var c := ConfigFile.new()
	if c.load(PATH) != OK:
		return
	difficulty = clampi(int(c.get_value("s", "difficulty", difficulty)), 0, 2)
	gun = clampi(int(c.get_value("s", "gun", gun)), 0, Guns.LIST.size() - 1)
	load_id = str(c.get_value("s", "load_id", load_id))
	if not Guns.fits(gun, load_id):
		load_id = Guns.LIST[gun]["load"]
	aim_guide = bool(c.get_value("s", "aim_guide", aim_guide))
	rifle = clampi(int(c.get_value("s", "rifle", rifle)), 0, Rifles.LIST.size() - 1)
	rifle_load = str(c.get_value("s", "rifle_load", rifle_load))
	if not Rifles.fits(rifle, rifle_load):
		rifle_load = Rifles.LIST[rifle]["load"]
	deer_rifle = clampi(int(c.get_value("s", "deer_rifle", deer_rifle)), 0, DeerRifles.LIST.size() - 1)
	deer_load = str(c.get_value("s", "deer_load", deer_load))
	if not DeerRifles.fits(deer_rifle, deer_load):
		deer_load = DeerRifles.LIST[deer_rifle]["load"]
	click_volume = clampi(int(c.get_value("s", "click_volume", click_volume)), 1, 10)
	click_range = clampi(int(c.get_value("s", "click_range", click_range)), 0, 10)
	ambience = clampi(int(c.get_value("s", "ambience", ambience)), 0, 10)
	effects = clampi(int(c.get_value("s", "effects", effects)), 1, 10)
	best = int(c.get_value("s", "best", 0))
	var bags = c.get_value("s", "best_shoots", {})
	if bags is Dictionary:
		for k in bags:
			best_shoots[str(k)] = int(bags[k])
	if best > 0 and not best_shoots.has("farm"):
		best_shoots["farm"] = best      # from before there was a choice of shoots
	best_flight = int(c.get_value("s", "best_flight", 0))
	best_quail = int(c.get_value("s", "best_quail", 0))
	best_rabbits = int(c.get_value("s", "best_rabbits", 0))
	best_deer = int(c.get_value("s", "best_deer", 0))
	best_safari = int(c.get_value("s", "best_safari", 0))
	atv = bool(c.get_value("s", "atv", false))
	petrol = clampf(float(c.get_value("s", "petrol", petrol)), 0.0, 20.0)
	cans = clampi(int(c.get_value("s", "cans", 0)), 0, 6)
	for which in ["deer_records", "safari_records"]:
		var kept = c.get_value("s", which, {})
		if kept is Dictionary:
			for k in kept:
				if kept[k] is Array and kept[k].size() == 2:
					get(which)[k] = [int(kept[k][0]), int(kept[k][1])]
	for which in ["tasks", "task_log"]:
		var list = c.get_value("s", which, [])
		set(which, list if list is Array else [])
	var boards = c.get_value("s", "task_board", {})
	task_board = boards if boards is Dictionary else {}
	tasks_done = maxi(0, int(c.get_value("s", "tasks_done", 0)))
	last_version = str(c.get_value("s", "last_version", ""))
	player_name = str(c.get_value("s", "player_name", ""))

func save() -> void:
	var c := ConfigFile.new()
	for k in ["difficulty", "gun", "load_id", "rifle", "rifle_load", "deer_rifle", "deer_load", "aim_guide", "click_volume", "click_range", "ambience", "effects", "best", "best_shoots", "best_flight", "best_quail", "best_rabbits", "best_deer", "deer_records", "best_safari", "safari_records", "atv", "petrol", "cans", "tasks", "task_board", "task_log", "tasks_done", "player_name", "last_version"]:
		c.set_value("s", k, get(k))
	c.save(PATH)
