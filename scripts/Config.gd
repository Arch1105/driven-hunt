extends Node
## Player settings and best score, kept between games.

const PATH := "user://settings.cfg"
const DIFFICULTIES := ["Beginner", "Normal", "Expert"]

var difficulty := 1
var gun := 0
var load_id := "30-6"
var aim_guide := true
var ambience := 7
var effects := 10
var best := 0
var best_flight := 0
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
	ambience = clampi(int(c.get_value("s", "ambience", ambience)), 0, 10)
	effects = clampi(int(c.get_value("s", "effects", effects)), 1, 10)
	best = int(c.get_value("s", "best", 0))
	best_flight = int(c.get_value("s", "best_flight", 0))
	last_version = str(c.get_value("s", "last_version", ""))
	player_name = str(c.get_value("s", "player_name", ""))

func save() -> void:
	var c := ConfigFile.new()
	for k in ["difficulty", "gun", "load_id", "aim_guide", "ambience", "effects", "best", "best_flight", "player_name", "last_version"]:
		c.set_value("s", k, get(k))
	c.save(PATH)
