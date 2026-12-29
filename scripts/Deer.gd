class_name Deer
extends Rabbits
## Deer stalking over a big piece of country. Herds travel between water, feeders, grazing and thick
## cover, leaving footprints as they go. They hear, see and smell you. You can track them, wait in a
## high seat, or call them in. Whoever created the game runs the deer. Every deer moves in straight
## walks from place to place, so both computers only need to hear about the start of each one.

const GROUNDS := [
	{"name": "Old oak forest", "about": "Autumn leaves underfoot, noisy to walk on. Fallow, roe and muntjac among the big trees. You can only see about a hundred metres.", "ground": "leaves", "feet": "wood", "sight": 105.0, "trees": 0.3, "hills": 3.0,
		"cover": "holly", "seat": "high seat", "water": "woodland stream", "herds": {"fallow": 3, "roe": 3, "muntjac": 3}, "loud": 1.25,
		"sound": ["amb_oakwood"], "life": [["jay", 4], ["nuthatch", 3], ["robin", 3], ["woodpecker", 2], ["squirrel", 3], ["owl", 2], ["pigeon", 2]]},
	{"name": "Pine forest", "about": "Wind in tall pines. Soft needles are quiet to stalk on, but the trees are thick and you cannot see far. Red, sika and roe.", "ground": "needles", "feet": "wood", "sight": 88.0, "trees": 0.38, "hills": 5.0,
		"cover": "young pines", "seat": "high seat", "water": "forest pool", "lapping": true, "herds": {"sika": 4, "roe": 3, "red": 2}, "loud": 0.6,
		"sound": ["amb_pines"], "life": [["goldcrest", 3], ["coaltit", 4], ["blackwp", 2], ["squirrel", 2], ["raven", 1], ["caper", 1], ["owl", 1]]},
	{"name": "Highland glen", "about": "Open heather hillside in the rut, with stags roaring. You can see a long way, and so can they. Red deer, and a few roe by the burn.", "ground": "heather", "feet": "soft", "sight": 195.0, "trees": 0.0, "hills": 11.0,
		"cover": "peat bank", "seat": "stone shooting butt", "water": "burn", "herds": {"red": 4, "roe": 2}, "loud": 0.95,
		"sound": ["amb_glen"], "life": [["grouse", 4], ["raven", 2], ["eagle", 2], ["curlew", 2], ["pipit", 2], ["sheep", 1]]},
	{"name": "High mountains", "about": "Steep ridges and loose stones. Hard, noisy walking, and slower uphill, but the ridges hide you if you use them. Red and sika.", "ground": "gravel", "feet": "stone", "sight": 210.0, "trees": 0.0, "hills": 19.0,
		"cover": "boulders", "seat": "stone shooting butt", "water": "mountain stream", "herds": {"red": 4, "sika": 2}, "loud": 1.4,
		"sound": ["amb_corrie"], "life": [["raven", 4], ["eagle", 3], ["ouzel", 3], ["kite", 1]]},
	{"name": "River meadows", "about": "Damp grass, reeds and small woods beside the river. Quiet walking. Roe, fallow and muntjac out feeding.", "ground": "grass", "feet": "soft", "sight": 140.0, "trees": 0.15, "hills": 1.5,
		"cover": "reeds", "seat": "high seat", "water": "river bank", "herds": {"roe": 4, "fallow": 3, "muntjac": 2}, "loud": 0.8,
		"sound": ["amb_meadows"], "life": [["heron", 2], ["snipe", 2], ["curlew", 2], ["robin", 3], ["redwing", 3], ["rooks", 2], ["waterrail", 1]]},
	{"name": "Rocky Mountains", "about": "Golden aspens and mountain meadows, with bull elk bugling. Elk, mule deer and white-tailed deer. Elk are very big, so bring a rifle with enough power.", "ground": "grass", "feet": "soft", "sight": 170.0, "trees": 0.17, "hills": 15.0,
		"cover": "fallen aspens", "seat": "tree stand", "water": "mountain creek", "herds": {"elk": 4, "mule": 3, "whitetail": 2}, "loud": 0.9,
		"sound": ["amb_aspens"], "life": [["steller", 4], ["nutcracker", 3], ["chickadee", 3], ["raven", 2], ["eagle", 1]]},
	{"name": "Northern lake forest", "about": "Spruce and birch around a wild lake, where loons call. Moose, the biggest deer in the world, and white-tailed deer. Soft moss is quiet to walk on, but you cannot see far.", "ground": "needles", "feet": "wood", "sight": 110.0, "trees": 0.3, "hills": 3.5,
		"cover": "young spruces", "seat": "tree stand", "water": "lake shore", "lapping": true, "herds": {"moose": 4, "whitetail": 5}, "loud": 0.65,
		"sound": ["amb_northwoods"], "life": [["loon", 5], ["bluejay", 3], ["barred", 2], ["chickadee", 2], ["raven", 1]]},
	{"name": "Australian bush", "about": "Dry gum leaves and bark that crackle underfoot, with kookaburras laughing. Sambar, chital, fallow and a few red deer.", "ground": "leaves", "feet": "wood", "sight": 125.0, "trees": 0.24, "hills": 9.0,
		"cover": "wattle bushes", "seat": "high seat", "water": "billabong", "lapping": true, "herds": {"sambar": 3, "chital": 3, "fallow": 2, "red": 1}, "loud": 1.2,
		"sound": ["amb_gumtrees"], "life": [["kookaburra", 4], ["ausmagpie", 3], ["whipbird", 2], ["currawong", 3], ["cockatoo", 2], ["bellbird", 2]]},
]
## tough: how much power it takes. chest: how high off the ground to aim. keen: how sharp its senses are.
const KINDS := {
	"red": {"name": "red deer", "male": "red stag", "female": "red hind", "group": [2, 4], "kg": [115, 230], "her_kg": [75, 125], "points": [4, 17], "tough": 1.3, "chest": 1.0, "keen": 1.05, "voice": "deer_red", "alarm": "deer_red_bark", "speaks": 0.75, "carry": 48.0},
	"fallow": {"name": "fallow deer", "male": "fallow buck", "female": "fallow doe", "group": [2, 4], "kg": [55, 100], "her_kg": [32, 55], "points": [4, 24], "tough": 0.95, "chest": 0.75, "keen": 1.0, "voice": "deer_fallow", "alarm": "deer_snort", "speaks": 0.6, "carry": 30.0},
	"sika": {"name": "sika deer", "male": "sika stag", "female": "sika hind", "group": [2, 3], "kg": [42, 78], "her_kg": [28, 46], "points": [2, 10], "tough": 1.05, "chest": 0.75, "keen": 1.15, "voice": "deer_sika", "alarm": "deer_sika_bark", "speaks": 0.55, "carry": 42.0},
	"roe": {"name": "roe deer", "male": "roebuck", "female": "roe doe", "group": [1, 3], "kg": [17, 31], "her_kg": [15, 27], "points": [2, 7], "tough": 0.6, "chest": 0.55, "keen": 1.0, "voice": "deer_roe", "alarm": "deer_roe_bark", "speaks": 0.2, "carry": 26.0},
	"muntjac": {"name": "muntjac", "male": "muntjac buck", "female": "muntjac doe", "group": [1, 2], "kg": [11, 19], "her_kg": [9, 16], "points": [2, 2], "tough": 0.5, "chest": 0.42, "keen": 0.85, "voice": "deer_muntjac", "alarm": "deer_muntjac", "speaks": 0.4, "carry": 26.0},
	"elk": {"name": "elk", "male": "bull elk", "female": "cow elk", "group": [2, 4], "kg": [230, 440], "her_kg": [190, 290], "points": [4, 16], "tough": 1.7, "chest": 1.25, "keen": 1.05, "voice": "deer_elk", "alarm": "deer_elk_bark", "speaks": 0.75, "carry": 50.0},
	"moose": {"name": "moose", "male": "bull moose", "female": "cow moose", "group": [1, 2], "kg": [340, 640], "her_kg": [280, 430], "points": [4, 30], "tough": 2.0, "chest": 1.5, "keen": 0.85, "voice": "deer_moose", "alarm": "deer_moose_bark", "speaks": 0.6, "carry": 38.0},
	"whitetail": {"name": "white-tailed deer", "male": "white-tailed buck", "female": "white-tailed doe", "group": [1, 3], "kg": [55, 140], "her_kg": [38, 80], "points": [2, 18], "tough": 0.9, "chest": 0.75, "keen": 1.2, "voice": "deer_whitetail", "alarm": "deer_whitetail_bark", "speaks": 0.3, "carry": 26.0},
	"mule": {"name": "mule deer", "male": "mule deer buck", "female": "mule deer doe", "group": [2, 4], "kg": [60, 150], "her_kg": [42, 80], "points": [2, 14], "tough": 1.0, "chest": 0.8, "keen": 1.05, "voice": "deer_mule", "alarm": "deer_snort", "speaks": 0.3, "carry": 26.0},
	"chital": {"name": "chital", "male": "chital stag", "female": "chital hind", "group": [2, 5], "kg": [55, 98], "her_kg": [30, 52], "points": [2, 8], "tough": 0.9, "chest": 0.7, "keen": 1.1, "voice": "deer_chital", "alarm": "deer_chital_bark", "speaks": 0.6, "carry": 34.0},
	"sambar": {"name": "sambar", "male": "sambar stag", "female": "sambar hind", "group": [1, 2], "kg": [160, 310], "her_kg": [110, 210], "points": [2, 8], "tough": 1.55, "chest": 1.0, "keen": 1.2, "voice": "deer_sambar", "alarm": "deer_sambar_bark", "speaks": 0.45, "carry": 38.0},
}
const CALLS := [
	{"kind": "red", "name": "Stag roar, for red deer", "sound": "deer_red"},
	{"kind": "fallow", "name": "Buck groan, for fallow deer", "sound": "deer_fallow"},
	{"kind": "sika", "name": "Stag whistle, for sika deer", "sound": "deer_sika"},
	{"kind": "roe", "name": "Doe squeak, for roe deer", "sound": "call_squeak"},
	{"kind": "muntjac", "name": "Muntjac bark", "sound": "deer_muntjac"},
	{"kind": "elk", "name": "Bugle, for elk", "sound": "deer_elk"},
	{"kind": "moose", "name": "Cow moan, for moose", "sound": "call_moose"},
	{"kind": "whitetail", "name": "Doe bleat, for white-tailed deer", "sound": "deer_whitetail"},
	{"kind": "mule", "name": "Fawn bleat, for mule deer", "sound": "deer_mule"},
	{"kind": "chital", "name": "Stag bellow, for chital", "sound": "deer_chital"},
	{"kind": "sambar", "name": "Sambar honk", "sound": "deer_sambar"},
]
const LENGTHS := [["3 minutes", 3], ["5 minutes", 5], ["10 minutes", 10], ["No time limit. Stay as long as you like", 0]]
const ONLINE_LENGTHS := [["3 minutes", 3], ["5 minutes", 5], ["10 minutes", 10], ["20 minutes", 20], ["30 minutes", 30]]
var half := 300.0                      # the ground is 600 metres across
const SCAN_REACH := 24.0
const DOING := {"feed": "feeding", "walk": "walking", "drink": "drinking", "rest": "lying down", "alert": "standing still, listening", "come": "coming to the call", "run": "running", "prowl": "prowling", "charge": "charging"}
## Where a bullet can hit, as [how far forward, how high], measured from the middle of the chest.
const BODY := {"head": Vector2(0.72, 0.5), "neck": Vector2(0.44, 0.36), "spine": Vector2(-0.05, 0.5), "heart": Vector2(0.16, -0.27), "lungs": Vector2(0.05, 0.06), "liver": Vector2(-0.36, -0.05),
	"stomach": Vector2(-0.58, -0.12), "intestines": Vector2(-0.88, -0.1), "shoulder": Vector2(0.36, 0.0), "front leg": Vector2(0.25, -0.75), "back leg": Vector2(-0.85, -0.55)}
const MARKS := {"head": "head shot", "neck": "neck shot", "spine": "spine shot", "heart": "heart shot", "lungs": "double lung shot", "lung": "single lung shot", "liver": "liver shot",
	"stomach": "stomach shot", "intestines": "shot in the intestines", "shoulder": "shoulder shot", "front leg": "front leg shot", "back leg": "back leg shot"}
## Points for each kind when playing online, before size and shot. The bigger, rarer and warier it is, the more it is worth.
const VALUE := {"moose": 350, "elk": 280, "sambar": 260, "red": 200, "sika": 180, "whitetail": 180, "chital": 160, "mule": 160, "fallow": 130, "roe": 100, "muntjac": 90}
## What a good shot adds, as a share of the rest. Half as much if it took more than one hit.
const SHOT_WORTH := {"head": 0.5, "heart": 0.4, "neck": 0.35, "lungs": 0.3, "spine": 0.25, "lung": 0.15, "liver": 0.05}
const NUMBERS := ["no", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten"]

class Beast extends Rabbits.Rabbit:
	var herd := 0
	var male := false
	var to := Vector3.ZERO         # the end of this walk
	var pace := 0.0
	var foot := 0.0                # distance since the last footfall
	var printed := 0.0             # and since the last footprint
	var seen := false
	var chest := 0.7
	var kg := 0
	var points := 0
	var wound := ""                # "leg" or "gut" while it is hurt but alive
	var hurt_by := 0               # which player wounded it, 1 for the host
	var run := 0.0                 # how far it goes after a killing shot
	var faded := false             # died of its wound, not of a new shot
	var drip := 0.0                # distance since the last blood
	var trail := 0.0               # and since it was hit
	var splashed := -99.0          # when it last ran into water
	var marks: Array = []          # every bullet that hit it: [which player, where]

var herds := {}                        # host only: what each herd is doing
var waters: Array[Vector3] = []
var feeders: Array[Vector3] = []
var seats: Array[Vector3] = []
var tracks: Array = []                 # [where, which way, when, herd, kind, running, how many]
var dying: Array[Dictionary] = []
var closing := 0                      # who has packed up while the other still has animals to tag: 1 the host, 2 the guest
var call_at := 0                       # which call you are using
var blood: Array = []                  # [where, when, which deer, what kind of wound]
var strikes := {}                      # deer you have hit and not found yet: [where it was, its name]
var ended := {}                        # trails that lead to nothing more: found deer, and ones that got better
var biggest := [0, "", 0, ""]          # your heaviest today and what it was, and the same for antlers
var friend_biggest := [0, "", 0, ""]
var points := 0                        # online only
var friend_points := 0
var top := [0, ""]                     # the one worth most, yours and theirs
var friend_top := [0, ""]
var untagged := 0                       # shot but never tagged, so worth nothing online
var friend_untagged := 0
var _friend_waiting := {}              # what your friend has shot and not tagged: which animal, then its points and name
var tasks_won: Array = []              # finished on this trip
var _wounded := {}                     # deer you wounded that are still alive
var _me := 1
var came := 0                          # deer that answered your call
var _calls: Array = []
var _call_wait := 0.0
var _called := {1: [], 2: []}          # when each player last called
var _scan_wait := 0.0
var _walk_to = null                    # where N is taking you
var _tracking := false
var _climbing := 0.0
var _snap := 0.0                       # just after a twig breaks under your foot
var _look := 0.0
var _think_in := 0.0
var _voice_in := 6.0
var _wind_in := 90.0
var _wind_goal := 0.0
var _feeds: Array[float] = []
var _newcomers: Array[float] = []
var _next_herd := 1
var _noticed := {}
var _friend_start := Vector3.ZERO
var _water_sounds: Array = []

func _init() -> void:
	super()
	_click_scale = [14.0, 7.0, 45.0]

func set_up(where: int, how_long: int) -> void:
	place = clampi(where, 0, GROUNDS.size() - 1)
	set_minutes(how_long)
	_calls = _call_book().filter(func(c): return GROUNDS[place]["herds"].has(c["kind"]))

func _place() -> Dictionary:
	return GROUNDS[place]

# What there is to hunt here. The safari has its own animals, calls and records.
func _kinds() -> Dictionary:
	return KINDS

func _call_book() -> Array:
	return CALLS

func _records() -> Dictionary:
	return Config.deer_records

func _tally(n: int) -> String:
	return "%d deer" % n

func _none(more: String) -> String:
	return "No deer " + more

func _feeder() -> String:
	return "feeder"

func _tracks_kept() -> int:
	return 6000

func _take_rifle() -> void:
	gun = DeerRifles.LIST[Config.deer_rifle]
	load_id = Config.deer_load
	shell = DeerRifles.LOADS[load_id]

func _my_rifle() -> int:
	return Config.deer_rifle

func _known_rifle(which: int, with_load: String) -> bool:
	return which >= 0 and which < DeerRifles.LIST.size() and DeerRifles.LOADS.has(with_load)

func _shot_sound(which: int, with_load: String) -> String:
	return DeerRifles.sound(which, with_load)

func _shot_noise(which: int, with_load: String) -> float:
	return DeerRifles.noise(which, with_load)

# ---------------------------------------------------------------- the lie of the land

func _ground_y(p: Vector3) -> float:
	return _place()["hills"] * (sin(p.x * 0.021 + 1.0) * cos(p.z * 0.017) + 0.5 * sin((p.x + p.z) * 0.034))

func _down(p: Vector3) -> Vector3:
	return Vector3(p.x, _ground_y(p), p.z)

func muzzle() -> Vector3:
	return pos + Vector3(0, EYE[stance], 0)

func surface_at(p: Vector3) -> String:
	if not waters.is_empty() and _flat(_nearest_to(waters, p), p) < 5.0:
		return "water"
	return _zone(p)["ground"]

func _surface_name(s: String) -> String:
	return "Water." if s == "water" else ""

static func _flat(a: Vector3, b: Vector3) -> float:
	return Vector2(a.x - b.x, a.z - b.z).length()

static func _nearest_to(list: Array, p: Vector3) -> Vector3:
	var best: Vector3 = list[0]
	for q in list:
		if _flat(q, p) < _flat(best, p):
			best = q
	return best

func _nearest(list: Array) -> Vector3:
	return _nearest_to(list, pos)

## Ridges hide things from each other, and so do trees, more of them the further off it is.
func _clear(eye: Vector3, target: Vector3) -> bool:
	var land := _zone(target)
	if land["hills"] > 4.0 or _zone(eye)["hills"] > 4.0:
		for i in [0.2, 0.4, 0.6, 0.8]:
			var p := eye.lerp(target, i)
			if _ground_y(p) > p.y:
				return false
	var trees: float = land["trees"] * (0.5 if eye.y - _ground_y(eye) > 3.0 else 1.0)
	if trees <= 0.0:
		return true
	var here := Vector2(floorf(target.x / 4.0) + 57.0 * floorf(eye.x / 5.0), floorf(target.z / 4.0) + 31.0 * floorf(eye.z / 5.0))
	var luck := absf(fmod(sin(here.dot(Vector2(12.9898, 78.233))) * 43758.5453, 1.0))
	return luck > trees * clampf(eye.distance_to(target) / land["sight"] * 1.6, 0.0, 1.5)

# ---------------------------------------------------------------- setting out

func _add_water() -> void:
	_scene()

func begin(_start := 0) -> void:
	_me = 2 if online and not Net.host else 1
	if in_charge():
		_lay_out()
		_arrive_at(pos)
	if not online:
		_start_drive()
		return
	Speech.now("%s. Waiting for %s to get there." % [_place()["name"], Net.friend])
	if not Net.host:
		Net.send("ready_up")

func _arrive_at(p: Vector3) -> void:
	pos = _down(p)
	yaw = 0.0
	pitch = -1.0
	dog_pos = Vector3(0, -500, 0)          # the dog stays at home
	for w in waters:
		_water_sounds.append(Sfx.loop_at("lapping" if _place().has("lapping") else "stream", _down(w), 2.0, 9.0))

func _on_friend_ready() -> void:
	if phase != "walk" or not Net.host:
		return
	Net.send("tell", ["land", [wind, PackedVector3Array(waters), PackedVector3Array(feeders), PackedVector3Array(seats), PackedVector3Array(covers), _friend_start, pos]])
	# In small parcels, because there are hundreds of footprints.
	for i in range(0, tracks.size(), 150):
		Net.send("tell", ["tracks", [tracks.slice(i, i + 150)]])
	Net.send("start_drive")
	_start_drive()

func _somewhere(edge := 40.0) -> Vector3:
	return Vector3(randf_range(-half + edge, half - edge), 0, randf_range(-half + edge, half - edge))

## A spot at least this far from everything in the lists.
func _spaced(lists: Array, gap: float, edge := 40.0) -> Vector3:
	var p := _somewhere(edge)
	for i in 80:
		var near := false
		for l in lists:
			near = near or l.any(func(q): return _flat(q, p) < gap)
		if not near:
			return p
		p = _somewhere(edge)
		gap *= 0.985
	return p

func _around(p: Vector3, from: float, to: float) -> Vector3:
	var q := p + Vector3(0, 0, randf_range(from, to)).rotated(Vector3.UP, randf() * TAU)
	return Vector3(clampf(q.x, -half + 6, half - 6), 0, clampf(q.z, -half + 6, half - 6))

func _lay_out() -> void:
	wind = randf() * TAU
	_wind_goal = wind
	for i in 4:
		waters.append(_spaced([waters], 210.0, 60.0))
	for i in 6:
		feeders.append(_spaced([feeders, waters], 135.0, 50.0))
		_feeds.append(randf_range(8.0, 110.0))
	# Seats overlook the feeders and the water, and there are a few more in between.
	for p in feeders + waters:
		seats.append(_around(p, 45.0, 75.0))
	for i in 4:
		seats.append(_spaced([seats], 90.0))
	for i in 26:
		covers.append(_spaced([covers, seats], 55.0, 15.0))
	for kind in _place()["herds"]:
		for i in _place()["herds"][kind]:
			var home := _spaced([herds.values().map(func(h): return h["at"])], 130.0)
			if randf() < 0.5:
				home = _around((feeders + waters).pick_random(), 2.0, 9.0)
			_new_herd(kind, home, true)
	# You each start on the trail of a different herd, well apart.
	var first := _start_near([])
	pos = first
	if online:
		_friend_start = _start_near([first])

## Somewhere a herd walked not long ago, near enough to follow but not close enough to disturb it.
func _start_near(others: Array) -> Vector3:
	var best := Vector3.ZERO
	var score := -INF
	for t in tracks:
		var p: Vector3 = t[0]
		var near := INF
		for h in herds.values():
			near = minf(near, _flat(h["at"], p))
		var s: float = -absf(near - maxf(125.0, _place()["sight"] * 1.15)) + t[2] * 0.03 - _flat(p, Vector3.ZERO) * 0.05
		for o in others:
			s -= maxf(0.0, 330.0 - _flat(o, p)) * 2.0
		if absf(p.x) < half - 15 and absf(p.z) < half - 15 and s > score:
			score = s
			best = p
	return best + Vector3(randf_range(-3, 3), 0, randf_range(-3, 3))

func _start_drive() -> void:
	phase = "drive"
	run_time = 0.0
	time_left = drive_seconds
	if in_charge() and online:
		for b in birds:
			Net.send("tell", ["up", [_facts(b as Beast)]])
	var left := "Stay as long as you like, and press Escape to pack up." if endless() else "You have %d minutes." % roundi(drive_seconds / 60.0)
	var hello := "You and %s start in different places, and may end up after the same deer. Most points wins, and you only get the points once you tag what you shoot. " % Net.friend if online else ""
	var jobs := ""
	if not was_online:
		Tasks.set_off(_mode())
		var n := Tasks.mine(_mode()).size()
		if n > 0:
			jobs = " You have %s here. I reads %s." % [_count(n, "task"), "it" if n == 1 else "them"]
	Speech.now(_welcome(hello, left) + jobs)
	_say_friend_gun()

func _welcome(hello: String, left: String) -> String:
	return hello + "%s. %s %s You have the %s, with %s, loaded. The wind is blowing %s. There are fresh tracks close by. G scans for footprints, and N walks to whatever you last found or asked about. After a hit, G also finds blood. U is the nearest water, O is the nearest feeder, H is the nearest %s, and K uses your deer call." % [
		_place()["name"], _place()["about"], left, gun["name"], shell["name"], _wind_side(), _place()["seat"]]

# ---------------------------------------------------------------- moving about

func _may_go(to: Vector3) -> bool:
	if absf(to.x) > half or absf(to.z) > half:
		_walk_to = null
		_blocked("Deer fence. This is the edge of the ground.", "hedge")
		return false
	return true

func _walk(dt: float) -> void:
	_call_wait -= dt
	_scan_wait -= dt
	if _climbing > 0.0:
		_climbing -= dt
		move_in = Vector2.ZERO
	if stance == SIT and move_in.length() > 0.15:
		_once("down", 4.0, "Press E to climb down.")
		move_in = Vector2.ZERO
	var by_itself: bool = _walk_to != null
	if by_itself and move_in.length() > 0.15:
		_walk_to = null           # you have taken over
		by_itself = false
	if by_itself:
		var d: Vector3 = _walk_to - pos
		var want := rad_to_deg(atan2(d.x, -d.z))
		yaw = wrapf(yaw + clampf(wrapf(want - yaw, -180.0, 180.0), -140.0 * dt, 140.0 * dt), -180.0, 180.0)
		if absf(wrapf(want - yaw, -180.0, 180.0)) < 20.0:
			move_in = Vector2(0, 1)
	var before := pos
	super(dt)
	_snap -= dt
	if _noise > 0.0 and stance == STAND and _zone(pos)["feet"] == "wood" and randf() < dt * (0.12 if running else 0.035):
		Sfx.flat("twig", -4.0, randf_range(-0.2, 0.2), randf_range(0.93, 1.07))
		_snap = 0.4
	if _snap > 0.0:
		_noise = maxf(_noise, 2.6)
	if by_itself:
		move_in = Vector2.ZERO
	var y := _ground_y(pos)
	var climb := y - _ground_y(before)
	if climb > 0.0 and pos != before:
		# Uphill is slower and takes your breath.
		pos = before.lerp(pos, 1.0 / (1.0 + 1.6 * climb / maxf(_flat(pos, before), 0.001)))
		_puff = minf(1.0, _puff + climb * 0.012)
	pos.y = _ground_y(pos)
	if by_itself and _walk_to != null and _flat(_walk_to, pos) < 1.6:
		_walk_to = null
		_arrived()

func _pace_now(fast: bool) -> float:
	return 5.2 if fast else [2.5, 1.2, 0.6, 0.0][stance]

func _loudness(s: String) -> float:
	return 1.3 if s == "water" else _zone(pos)["loud"]

## N sets off by itself to the last thing you asked about, or along the tracks. N again stops.
func go_to_peg() -> void:
	if phase == "walk" or stance == SIT or _climbing > 0.0:
		if stance == SIT:
			Speech.now("Press E to climb down first.")
		return
	if _walk_to != null:
		_walk_to = null
		Speech.now("Stopped.")
		return
	if _asked.is_empty():
		Speech.now("Nowhere to go yet. Press G to scan for tracks, or ask for water, a %s or a seat first." % _feeder())
		return
	if _flat(_asked["pos"], pos) < 1.7:
		_arrived()
		return
	_walk_to = _asked["pos"]
	_tracking = _asked["what"] in ["tracks", "blood trail"]
	Speech.now("%s, %d metres. Press N to stop." % ["Following the " + _asked["what"] if _tracking else _going() + " to the " + _asked["what"], roundi(_flat(_walk_to, pos))])

func _going() -> String:
	return "Walking"

func _arrived() -> void:
	if _tracking or _asked.get("what", "") in ["tracks", "blood trail"] or _asked.has("struck"):
		_scan_wait = 0.0
		scan()
	elif _asked["what"] == _place()["seat"]:
		Speech.now("You are at the %s. Press E to get in." % _place()["seat"])
	else:
		Speech.now("You are at the %s." % _asked["what"])

func set_stance(to: int) -> void:
	if stance == SIT or _climbing > 0.0:
		Speech.now("Press E to climb down first.")
		return
	super(to)

func select_barrel() -> void:
	if stance == SIT:
		set_stance(STAND)
	else:
		super()

func _seat_near(p: Vector3) -> bool:
	return _flat(_nearest_to(seats, p), p) < 3.0

## E gets into a seat and out again, or tags a deer you have shot.
func pick_up() -> void:
	if _climbing > 0.0:
		return
	if stance == SIT:
		stance = STAND
		_hid = false
		_climbing = 1.6
		Sfx.flat("ladder", -5.0)
		Speech.now("You climb down.")
		return
	for d in downs:
		if _flat(d["pos"], pos) < 5.0:
			_find(d)
			downs.erase(d)
			picked += 1
			Sfx.flat("stance", -3.0)
			var how := _tag_text(d)
			if was_online:                 # it still counts if your friend leaves and you carry on
				points += _score(d, top)
				if online:
					Net.send("tell" if Net.host else "ask", ["tagged", [d["id"]]])
			var news := _for_tasks(d)
			Speech.now("You tag the %s.%s%s%s" % [d["label"], " " + how if how != "" else "", " %s more to find." % _tally(downs.size()) if not downs.is_empty() else "", news])
			return
	if _seat_near(pos) and phase == "drive":
		var seat := _nearest(seats)
		if online and friend_posture == SIT and _flat(friend_pos, seat) < 3.0:
			Speech.now("%s is already in there." % Net.friend)
			return
		_walk_to = null
		pos = _down(seat)
		stance = SIT
		_climbing = 2.0
		_hid = true
		Sfx.flat("ladder", -5.0)
		var near := ""
		for pair in [[_zone(pos)["water"], waters], [_feeder(), feeders]]:
			var p := _nearest(pair[1])
			if _flat(p, pos) < 95.0:
				near += " The %s is %s." % [pair[0], _direction(p)]
		Speech.now("You climb into the %s. You are hidden, steady, and can see further.%s Wind %s." % [_place()["seat"], near, _wind_side()])
		return
	if downs.is_empty():
		Speech.now("Nothing here. H finds the nearest %s." % _place()["seat"])
	else:
		send_dog()

func fire(trigger := 0) -> void:
	if _climbing > 0.0:
		return
	if closing > 0 and phase == "drive":
		_once("closed", 3.0, "No more shooting. It is only time to tag now." if closing != _who() else "You have packed up, so no more shooting.")
		return
	if trigger == 0:
		_walk_to = null
	super(trigger)

# ---------------------------------------------------------------- finding deer

func _scent_note(p: Vector3) -> String:
	var d := p - pos
	d.y = 0.0
	return " Your scent is blowing towards it." if d.length() > 8.0 and d.normalized().dot(_downwind()) > 0.75 else ""

func _downwind() -> Vector3:
	return Vector3(sin(wind), 0, -cos(wind))

func find_water() -> void:
	if phase != "walk":
		var p := _nearest(waters)
		_ask(_zone(p)["water"], p, _scent_note(p))

func find_feeder() -> void:
	if phase != "walk":
		var p := _nearest(feeders)
		_ask(_feeder(), p, _scent_note(p))

func find_hide() -> void:
	if phase != "walk":
		if stance == SIT:
			Speech.now("You are in the %s." % _place()["seat"])
			return
		_ask(_place()["seat"], _nearest(seats))

## F is the nearest bush, bank or boulder to hide behind.
func where_is_peg() -> void:
	if phase != "walk":
		if _hid:
			Speech.now("You are hidden.")
			return
		var c := _nearest(covers)
		_ask(_zone(c)["cover"], c, " Kneel or lie down there to hide.")

static func _age_text(age: float) -> String:
	if age < 25.0:
		return "only seconds old"
	if age < 90.0:
		return "about a minute old"
	return "about %d minutes old" % roundi(age / 60.0) if age < 2700.0 else "from hours ago"

## The scanner finds footprints near you, says how fresh they are, and which way they go.
func scan() -> void:
	if phase != "drive":
		return
	if stance == SIT:
		Speech.now("You cannot scan the ground from up here.")
		return
	if _scan_wait > 0.0:
		return
	_scan_wait = 1.0
	if _scan_blood():
		return
	var live := {}             # no use following a herd that has all been shot
	for b in birds:
		live[b.herd] = true
	var newest := {}           # herd: [newest time close by, index]
	for i in tracks.size():
		var t: Array = tracks[i]
		if _flat(t[0], pos) < SCAN_REACH and live.has(t[3]) and (not newest.has(t[3]) or t[2] > newest[t[3]][0]):
			newest[t[3]] = [t[2], i]
	if newest.is_empty():
		Sfx.flat("scan", -8.0, 0.0, 0.8)
		Speech.now("No tracks here. Try near water or a %s." % _feeder())
		return
	var best := -1
	for h in newest:
		if best < 0 or newest[h][0] > newest[best][0]:
			best = h
	# If you are already following one herd, stay with it unless something much fresher crosses.
	var on: int = _asked.get("herd", -1)
	if newest.has(on) and newest[best][0] - newest[on][0] < 60.0:
		best = on
	var at: Array = tracks[newest[best][1]]
	var age: float = run_time - at[2]
	# Where they went from there: the furthest print along the trail within about forty metres.
	var next: Array = at
	var last := true
	var walked := 0.0
	var from: Vector3 = at[0]
	for i in range(newest[best][1] + 1, tracks.size()):
		var t: Array = tracks[i]
		if t[3] != best:
			continue
		walked += _flat(t[0], from)
		from = t[0]
		if walked > 42.0:
			last = false
			break
		next = t
	var fresh := "Fresh" if age < 180.0 else ("Fairly fresh" if age < 480.0 else ("Old" if age < 1500.0 else "Very old"))
	Sfx.flat("scan_fresh" if age < 180.0 else "scan", -6.0)
	var text := "%s %s tracks, %s, %s, %s. " % [fresh, _kinds()[at[4]]["name"], NUMBERS[clampi(at[6], 1, 10)] + (" animals" if at[6] > 1 else " animal"), "running" if at[5] else "walking", _age_text(age)]
	var where: Vector3 = next[0]
	if last and _flat(where, pos) < 9.0:
		var way: float = wrapf(rad_to_deg(next[1]) - yaw, -180.0, 180.0)
		text += "The trail ends here, heading %s. They are very close." % side_name(way) if run_time - next[2] < 40.0 else "The trail stops here."
		where = where + Vector3(sin(next[1]), 0, -cos(next[1])) * 12.0
	else:
		text += "They lead %s." % side_name(_angle_to(where))
	if age > 1500.0:
		text += " Too old to be worth following."
	_asked = {"what": "tracks", "pos": Vector3(clampf(where.x, -half + 3, half - 3), 0, clampf(where.z, -half + 3, half - 3)), "at": -99.0, "herd": best}
	Speech.now(text)

func _angle_to(p: Vector3) -> float:
	var d := p - pos
	return wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)

func next_call() -> void:
	call_at = (call_at + 1) % _calls.size()
	Sfx.flat("menu_move")
	Speech.now("%s." % _calls[call_at]["name"])

## Blow the deer call. Too often, and they stop believing it.
func use_call() -> void:
	if phase != "drive" or _call_wait > 0.0:
		return
	_call_wait = 5.0
	var c: Dictionary = _calls[call_at]
	Sfx.flat(c["sound"], -4.0, 0.0, randf_range(0.97, 1.02))
	if online:
		Net.send("ask", ["call", [_call_book().find(c)]])
	if in_charge():
		_hear_call(pos, c["kind"], 1)

func _hear_call(from: Vector3, kind: String, who: int) -> void:
	var recent: Array = _called[who].filter(func(t): return run_time - t < 45.0)
	recent.append(run_time)
	_called[who] = recent
	var trust: float = [0.0, 1.0, 0.85, 0.45, 0.15][mini(recent.size(), 4)]
	for h in herds.values():
		var far := _flat(h["at"], from)
		if far > 260.0 or h["plan"] in ["flee", "come", "hurt", "charge"]:
			continue
		if not _answers(kind, h["kind"]):
			continue
		var list := _members(h)
		if list.is_empty():
			continue
		var male := list.any(func(b): return b.male)
		if randf() < (0.62 if male else 0.38) * trust * (1.0 - 0.3 * far / 260.0) and list[0].fear < 0.5:
			h["plan"] = "come"
			h["who"] = who
			h["caller"] = from
			# The cunning ones circle round to get the caller's wind first.
			h["goal"] = _inside(from + _downwind().rotated(Vector3.UP, randf_range(-0.4, 0.4)) * 60.0) if randf() < 0.33 else _inside(from + (h["at"] - from).normalized() * randf_range(16.0, 30.0))
			h["until"] = run_time + 150.0
			h["answer"] = run_time + randf_range(1.5, 5.0)
			if who == 1:
				came += 1
			elif online:
				Net.send("tell", ["came", []])
		elif recent.size() >= 4:
			for b in list:
				b.fear += 0.25
		elif far < 160.0:
			_all_stop(h, "alert", randf_range(2.0, 5.0))

func _answers(call_kind: String, herd_kind: String) -> bool:
	return call_kind == herd_kind

func _inside(p: Vector3) -> Vector3:
	return Vector3(clampf(p.x, -half + 8, half - 8), 0, clampf(p.z, -half + 8, half - 8))

# ---------------------------------------------------------------- seeing and shooting

func can_see(b: Bird) -> bool:
	return (b as Beast).seen

func _range(b: Bird) -> float:
	return shell["reach"] * clampf(_punch(b.kind) / _kinds()[b.kind]["tough"], 0.45, 1.05)

## Solid bullets go deep into the thickest animals, but slip straight through thin ones and do less harm.
func _punch(kind: String) -> float:
	var thick: float = _kinds()[kind].get("thick", 0.0)
	if shell.has("solid"):
		return shell["power"] + lerpf(-0.7, 0.45, thick)
	return shell["power"] - 0.3 * thick

## Bigger deer are a bigger mark.
func _tol(b: Bird) -> float:
	return level["tol"] * clampf(pow(75.0 / maxf(b.pos.distance_to(muzzle()), 1.0), 0.75), 0.36, 1.2) * (0.85 + 0.25 * _kinds()[b.kind]["chest"]) * (0.6 if (b as Beast).state == "run" else 1.0)

func _safe_top() -> float:
	return 3.0 + _place()["hills"] * 1.3

func _on_the_move(b: Bird) -> bool:
	return (b as Beast).state == "run"

func _off_the_ground(_b: Bird) -> bool:
	return false

func _friend_in_the_way() -> bool:
	if not online or not friend_pos.distance_to(pos) < 330.0 or friend_pos.distance_to(pos) < 1.0:
		return false
	return absf(_angle_to(friend_pos)) < 6.0

func _eyes(dt: float) -> void:
	_look -= dt
	if _look > 0.0:
		return
	_look = 0.2
	var eye := muzzle()
	var new_ones := {}
	for bird in birds:
		var b := bird as Beast
		b.seen = b.pos.distance_to(eye) < _sight() and _clear(eye, b.pos)
		if b.seen:
			new_ones[b.herd] = new_ones.get(b.herd, []) + [b]
	for h in new_ones:
		if run_time - _noticed.get(h, -99.0) > _notice_gap():
			var list: Array = new_ones[h]
			var b: Beast = list[0]
			if not _noticed.has(h):
				seen += _herd_size(h)
			if b.state != "run":
				_spotted()
			Speech.queue("%s in sight, %s, %s, %d metres." % [_group_text(list), DOING[b.state].get_slice(",", 0), side_name(_angle_to(b.pos)), roundi(_flat(b.pos, pos))])
		_noticed[h] = run_time
	for d in downs:
		if not d["known"] and (_flat(d["pos"], pos) < 12.0 or (d["pos"].distance_to(eye) < minf(_sight(), 45.0) and _clear(eye, d["pos"] + Vector3(0, 0.4, 0)))):
			_walk_to = null
			Speech.queue("You have found it. The %s is lying %s. %s" % [d["label"], _direction(d["pos"]), _find(d)])
	if online and friend_pos.distance_to(eye) < _sight() * 0.9 and _clear(eye, friend_pos + Vector3(0, 1, 0)) and not hidden(friend_pos, friend_posture):
		_once("friend seen", 45.0, "You can see %s, %s." % [Net.friend, _direction(friend_pos)])

## Stop before they notice you.
func _spotted() -> void:
	_walk_to = null

func _herd_size(h: int) -> int:
	return birds.filter(func(b): return b.herd == h).size()

func _notice_gap() -> float:
	return 30.0

func _group_text(list: Array) -> String:
	if list.size() == 1:
		return list[0].label.left(1).to_upper() + list[0].label.substr(1)
	return NUMBERS[clampi(list.size(), 1, 10)].capitalize() + " " + _kinds()[list[0].kind].get("many", _kinds()[list[0].kind]["name"])

static func _first_big(text: String) -> String:
	return text.left(1).to_upper() + text.substr(1)

static func _deer(n: int) -> String:
	return "%d deer" % n

# ---------------------------------------------------------------- hits, wounds and blood

## Where the bullet went decides everything. A steady shot at a deer standing within easy reach nearly always
## kills. The further off centre, the longer the range, the smaller the rifle, or a deer on the move,
## and the more likely it is only wounded.
func _connect(r: Rabbit, far: float, off: float, moving: bool) -> void:
	var b := r as Beast
	var weak := clampf(_kinds()[b.kind]["tough"] * lerpf(0.88, 1.15, _heft(b)) - _punch(b.kind), 0.0, 0.6 + 0.9 * _kinds()[b.kind].get("thick", 0.0))
	var bad := 0.04 + 0.45 * smoothstep(0.35, 1.2, off) + 0.3 * smoothstep(0.65, 1.1, far) + 0.55 * weak + (0.12 if moving else 0.0)
	bad *= [0.6, 1.0, 1.15][Config.difficulty]
	if b.wound != "":
		bad *= 0.35            # already weak, so the next one usually finishes it
	var what := "kill"
	var run := 0.0
	var point := _off_mark + Vector2(randfn(0.0, 1.0), randfn(0.0, 1.0)) * (0.1 + 0.12 * far + (0.08 if moving else 0.0))
	var skull := _view(b).y > -0.6 and point.distance_to(_seen_at("head", _view(b))) < 0.25
	if skull and randf() > 0.6 * weak:
		pass                   # a bullet in the brain drops it on the spot
	elif randf() < bad:
		what = "gut" if randf() < 0.45 else "leg"
	elif randf() > clampf(0.42 + 0.35 * (_punch(b.kind) - _kinds()[b.kind]["tough"]) - bad * 0.4, 0.15, 0.8) and b.wound == "":
		run = randf_range(18.0, 75.0) + 70.0 * bad      # hit well, but it goes some way before it drops
	var place_ := "head" if skull and what == "kill" and run == 0.0 else _part_hit(what, run, point, _view(b), weak)
	if what == "kill" and run == 0.0 and place_ in ["lungs", "lung", "spine"] and _part_hit(what, 1.0, point, _view(b), weak) == "liver" and point.x * signf(_view(b).x) < -0.3:
		place_ = "liver"       # it never drops on the spot from one of those
		run = randf_range(30.0, 90.0)
	if online and not Net.host:
		Net.send("ask", ["hit", [b.id, what, run, place_]])
	else:
		_resolve(b.id, what, run, _me, place_)

## How it stands, seen from here: x is 1 when it is side on facing right and -1 facing left, y is 1 when it faces you.
func _view(b: Beast) -> Vector2:
	var a := atan2(b.ground.x - pos.x, -(b.ground.z - pos.z))
	return Vector2(sin(b.face - a), -cos(b.face - a))

static func _seen_at(part: String, view: Vector2) -> Vector2:
	return Vector2(BODY[part].x * view.x, BODY[part].y)

## The part nearest to where the bullet went, out of those that fit what it did.
static func _part_hit(what: String, run: float, point: Vector2, view: Vector2, weak: float) -> String:
	var parts: Array = {"gut": ["stomach", "intestines"], "leg": ["front leg", "back leg", "shoulder"]}.get(what, ["heart", "lungs", "liver"] if run > 0.0 else ["heart", "lungs", "neck", "spine"])
	if view.y > 0.8:
		parts = parts.filter(func(p): return not p in ["spine", "back leg", "intestines"])
	elif view.y < -0.8:
		parts = parts.filter(func(p): return not p in ["front leg", "shoulder", "heart"])
	var best: String = parts[0]
	for p in parts:
		if point.distance_to(_seen_at(p, view)) < point.distance_to(_seen_at(best, view)):
			best = p
	# From the side a strong bullet goes through both lungs. At an angle, or if it is too weak, only one.
	return "lung" if best == "lungs" and (absf(view.x) < 0.6 or weak > 0.25) else best

## Only whoever runs the deer decides. who is 1 for the host, 2 for the guest.
func _resolve(id: int, what: String, run: float, who: int, place_ := "") -> void:
	var b := _bird(id) as Beast
	if b == null or phase != "drive":
		if who == 2 and online:
			Net.send("refuse")
		return
	if place_ != "":
		b.marks.append([who, place_])
	if what == "kill":
		_finish_off(b, run, who, false)
		return
	var old: Dictionary = herds.get(b.herd, {})
	if b.wound == "":
		# It leaves the others and goes off alone.
		var h := {"id": _next_herd, "kind": b.kind, "at": b.ground, "goal": b.ground, "plan": "hurt", "until": 0.0, "pause": 0.0, "who": 0, "caller": Vector3.ZERO, "answer": INF}
		_next_herd += 1
		herds[h["id"]] = h
		b.herd = h["id"]
		if not old.is_empty():
			if _members(old).is_empty():
				herds.erase(old["id"])
				_newcomers.append(randf_range(50.0, 120.0))
			else:
				_flee(old, pos if who == _me else friend_pos)
	if online:
		Net.send("tell", ["wound", [b.id, what, who, b.herd, b.ground, b.marks]])
	_hurt(b, what, who)
	_make_patient(herds[b.herd], what)
	_limp_off(herds[b.herd], pos if who == _me else friend_pos)

func _finish_off(b: Beast, run: float, who: int, faded: bool) -> void:
	b.run = run
	b.faded = faded
	if online:
		Net.send("tell", ["fell", [b.id, run, faded, b.marks]])
		_settle(b.id, who)
	elif who == _me:
		_kill(b)
	else:
		_drop(b, false)

func _hurt(b: Beast, what: String, who: int) -> void:
	Sfx.at("hit", b.pos, 6.0, 22.0, 0.85, true)
	_quiet(b)
	b.wound = what
	b.hurt_by = who
	b.trail = 0.0
	ended.erase(b.id)
	_spill(b.ground, b.id, what)
	if who == _me:
		_wounded[b.id] = true
		var far: int = _claims.get(b.id, [roundi(_flat(b.pos, pos))])[0]
		_struck(b)
		_shot_note("%s hit, %d metres. %s It is wounded. Follow the blood." % [_group_text([b]), far, "It hunches its back and runs." if what == "gut" else "It stumbles and runs off."])

## Remember where it was standing, so N can take you there to look for blood.
func _struck(b: Beast) -> void:
	strikes[b.id] = [b.ground, b.label]
	_asked = {"what": "place where you hit it", "pos": b.ground, "at": -99.0, "struck": b.id}

func _make_patient(h: Dictionary, what: String) -> void:
	h["plan"] = "hurt"
	h["hurt"] = what
	h["runs"] = h.get("runs", 0)
	h["speed"] = h.get("speed", 4.5)
	h["until"] = run_time + (randf_range(100.0, 200.0) if what == "gut" else randf_range(260.0, 420.0))

## Away from the danger, not so far each time, then it lies down again.
func _limp_off(h: Dictionary, from: Vector3) -> void:
	var list := _members(h)
	if list.is_empty() or _flat(h["goal"], list[0].ground) > 8.0:
		return
	var b: Beast = list[0]
	var away: Vector3 = b.ground - from
	away.y = 0.0
	away = Vector3(0, 0, 1) if away.length() < 1.0 else away.normalized()
	var far := randf_range(80.0, 150.0) * pow(0.72, h["runs"])
	for i in 14:
		h["goal"] = b.ground + away.rotated(Vector3.UP, randf_range(-0.4, 0.4) * (1.0 + i * 0.4)) * far
		if absf(h["goal"].x) < half - 10 and absf(h["goal"].z) < half - 10:
			break
	h["goal"] = _inside(h["goal"])
	h["speed"] = maxf(2.2, (6.5 if h["hurt"] == "gut" else 5.6) * pow(0.82, h["runs"]))
	h["runs"] += 1
	b.fear = 0.3
	_send_to(b, b.ground, 0.0, "run")

## A wounded deer. It lies up when it feels safe, and moves on if it hears, sees or smells you.
func _nurse(h: Dictionary, b: Beast, dt: float) -> void:
	_worry(b, dt)
	if run_time > h["until"]:
		if h["hurt"] == "gut":
			_finish_off(b, 0.0, b.hurt_by, true)
			return
		b.wound = ""             # only a light wound, and it will be all right
		ended[b.id] = "healed"
		if online:
			Net.send("tell", ["healed", [b.id]])
		h.erase("hurt")
		h["plan"] = "browse"
		h["goal"] = b.ground
		h["until"] = run_time + 60.0
		return
	if b.pace > 0.0:
		return
	var left: Vector3 = h["goal"] - b.ground
	left.y = 0.0
	if left.length() > 8.0:
		_send_to(b, b.ground + left.normalized().rotated(Vector3.UP, randf_range(-0.45, 0.45)) * minf(left.length(), randf_range(12.0, 24.0)), h["speed"], "run")
	elif b.state != "rest":
		h["goal"] = b.ground
		_send_to(b, b.ground, 0.0, "rest")
	elif b.fear > 1.0:
		_limp_off(h, b.goal)

func _spill(at: Vector3, id: int, what: String) -> void:
	blood.append([at, run_time, id, what])

## Plenty at first, then less and less.
func _bleed(b: Beast, gone: float) -> void:
	b.drip += gone
	b.trail += gone
	if b.drip > (6.0 if b.wound == "gut" else 4.0) + minf(b.trail * 0.02, 6.0):
		b.drip = 0.0
		_spill(b.ground, b.id, b.wound)

## Blood comes before footprints, if there is any here from a deer that has not been found.
func _scan_blood() -> bool:
	var best := -1
	var on: int = _asked.get("blood", _asked.get("struck", -1))
	for i in blood.size():
		var d: Array = blood[i]
		if ended.get(d[2], "") == "found" or _flat(d[0], pos) > SCAN_REACH:
			continue
		if best < 0 or (d[2] == on and blood[best][2] != on) or (d[1] > blood[best][1] and (d[2] == on or blood[best][2] != on)):
			best = i
	if best < 0:
		return false
	var at: Array = blood[best]
	var id: int = at[2]
	var next: Array = at
	var last := true
	for i in range(best + 1, blood.size()):
		if blood[i][2] != id:
			continue
		next = blood[i]
		if _flat(next[0], pos) > 30.0:
			last = false
			break
	Sfx.flat("scan_fresh", -6.0, 0.0, 0.72)
	var text: String = {"lung": "Bright, frothy blood", "heart": "A lot of bright red blood", "liver": "Thick, deep red blood", "gut": "Dark blood", "leg": "Spots of blood"}[at[3]]
	text += ", %s. " % _age_text(run_time - at[1])
	if _asked.get("blood", -1) != id:
		text += {"lung": "It was hit well, and cannot have gone far. ", "heart": "It was hit well, and cannot have gone far. ", "liver": "It was hit well, and cannot have gone far. ", "gut": "It is badly hurt, and will lie down if you give it time. ", "leg": "A leg wound, so it can still run. "}[at[3]]
	var where: Vector3 = next[0]
	if last and _flat(where, pos) < 9.0:
		if ended.get(id, "") == "healed":
			ended[id] = "found"
			strikes.erase(id)
			Speech.now(text + "The bleeding has stopped here. It was only a light wound, and it has got away.")
			return true
		var b := _bird(id) as Beast
		text += "The trail ends here. "
		if b:
			var side := side_name(_angle_to(b.pos))
			text += "It is very close, %s. Get ready." % side
			where = b.ground
		else:
			for d in downs + dying:
				if d["id"] == id:
					where = d["to"]
					text += "It is lying close by, %s." % side_name(_angle_to(where))
	else:
		text += "It leads %s." % side_name(_angle_to(where))
	_asked = {"what": "blood trail", "pos": Vector3(where.x, 0, where.z), "at": -99.0, "blood": id}
	Speech.now(text)
	return true

## How big it is, from 0 for the smallest of its kind to 1 for the biggest.
func _heft(b: Beast) -> float:
	var kilos: Array = _kinds()[b.kind]["kg"] if b.male else _kinds()[b.kind]["her_kg"]
	return clampf(inverse_lerp(kilos[0], kilos[1], b.kg), 0.0, 1.0)

## What you can tell about it before you shoot. Close up you can count the points.
func _look_over(b: Beast) -> String:
	var how := "very big" if _heft(b) > 0.75 else ("big" if _heft(b) > 0.45 else ("ordinary sized" if _heft(b) > 0.15 else "small"))
	if not b.male:
		return " A %s one." % how if _heft(b) > 0.45 else ""
	if _flat(b.pos, pos) < _sight() * 0.75:
		return " %s one, with %d points." % ["An " + how if how == "ordinary sized" else "A " + how, b.points]
	return " %s one. Too far to count the points." % ["An " + how if how == "ordinary sized" else "A " + how]

func _size_text(d: Dictionary) -> String:
	return "%s, and weighs %d kilos" % ["It has %d antler points" % d["points"] if d["points"] > 0 else "It has no antlers", d["kg"]]

func _best_rack(_kind: String) -> String:
	return "the most points"

func _prize(b: Bird) -> String:
	var d := b as Beast
	if online:
		return "%s, %s%d kilos%s" % [_a(d.label), "%d antler points, " % d.points if d.points > 0 else "", d.kg, _friend_score(d)]
	return "%s, %s%d kilos" % [_a(d.label), "%d points, " % d.points if d.points > 0 else "", d.kg]

func _note_big(list: Array, d: Dictionary) -> void:
	if d["kg"] > list[0]:
		list[0] = d["kg"]
		list[1] = d["label"]
	if d["points"] > list[2]:
		list[2] = d["points"]
		list[3] = d["label"]

## You have got to it, or watched it fall. Now you know how big it is. Says so, with any record.
func _find(d: Dictionary) -> String:
	if d["known"]:
		return ""
	d["known"] = true
	ended[d["id"]] = "found"
	strikes.erase(d["id"])
	_note_big(biggest, d)
	var text := _size_text(d) + "."
	var name: String = _kinds()[d["kind"]]["name"]
	var had: Array = _records().get(d["kind"], [0, 0])
	var heavier: bool = d["kg"] > had[0]
	var antlers: bool = d["points"] > had[1]
	if had[0] == 0:
		text += " Your first %s." % name
	elif heavier and antlers:
		text += " A new record! Your heaviest %s, with %s." % [name, _best_rack(d["kind"])]
	elif heavier:
		text += " A new record! Your heaviest %s." % name
	elif antlers:
		text += " A new record! %s for %s." % [_first_big(_best_rack(d["kind"])), _a(name)]
	if heavier or antlers:
		_records()[d["kind"]] = [maxi(had[0], d["kg"]), maxi(had[1], d["points"])]
		Config.save()
	for one in kill_log:
		if one[0] == d["id"]:
			one[1] = one[1].replace("Not found yet.", text)
	return text

static func _blood_of(marks: Array) -> String:
	var last: String = marks[-1][1] if not marks.is_empty() else ""
	return last if last in ["heart", "liver"] else "lung"

func _mark_name(kind: String, part: String) -> String:
	return "leg shot" if kind == "ostrich" and part.ends_with("leg") else MARKS[part]

## Every bullet that hit it, in order. Only told when you tag it.
func _shot_text(kind: String, marks: Array) -> String:
	if marks.is_empty():
		return ""
	var shared := marks.any(func(m): return m[0] != _me)
	var list := marks.map(func(m): return (Net.friend + "'s " if m[0] != _me else ("your " if shared else "")) + _mark_name(kind, m[1]))
	if list.size() == 1:
		return _first_big(list[0]) + "."
	return "Hit %d times: %s." % [list.size(), ", then ".join(list)]

## What you learn when you tag it, which is then kept with the kill.
func _tag_text(d: Dictionary, tagged := true) -> String:
	var text := _shot_text(d["kind"], d["marks"])
	if was_online:
		text += (" " if text != "" else "") + (_score_text(d) if tagged else "Not tagged, so no points.")
	if d.has("told"):
		return text
	d["told"] = true
	for one in kill_log:
		if one[0] == d["id"] and text != "":
			one[1] += " " + text
	return text

# ---------------------------------------------------------------- points, online

func _mode() -> String:
	return "deer"

func _prices() -> Dictionary:
	return VALUE

## What the horns are called when the points are added up.
func _rack_word(_kind: String) -> String:
	return "antlers"

## What it scores: how rare it is, then up to 60 percent more for its weight and the same for its antlers, horns or tusks,
## against the biggest there are of its kind. Kinds without any get up to 120 percent for weight. Then the shot.
static func _price(k: Dictionary, base: int, kilos: int, rack: int, marks: Array) -> Dictionary:
	var has_rack: bool = k["points"][1] > k["points"][0]
	var weight := clampf(inverse_lerp(minf(k["kg"][0], k["her_kg"][0]), maxf(k["kg"][1], k["her_kg"][1]), kilos), 0.0, 1.0)
	var horns := 0.0
	if has_rack and rack > 0:
		var hers: Array = k.get("her_points", k["points"])
		horns = clampf(inverse_lerp(minf(k["points"][0], hers[0]), maxf(k["points"][1], hers[1]), rack), 0.0, 1.0)
	var out := {"base": base, "weight": _five(base * weight * (0.6 if has_rack else 1.2)), "rack": _five(base * horns * 0.6), "shot": 0}
	if not marks.is_empty():
		out["shot"] = _five((base + out["weight"] + out["rack"]) * SHOT_WORTH.get(marks[-1][1], 0.0) * (1.0 if marks.size() == 1 else 0.5))
	out["all"] = base + out["weight"] + out["rack"] + out["shot"]
	return out

static func _five(n: float) -> int:
	return roundi(n / 5.0) * 5

func _score_of(kind: String, kilos: int, rack: int, marks: Array) -> Dictionary:
	return _price(_kinds()[kind], _prices()[kind], kilos, rack, marks)

func _score_text(d: Dictionary) -> String:
	var w := _score_of(d["kind"], d["kg"], d["points"], d["marks"])
	var parts := ["%d for %s" % [w["base"], _a(_kinds()[d["kind"]]["name"])]]
	for p in [["weight", "its weight"], ["rack", "its " + _rack_word(d["kind"])], ["shot", "the shot"]]:
		if w[p[0]] > 0:
			parts.append("%d for %s" % [w[p[0]], p[1]])
	return "It scores %d: %s." % [w["all"], ", ".join(parts)]

## Told with what your friend shot.
func _friend_score(b: Beast) -> String:
	return "" if b.marks.is_empty() else ", %s, worth %d points when tagged" % [_mark_name(b.kind, b.marks[-1][1]), _score_of(b.kind, b.kg, b.points, b.marks)["all"]]

func _award(b: Bird, who: int) -> void:
	if who > 0 and (who == 1) != Net.host:
		var d := b as Beast
		_friend_waiting[b.id] = {"kind": d.kind, "kg": d.kg, "points": d.points, "marks": d.marks, "label": d.label}
	super(b, who)

## Points are only given for tagging.
func _score(d: Dictionary, best: Array) -> int:
	var n: int = _score_of(d["kind"], d["kg"], d["points"], d["marks"])["all"]
	if n > best[0]:
		best[0] = n
		best[1] = d["label"]
	return n

func _friend_tagged(id: int) -> void:
	if not _friend_waiting.has(id) or phase == "over":
		return
	var d: Dictionary = _friend_waiting[id]
	_friend_waiting.erase(id)
	var n := _score(d, friend_top)
	friend_points += n
	friend_untagged = _friend_waiting.size() if phase == "final" else 0
	Speech.queue("%s has tagged the %s, %d points." % [Net.friend, d["label"], n])
	for one in kill_log:
		if one[0] == id:
			one[1] = one[1].replace("when tagged", "and now tagged")

## So nobody runs out of time with animals still lying there.
func _time_note() -> String:
	var n := _to_tag()
	return " You still have %s to tag, or you get no points for %s." % [_tally(n), "it" if n == 1 else "them"] if was_online and n > 0 else ""

# ---------------------------------------------- packing up, with a friend still to tag

const GRACE := 120.0

func _who() -> int:
	return 1 if in_charge() else 2

## Whoever packs up first gives the other two minutes to tag what they have shot.
func pack_up_both() -> void:
	if phase != "drive":
		return
	if not online:
		_end_drive()
	elif closing == _who():
		Speech.now("You have already packed up. %s is still tagging." % Net.friend)
	elif Net.host:
		_pack(1)
	else:
		Net.send("ask", ["pack_up", []])

## Host only.
func _pack(who: int) -> void:
	if closing == who:
		return
	var waiting := _friend_waiting.size() if who == 1 else _to_tag()
	if closing == 0 and waiting > 0 and time_left > 1.0:
		Net.send("tell", ["closing", [who, waiting]])
		_close(who, waiting)
		return
	if closing == 0:
		if who == 1:
			Net.send("tell", ["packed_up", []])
		else:
			_packer = Net.friend
	_end_drive()

func _close(who: int, waiting: int) -> void:
	closing = who
	if endless():
		drive_seconds = GRACE
	time_left = minf(time_left, GRACE)
	_said["Two minutes of light left."] = _clock
	_said["Five minutes of light left."] = _clock
	var secs := roundi(time_left)
	var long := "two minutes" if secs >= 119 else _count(secs, "second")
	if who == _who():
		Speech.now("You have packed up. %s has %s to tag %s, and then it is over.%s" % [Net.friend, long, _tally(waiting), _time_note()])
	else:
		_packer = Net.friend
		Sfx.flat("horn", -10.0)
		Speech.now("%s has packed up. No more shooting. You have %s to tag %s, or you get no points for %s." % [Net.friend, long, _tally(waiting), "it" if waiting == 1 else "them"])

## It is over as soon as the one who was still tagging has finished.
func _run_drive(dt: float) -> void:
	super(dt)
	if closing > 0 and phase == "drive" and in_charge():
		if (_to_tag() if closing != _who() else _friend_waiting.size()) == 0:
			_end_drive()

func _on_friend_left() -> void:
	var mine := closing == _who()
	super()
	if closing == 0 or phase != "drive":
		return
	if mine:
		_end_drive()             # you had packed up, and nobody is left to wait for
	else:
		closing = 2              # you can still finish tagging

## Yours that are down or falling, and not tagged yet.
func _to_tag() -> int:
	return (downs + dying).filter(func(d): return d["mine"]).size()

func _standing() -> String:
	if points == friend_points:
		return "You are level on %d points each." % points
	return "%s, %d points to %d." % ["You are winning" if points > friend_points else Net.friend + " is winning", maxi(points, friend_points), mini(points, friend_points)]

## For How to play.
static func points_help() -> String:
	return "What each deer is worth online before its size and your shot are added: " + ", ".join(VALUE.keys().map(func(k): return "%s %d" % [KINDS[k]["name"], VALUE[k]])) + "."

# ---------------------------------------------------------------- tasks, alone

func _for_tasks(d: Dictionary) -> String:
	if was_online or d.has("counted"):
		return ""
	d["counted"] = true
	var before := tasks_won.size()
	var news := Tasks.count(_mode(), d, tasks_won)
	if tasks_won.size() > before:
		Sfx.flat("horn", -8.0)
	return news

## I reads the tasks you have here.
func tell_tasks() -> void:
	if was_online:
		Speech.now("Tasks only count when you play by yourself.")
		return
	var list := Tasks.mine(_mode())
	if list.is_empty():
		Speech.now("You have no tasks here. You can choose some under Tasks in the main menu.")
		return
	Speech.now(" ".join(list.map(func(t): return Tasks.describe(t) + " " + Tasks.progress(t))))

func _task_report() -> Array:
	if was_online:
		return []
	return tasks_won.map(func(t): return "Task complete: " + t) + Tasks.mine(_mode()).map(func(t): return "Task: %s %s" % [Tasks.describe(t), "Not done this time. It starts again next time" if t["trip"] else Tasks.progress(t)])

## The deer your friend shot, or one that nobody is here to claim.
func _falls(b: Rabbit) -> void:
	_go_down(b as Beast, false)

func _go_down(b: Beast, mine: bool) -> void:
	b.shot = true
	if not b.faded:
		Sfx.at("hit", b.pos, 6.0, 22.0, 0.75, true)
	_quiet(b)
	birds.erase(b)
	_wounded.erase(b.id)
	var way := Vector3(sin(b.id * 2.4), 0, cos(b.id * 2.4))
	var d := {"pos": b.ground, "to": _down(_inside(b.ground + way * b.run)), "label": b.label, "mine": mine, "foot": 0.0, "id": b.id, "kind": b.kind, "kg": b.kg, "points": b.points, "known": false, "drip": 0.0, "stayed": b.run <= 0.0 and not b.faded, "faded": b.faded, "marks": b.marks, "blood": _blood_of(b.marks), "when": run_time, "far": _claims.get(b.id, [0])[0], "moving": _claims.get(b.id, [0, false])[1]}
	dying.append(d)
	if b.run > 0.0:
		_spill(b.ground, b.id, d["blood"])
	if not mine:
		strikes.erase(b.id)
		ended[b.id] = "found"           # not yours to look for
		if online:
			_note_big(friend_biggest, d)
	if in_charge():
		var h: Dictionary = herds.get(b.herd, {})
		if _herd_size(b.herd) == 0:
			herds.erase(b.herd)
			if not h.has("hurt"):
				_newcomers.append(randf_range(50.0, 120.0))
		elif not h.is_empty():
			_flee(h, pos if mine else friend_pos)

func _bag(r: Rabbit, far: int, flying: bool) -> void:
	var b := r as Beast
	hits += 1
	drive_hits += 1
	by_kind[b.label] = by_kind.get(b.label, 0) + 1
	if b.faded:
		Speech.queue("The %s you wounded has died. Follow the blood to find it." % b.label)
		_log_kill(b.id, "The %s you wounded has died. Not found yet." % b.label)
		_go_down(b, true)
		return
	furthest = maxi(furthest, far)
	_log_kill(b.id, "You shot %s, %d metres%s. %s Not found yet." % [_a(b.label), far, ", on the run" if flying else "", "It leapt forward and ran." if b.run > 0.0 else "It dropped where it stood."])
	if flying:
		hopping += 1
	if b.run > 0.0:
		_struck(b)
	_go_down(b, true)
	Speech.queue("%s hit, %d metres%s. %s" % [_group_text([b]), far, ", on the run" if flying else "", "It leaps forward and runs." if b.run > 0.0 else "It drops where it stood."])

func _thud(_kind: String) -> float:
	return 1.0

func _fall(dt: float) -> void:
	for d in dying.duplicate():
		var before: Vector3 = d["pos"]
		d["pos"] = _down(Vector3(before.x, 0, before.z).move_toward(Vector3(d["to"].x, 0, d["to"].z), 9.0 * dt))
		var gone := _flat(before, d["pos"])
		d["foot"] += gone
		d["drip"] += gone
		if d["foot"] > 2.0:
			d["foot"] = 0.0
			Sfx.at("deer_run_" + _zone(d["pos"])["feet"], d["pos"], 2.0, 16.0)
		if d["drip"] > 3.5:
			d["drip"] = 0.0
			_spill(d["pos"], d["id"], d["blood"])
		if _flat(d["pos"], d["to"]) < 0.05:
			dying.erase(d)
			Sfx.at("deer_fall", d["pos"], 5.0, 18.0, _thud(d["kind"]))
			if not d["mine"]:
				continue
			downs.append(d)
			var eye := muzzle()
			if d["stayed"] or (d["pos"].distance_to(eye) < _sight() and _clear(eye, d["pos"] + Vector3(0, 0.6, 0))):
				Speech.queue("It is down, %s. %s" % [_direction(d["pos"]), _find(d)])
				if _asked.get("struck", -1) == d["id"]:
					_asked = {"what": d["label"], "pos": d["pos"], "at": -99.0}
			elif strikes.has(d["id"]) and not d["faded"]:
				Speech.queue("It has gone out of sight. Press N to walk to where you hit it, and follow the blood.")

## Q is the nearest deer you have shot. If you have not found it yet, it is the place where you hit it.
func send_dog() -> void:
	var best := {}
	for d in downs:
		if d["known"]:
			var one := {"what": d["label"], "pos": d["pos"], "more": " Walk there and press E to tag it."}
			if best.is_empty() or _flat(one["pos"], pos) < _flat(best["pos"], pos):
				best = one
	if best.is_empty():
		for id in strikes:
			if best.is_empty() or _flat(strikes[id][0], pos) < _flat(best["pos"], pos):
				best = {"what": "place where you hit the " + strikes[id][1], "pos": strikes[id][0], "more": " Press N to walk there, and G to find the blood.", "struck": id}
	if best.is_empty():
		Speech.now("You have " + _none("lying.").left(1).to_lower() + _none("lying.").substr(1) if dying.is_empty() else "Wait for it to go down.")
		return
	_ask(best["what"], best["pos"], best["more"])
	if best.has("struck"):
		_asked["struck"] = best["struck"]

func _dog(_dt: float) -> void:
	pass

func _shot_heard(loud: float, at: Vector3) -> void:
	if not in_charge():
		return
	for h in herds.values():
		var far := _flat(h["at"], at)
		if far < loud * 0.55 or (far < loud and randf() < 1.5 - 1.3 * far / loud):
			_flee(h, at)
		elif far < loud * 1.7:
			_all_stop(h, "alert", randf_range(4.0, 9.0))
			for b in _members(h):
				b.fear = minf(0.9, b.fear + 0.3)

# ---------------------------------------------------------------- the deer

## Number i of a herd of n: whether it is male, its weight, and its antlers. Most are ordinary. A really big one is
## rare, and carries the most antler.
static func born(k: Dictionary, kind: String, i: int, n: int) -> Array:
	var male := i == 0 and randf() < 0.75 or (kind in ["roe", "muntjac"] and i == 0 and n == 1 and randf() < 0.5)
	var grand := pow(randf(), 2.0)
	var kilos: Array = k["kg"] if male else k["her_kg"]
	var kg := roundi(clampf(lerpf(kilos[0], kilos[1], grand) * randf_range(0.95, 1.05), kilos[0] * 0.95, kilos[1] * 1.05))
	if not male and not k.has("her_points"):
		return [male, kg, 0]
	var rack: Array = k["points"] if male else k["her_points"]
	return [male, kg, clampi(roundi(lerpf(rack[0], rack[1], grand * 0.85 + randf() * 0.15)), rack[0], rack[1])]

func _new_herd(kind: String, at: Vector3, with_past: bool) -> void:
	var k: Dictionary = _kinds()[kind]
	var h := {"id": _next_herd, "kind": kind, "at": at, "goal": at, "plan": "browse", "until": randf_range(10.0, 110.0), "pause": 0.0, "who": 0, "caller": Vector3.ZERO, "answer": INF}
	_next_herd += 1
	herds[h["id"]] = h
	if with_past:
		h["plan"] = "drink" if _flat(_nearest_to(waters, at), at) < 14.0 else ("feeder" if _flat(_nearest_to(feeders, at), at) < 14.0 else "browse")
	var n := randi_range(k["group"][0], k["group"][1])
	if with_past:
		_history(h, n)
	for i in n:
		var b := Beast.new()
		b.kind = kind
		b.herd = h["id"]
		b.id = _next_id
		_next_id += 1
		var made := born(k, kind, i, n)
		b.male = made[0]
		b.label = k["male"] if b.male else k["female"]
		b.kg = made[1]
		b.points = made[2]
		b.ground = _down(_around(at, 0.0, 3.0 + 2.0 * i))
		b.to = b.ground
		b.state = "walk"
		_add_beast(b)
		if online and phase == "drive":
			Net.send("tell", ["up", [_facts(b)]])

func _facts(b: Beast) -> Array:
	return [b.id, b.kind, b.herd, b.male, b.ground, b.to, b.pace, b.state, b.kg, b.points]

func _add_beast(b: Beast) -> void:
	b.chest = _kinds()[b.kind]["chest"]
	b.pos = b.ground + Vector3(0, b.chest, 0)
	b.told = b.state
	birds.append(b)

## Footprints from before you arrived, leading up to where the herd is now.
func _history(h: Dictionary, n: int) -> void:
	var p: Vector3 = h["at"]
	var when := run_time - randf_range(1.0, 25.0)
	var back := []
	for leg in randi_range(3, 5):
		var other: Vector3 = _somewhere() if randf() < 0.45 else _around((feeders + waters).pick_random(), 2.0, 8.0)
		if _flat(other, p) > 240.0:
			other = p + (other - p).normalized() * 240.0
		var bend := randf() * TAU
		var total := _flat(other, p)
		var from := p
		var done := 0.0
		while done < total:
			done += 6.0
			var q := from.lerp(other, minf(done / total, 1.0)) + Vector3(sin(bend + done * 0.04), 0, cos(bend + done * 0.05)) * 5.0 * sin(PI * minf(done / total, 1.0))
			when -= 6.0 / 1.2
			back.append([_down(_inside(q)), atan2(p.x - q.x, -(p.z - q.z)), when, h["id"], h["kind"], false, n])
			p = q
		when -= randf_range(40.0, 240.0)
	back.reverse()
	tracks.append_array(back)

func _members(h: Dictionary) -> Array:
	return birds.filter(func(b): return b.herd == h["id"])

## Host only: this deer now goes somewhere, or stops where it is.
func _send_to(b: Beast, to: Vector3, pace: float, what: String) -> void:
	b.to = _down(_inside(to))
	b.pace = pace
	b.state = what
	b.told = what
	if b.ground.distance_to(b.to) > 0.3 and pace > 0.0:
		b.face = atan2(b.to.x - b.ground.x, -(b.to.z - b.ground.z))
	if online:
		Net.send("tell", ["leg", [b.id, b.ground, b.to, pace, what, b.face]])

func _all_stop(h: Dictionary, what: String, seconds: float) -> void:
	h["pause"] = maxf(h["pause"], seconds)
	for b in _members(h):
		if b.state != what and b.state != "run":
			_send_to(b, b.ground, 0.0, what)

func _flee(h: Dictionary, from: Vector3) -> void:
	if h.has("hurt"):
		_limp_off(h, from)
		return
	if h["plan"] == "flee":
		h["until"] = maxf(h["until"], run_time + 6.0)
		return
	var away: Vector3 = h["at"] - from
	away.y = 0.0
	away = Vector3(0, 0, 1).rotated(Vector3.UP, randf() * TAU) if away.length() < 1.0 else away.normalized()
	var goal := Vector3.ZERO
	for i in 12:
		goal = h["at"] + away.rotated(Vector3.UP, randf_range(-0.5, 0.5) * (1.0 + i * 0.35)) * randf_range(130.0, 210.0)
		if absf(goal.x) < half - 10 and absf(goal.z) < half - 10:
			break
	h["goal"] = _inside(goal)
	h["plan"] = "flee"
	h["until"] = run_time + 40.0
	h["pause"] = 0.0
	var list := _members(h)
	if not list.is_empty():
		_tell_sound("alarm", list[0])
	for b in list:
		b.fear = 1.2
		_send_to(b, b.ground, 0.0, "run")
	_tell_crash(h["at"])

func _tell_sound(what: String, b: Beast) -> void:
	if online:
		Net.send("tell", [what, [b.id]])
	_beast_sound(what, b)

func _beast_sound(what: String, b: Beast) -> void:
	var k: Dictionary = _kinds()[b.kind]
	var s = k["alarm" if what == "alarm" else "voice"]
	Sfx.at(s.pick_random() if s is Array else s, b.pos + Vector3(0, 0.5, 0), 0.0, k["carry"], randf_range(0.95, 1.04), true)

func _tell_crash(at: Vector3) -> void:
	if online:
		Net.send("tell", ["crash", [at]])
	_crash(at)

func _crash(at: Vector3) -> void:
	if _zone(at)["feet"] == "wood":
		Sfx.at("deer_crash", at, 3.0, 20.0, randf_range(0.93, 1.05))

func _fly(dt: float) -> void:
	if in_charge() and phase == "drive":
		_think_in -= dt
		if _think_in <= 0.0:
			_think_in = 0.25
			_people = [{"pos": pos, "low": stance, "noise": _noise, "hid": hidden(pos, stance)}]
			if online:
				_people.append({"pos": friend_pos, "low": friend_posture, "noise": friend_noise, "hid": hidden(friend_pos, friend_posture)})
			for h in herds.values():
				_ponder(h, 0.25)
	for bird in birds:
		_stride(bird as Beast, dt)
	_eyes(dt)

func _stride(b: Beast, dt: float) -> void:
	var before := b.ground
	if b.pace > 0.0:
		var flat := Vector3(b.ground.x, 0, b.ground.z).move_toward(Vector3(b.to.x, 0, b.to.z), b.pace * dt)
		b.ground = _down(flat)
		b.vel = (b.ground - before) / dt
		var gone := _flat(b.ground, before)
		if gone < b.pace * dt * 0.5:
			b.pace = 0.0
			b.vel = Vector3.ZERO
		b.foot += gone
		b.printed += gone
		if b.wound != "":
			_bleed(b, gone)
		var fast := b.pace > 4.0
		if b.foot > (2.4 if fast else 0.8):
			b.foot = 0.0
			var far := b.ground.distance_to(pos)
			if far < (150.0 if fast else 75.0):
				_footfall(b, fast)
		if b.printed > 6.0:
			b.printed = 0.0
			tracks.append([b.ground, b.face, run_time, b.herd, b.kind, fast, _herd_size(b.herd)])
			if tracks.size() > _tracks_kept():
				tracks = tracks.slice(_tracks_kept() / 4)
	else:
		b.vel = Vector3.ZERO
	b.pos = b.ground + Vector3(0, b.chest * (0.5 if b.state == "rest" else 1.0), 0)
	if b.eat:
		b.eat.pos = b.pos

func _footfall(b: Beast, fast: bool) -> void:
	Sfx.at(("deer_run_" if fast else "deer_step_") + _zone(b.ground)["feet"], b.ground, 3.0 if fast else 0.0, 18.0 if fast else 13.0, randf_range(0.92, 1.08) * (1.12 if b.chest < 0.6 else (0.86 if b.chest > 1.2 else 1.0)))

## How worried one deer is by what it hears, sees and smells.
func _worry(r: Rabbit, dt: float) -> void:
	var b := r as Beast
	var danger := 0.0
	var worst := Vector3.ZERO
	for who in _people:
		var d: Vector3 = b.pos - who["pos"]
		d.y = 0.0
		var far := maxf(d.length(), 1.0)
		var this: float = 18.0 * who["noise"] / far
		var eye: Vector3 = who["pos"] + Vector3(0, EYE[who["low"]], 0)
		if far < _zone(b.pos)["sight"] and _clear(eye, b.pos):
			# It sees far less behind it, and a head down feeding is easier to approach.
			var ahead := cos(wrapf(atan2(-d.x, d.z) - b.face, -PI, PI))
			this += 28.0 * QUIET[who["low"]] * (1.0 if who["noise"] > 0.0 else 0.16) * (0.25 if who["hid"] else 1.0) * (0.35 if ahead < -0.4 else 1.0) * (0.7 if b.state in ["feed", "drink"] else 1.0) / far
		var reach: float = 75.0 if who["low"] == SIT else 145.0
		if far < reach and d.normalized().dot(_downwind()) > 0.84:
			this += 0.5 + 0.9 * (1.0 - far / reach)          # it has your scent
		if this > danger:
			danger = this
			worst = who["pos"]
	danger *= _tune["wary"] * _kinds()[b.kind]["keen"]
	if danger > 0.5:
		b.fear += (danger - 0.35) * 0.42 * dt
		if b.fear > 0.45 and b.state != "run":
			b.face = atan2(worst.x - b.ground.x, -(worst.z - b.ground.z))
			b.goal = worst
	else:
		b.fear = maxf(0.0, b.fear - 0.07 * dt)

## What a whole herd does next.
func _ponder(h: Dictionary, dt: float) -> void:
	var list := _members(h)
	if list.is_empty():
		return
	var lead: Beast = list[0]
	h["at"] = lead.ground
	if h.has("hurt"):
		_nurse(h, lead, dt)
		return
	var scared: Beast = null
	for b in list:
		_worry(b, dt)
		if scared == null or b.fear > scared.fear:
			scared = b
	if run_time > h["answer"]:
		h["answer"] = INF
		_tell_sound("voice", lead)
	if h["plan"] == "flee":
		_run_on(h, list, lead)
		return
	if scared.fear > 1.0:
		_flee(h, scared.goal)
		return
	if scared.fear > 0.45:
		if h["pause"] <= 0.0 and scared.state != "alert":
			_tell_stamp(scared)
		_all_stop(h, "alert", 2.5)
		h["pause"] = maxf(h["pause"], 1.5)
		return
	h["pause"] -= dt
	if h["pause"] > 0.0:
		return
	if h["plan"] == "travel" or h["plan"] == "come":
		_travel(h, list, lead)
		return
	# Settled somewhere: feeding, drinking or lying up.
	if run_time > h["until"]:
		_set_off(h)
		return
	var what: String = {"browse": _idle(h["kind"]), "feeder": _idle(h["kind"]), "drink": "drink", "rest": "rest", "look": "alert"}[h["plan"]]
	for b in list:
		if b.pace > 0.0:
			continue
		if b.state != what:
			_send_to(b, b.ground, 0.0, what)
		elif what in ["feed", "prowl"] and randf() < dt * 0.13:
			b.goal = h["goal"]
			_send_to(b, _around(h["goal"], 0.0, 7.0 if h["plan"] == "feeder" else 14.0), randf_range(0.7, 1.0), what)

## What it does when it has settled somewhere.
func _idle(_kind: String) -> String:
	return "feed"

func _travel(h: Dictionary, list: Array, lead: Beast) -> void:
	var left := _flat(h["goal"], lead.ground)
	if left < 7.0 or run_time > h["until"]:
		if h["plan"] == "come":
			if _flat(h["caller"], lead.ground) > 45.0 and run_time < h["until"]:
				h["goal"] = _inside(h["caller"] + (lead.ground - h["caller"]).normalized() * randf_range(16.0, 28.0))
				_all_stop(h, "alert", randf_range(2.0, 5.0))
				return
			h["plan"] = "look"            # it stands and looks for whoever called
			h["until"] = run_time + randf_range(12.0, 25.0)
			if randf() < 0.6:
				_tell_sound("voice", lead)
			return
		h["plan"] = h.get("then", "browse")
		h["until"] = run_time + {"drink": randf_range(35.0, 80.0), "feeder": randf_range(70.0, 160.0), "rest": randf_range(80.0, 200.0)}.get(h["plan"], randf_range(60.0, 150.0))
		return
	var what := "come" if h["plan"] == "come" else "walk"
	var pace := 2.2 if what == "come" else 1.5
	if lead.pace <= 0.0:
		if randf() < 0.22:
			_all_stop(h, "alert" if randf() < 0.4 else _idle(h["kind"]), randf_range(1.5, 5.0))    # stop, look, move on
			return
		var way: Vector3 = (h["goal"] - lead.ground)
		way.y = 0.0
		var hop := minf(left, randf_range(12.0, 28.0))
		_send_to(lead, lead.ground + way.normalized().rotated(Vector3.UP, randf_range(-0.35, 0.35) if left > 25.0 else 0.0) * hop, pace, what)
	for i in range(1, list.size()):
		var b: Beast = list[i]
		if b.pace <= 0.0 and _flat(b.ground, lead.ground) > 3.0 + 2.0 * i:
			_send_to(b, _around(lead.to, 1.5, 2.0 + 1.8 * i), pace * 1.12, what)

func _set_off(h: Dictionary) -> void:
	var at: Vector3 = h["at"]
	var options := []
	for p in waters:
		options.append([p, "drink", 5.0])
	for p in feeders:
		options.append([p, "feeder", 3.0])
	for i in 3:
		options.append([_around(at, 50.0, 150.0), "browse", 1.6])
	options.append([_nearest_to(covers, _around(at, 40.0, 130.0)), "rest", 1.2])
	var total := 0.0
	for o in options:
		var far := _flat(o[0], at)
		o.append(0.0 if far < 25.0 or far > 250.0 else o[2] * pow(1.0 - far / 260.0, 1.5))
		total += o[3]
	var r := randf() * total
	for o in options:
		r -= o[3]
		if r <= 0.0 and o[3] > 0.0:
			_head_for(h, o[0], o[1])
			return
	_head_for(h, _around(at, 30.0, 80.0), "browse")

func _head_for(h: Dictionary, p: Vector3, then: String) -> void:
	h["goal"] = _inside(p)
	h["then"] = then
	h["plan"] = "travel"
	h["until"] = run_time + 320.0

func _run_on(h: Dictionary, list: Array, lead: Beast) -> void:
	if _flat(h["goal"], lead.ground) < 12.0 or run_time > h["until"]:
		h["plan"] = "look"
		h["goal"] = lead.ground
		h["until"] = run_time + randf_range(9.0, 20.0)
		for b in list:
			b.fear = 0.35
			_send_to(b, b.to if _flat(b.to, b.ground) < 8.0 else b.ground, 1.2, "alert")
		return
	for i in list.size():
		var b: Beast = list[i]
		if b.pace <= 0.0:
			var way: Vector3 = h["goal"] - b.ground
			way.y = 0.0
			_send_to(b, b.ground + way.normalized().rotated(Vector3.UP, randf_range(-0.3, 0.3)) * minf(way.length() + 0.5, randf_range(16.0, 34.0)), randf_range(8.5, 10.5) * lerpf(0.75, 1.0, (level["speed"] - 0.62) / 0.38) * _kinds()[b.kind].get("fast", 1.0), "run")

func _tell_stamp(b: Beast) -> void:
	if online:
		Net.send("tell", ["stamp", [b.ground]])
	_stamp(b.ground)

func _stamp(at: Vector3) -> void:
	Sfx.at("rabbit_thump" if randf() < 0.6 else "deer_snort", at, 2.0, 20.0, randf_range(0.75, 0.9))

func _countryside(dt: float) -> void:
	super(dt)
	var turn := wrapf(_wind_goal - wind, -PI, PI)
	if absf(turn) > 0.001:
		wind = wrapf(wind + clampf(turn, -0.05 * dt, 0.05 * dt), 0.0, TAU)
		if absf(wrapf(_wind_goal - wind, -PI, PI)) <= 0.001:
			wind = _wind_goal
			if phase == "drive":
				Speech.queue("The wind has changed. It is blowing %s." % _wind_side())
	if phase != "drive" or not in_charge():
		return
	_wind_in -= dt
	if _wind_in <= 0.0:
		_wind_in = randf_range(80.0, 170.0)
		_wind_goal = wrapf(wind + randf_range(0.4, 1.1) * [-1.0, 1.0].pick_random(), 0.0, TAU)
		if online:
			Net.send("tell", ["wind", [_wind_goal]])
	# Stags and bucks give voice now and then, some much more than others.
	_voice_in -= dt
	if _voice_in <= 0.0:
		_voice_in = randf_range(6.0, 20.0)
		var males := birds.filter(func(b): return b.male and b.wound == "" and b.state != "run" and b.fear < 0.4)
		if not males.is_empty():
			var b: Beast = males.pick_random()
			if randf() < _kinds()[b.kind]["speaks"]:
				_tell_sound("voice", b)
	for i in _feeds.size():
		_feeds[i] -= dt
		if _feeds[i] <= 0.0:
			_feeds[i] = randf_range(75.0, 140.0)
			if online:
				Net.send("tell", ["feed", [i]])
			_feeder_runs(i)
			for h in herds.values():
				if h["plan"] in ["browse", "rest", "travel"] and _flat(h["at"], feeders[i]) < 240.0 and randf() < 0.6:
					_head_for(h, feeders[i], "feeder")
	for i in range(_newcomers.size() - 1, -1, -1):
		_newcomers[i] -= dt
		if _newcomers[i] <= 0.0:
			_newcomers.remove_at(i)
			_walk_in()

## The feeder throws out a little corn by itself, and the deer know that sound.
func _feeder_runs(i: int) -> void:
	Sfx.at("feeder", _down(feeders[i]) + Vector3(0, 1.5, 0), 4.0, 26.0, randf_range(0.97, 1.03))

## Another herd wanders in from the next ground.
func _walk_in() -> void:
	var kinds: Dictionary = _place()["herds"]
	var bag := []
	for k in kinds:
		for i in kinds[k]:
			bag.append(k)
	var p := _somewhere()
	for i in 20:
		p = _somewhere()
		if randf() < 0.5:
			p.x = signf(p.x) * (half - 10)
		else:
			p.z = signf(p.z) * (half - 10)
		if _flat(p, pos) > 120.0 and (not online or _flat(p, friend_pos) > 120.0):
			break
	_new_herd(bag.pick_random(), p, false)
	_set_off(herds[_next_herd - 1])

## The nearest few that are feeding or drinking can be heard at it.
func _nearest_eating() -> void:
	var near := birds.duplicate()
	near.sort_custom(func(a, b): return a.pos.distance_squared_to(pos) < b.pos.distance_squared_to(pos))
	for i in near.size():
		var b := near[i] as Beast
		var on := i < 4 and b.state in ["feed", "drink"] and b.pace <= 0.0 and b.pos.distance_to(pos) < 70.0
		if on and b.eat == null:
			b.eat = Sfx.loop_at("deer_drink" if b.state == "drink" else "deer_eat", b.pos, 3.0, 13.0, randf_range(0.94, 1.06))
		elif not on and b.eat:
			_quiet(b)

func _warrens(_dt: float) -> void:
	pass

func _calm() -> void:
	pass

# ---------------------------------------------------------------- with a friend

func _on_told(what: String, args: Array) -> void:
	if what == "tagged":                 # may arrive just after the end
		_friend_tagged(args[0])
		return
	if phase == "walk":
		match what:
			"land":
				wind = args[0]
				_wind_goal = wind
				waters.assign(Array(args[1]))
				feeders.assign(Array(args[2]))
				seats.assign(Array(args[3]))
				covers.assign(Array(args[4]))
				_arrive_at(args[5])
				friend_pos = args[6]
			"tracks": tracks.append_array(args[0])
		return
	if phase != "drive":
		return
	match what:
		"up":
			var f: Array = args[0]
			if not _kinds().has(f[1]):
				return
			var b := Beast.new()
			b.id = f[0]
			b.kind = f[1]
			b.herd = f[2]
			b.male = f[3]
			b.ground = f[4]
			b.to = f[5]
			b.pace = f[6]
			b.state = f[7]
			b.kg = f[8]
			b.points = f[9]
			b.label = _kinds()[b.kind]["male" if b.male else "female"]
			_add_beast(b)
		"leg":
			var b := _bird(args[0]) as Beast
			if b:
				b.ground = args[1]
				b.to = args[2]
				b.pace = args[3]
				if b.state != args[4]:
					_quiet(b)
				b.state = args[4]
				b.face = args[5]
		"voice", "alarm":
			var b := _bird(args[0]) as Beast
			if b:
				_beast_sound(what, b)
		"stamp": _stamp(args[0])
		"crash": _crash(args[0])
		"wind": _wind_goal = args[0]
		"feed":
			if args[0] >= 0 and args[0] < feeders.size():
				_feeder_runs(args[0])
		"came": came += 1
		"packed_up": _packer = Net.friend
		"closing": _close(args[0], args[1])
		"fell":
			var b := _bird(args[0]) as Beast
			if b:
				b.run = args[1]
				b.faded = args[2]
				b.marks = args[3]
		"wound":
			var b := _bird(args[0]) as Beast
			if b:
				b.ground = args[4]
				b.herd = args[3]
				b.marks = args[5]
				_hurt(b, args[1], args[2])
		"healed":
			var b := _bird(args[0]) as Beast
			if b:
				b.wound = ""
				ended[b.id] = "healed"

func _on_asked(what: String, args: Array) -> void:
	if what == "call":
		# It sounds just like a deer, because that is the idea.
		if phase == "drive" and args[0] >= 0 and args[0] < _call_book().size():
			var c: Dictionary = _call_book()[args[0]]
			Sfx.at(c["sound"], friend_pos + Vector3(0, 1.2, 0), 0.0, c.get("carry", 0.0) if c.has("carry") else _kinds()[c["kind"]]["carry"], randf_range(0.97, 1.02), true)
			if Net.host:
				_hear_call(friend_pos, c["kind"], 2)
	elif what == "pack_up":
		if Net.host and phase == "drive":
			_pack(2)
	elif what == "tagged":
		_friend_tagged(args[0])
	elif what == "hit":
		if Net.host and phase == "drive":
			_resolve(args[0], args[1], args[2], 2, args[3] if BODY.has(args[3]) or args[3] == "lung" else "")
	else:
		super(what, args)

## The friend has gone, so this computer takes on the deer where they stand.
func _take_over() -> void:
	if waters.is_empty():
		_lay_out()
		_arrive_at(pos)
	if phase == "walk":
		_start_drive()
		return
	while _feeds.size() < feeders.size():
		_feeds.append(randf_range(10.0, 90.0))
	for b in birds:
		_next_herd = maxi(_next_herd, b.herd + 1)
		if not herds.has(b.herd):
			herds[b.herd] = {"id": b.herd, "kind": b.kind, "at": b.ground, "goal": b.ground, "plan": "browse", "until": run_time + randf_range(5.0, 40.0), "pause": 0.0, "who": 0, "caller": Vector3.ZERO, "answer": INF}
			if b.wound != "":
				_make_patient(herds[b.herd], b.wound)

# ---------------------------------------------------------------- finishing and help

func _end_drive() -> void:
	if online and in_charge():
		Net.send("end_drive", [drive_hits, drive_shots, friend_drive_hits, friend_drive_shots])
	var news := ""
	for d in downs + dying:
		if d["mine"]:
			_find(d)
			_tag_text(d, false)
			news += _for_tasks(d)
	untagged = _to_tag()
	friend_untagged = _friend_waiting.size()
	for b in birds:
		_quiet(b as Rabbit)
	birds.clear()
	herds.clear()
	bullets.clear()
	_walk_to = null
	reload_left = 0.0
	phase = "final"
	var text := ("The light has gone." if time_left < 1.0 and closing == 0 else ("%s has packed up, so it is over." % _packer if _packer != "" else "You unload and pack up.")) + " You shot %s with %s." % [_tally(hits), _count(shots, "shot")]
	if online:
		text += " %s shot %s with %s. %s" % [Net.friend, _tally(friend_hits), _count(friend_shots, "shot"), _standing()]
	if untagged > 0:
		text += " You did not tag %s, so you get no points for %s." % [_tally(untagged), "it" if untagged == 1 else "them"] if was_online else " Helpers fetch what you did not tag."
	if biggest[0] > 0:
		text += " Your heaviest was %s of %d kilos." % [_a(biggest[1]), biggest[0]]
	if not _wounded.is_empty():
		text += " %s you wounded got away." % (_tally(_wounded.size()))
	if was_online and not online:
		text += " You scored %d points." % points
	Speech.now(text + news + " Press Enter to finish.")

func _finish_day() -> void:
	phase = "over"
	day_over.emit(_summary({"mode": "deer", "kinds": by_kind, "seen": seen, "furthest": furthest, "moving": hopping, "came": came, "lost": _wounded.size(), "biggest": biggest, "friend_biggest": friend_biggest, "site": _place()["name"], "points": points, "friend_points": friend_points, "top": top, "friend_top": friend_top, "untagged": untagged, "friend_untagged": friend_untagged, "tasks": _task_report()}))

func where_am_i() -> void:
	var ground: String = {"leaves": "dead leaves", "needles": "pine needles", "heather": "heather", "gravel": "loose stones", "grass": "grass", "water": "wet ground by the water"}[surface_at(pos)]
	var a := deg_to_rad(yaw)
	var slope := _ground_y(pos + Vector3(sin(a), 0, -cos(a)) * 15.0) - _ground_y(pos)
	var lie := " The ground %s ahead." % ("rises" if slope > 0.0 else "falls") if absf(slope) > 2.0 else ""
	Speech.now("%s, %s%s, on %s.%s Rifle %s. The wind is blowing %s." % [_place()["name"], POSTURE[stance], ", hidden" if _hid and stance != SIT else "", ground, lie,
		"level" if absf(pitch) < 1.0 else "%d degrees %s" % [roundi(absf(pitch)), "up" if pitch > 0.0 else "down"], _wind_side()])

## Side on is best, because the bullet goes through both lungs.
func _stands(b: Beast) -> String:
	var v := _view(b)
	if absf(v.x) > 0.8:
		return " Side on, facing %s." % ("right" if v.x > 0.0 else "left")
	if absf(v.x) < 0.4:
		return " Facing you." if v.y > 0.0 else " Facing away from you."
	return " Half turned %s you, facing %s." % ["towards" if v.y > 0.0 else "away from", "right" if v.x > 0.0 else "left"]

## V describes deer you can see. One you can only hear is just a noise in the trees.
func call_bird() -> void:
	var near: Beast = null
	var heard: Beast = null
	for bird in birds:
		var b := bird as Beast
		if b.seen and (near == null or b.pos.distance_to(pos) < near.pos.distance_to(pos)):
			near = b
		elif not b.seen and b.pos.distance_to(pos) < 75.0 and b.state != "rest" and (heard == null or b.pos.distance_to(pos) < heard.pos.distance_to(pos)):
			heard = b
	if near:
		var watching := near.state == "alert" and absf(wrapf(atan2(pos.x - near.ground.x, -(pos.z - near.ground.z)) - near.face, -PI, PI)) < 0.7
		var more := " It is looking straight at you." if watching else _stands(near)
		if near.wound != "":
			more += " It is wounded."
		more += _look_over(near)
		if near.pos.distance_to(muzzle()) > _range(near):
			more += " Too far to shoot with this rifle."
		Speech.now("%s, %s, %s, %d metres.%s" % [_group_text([near]), DOING[near.state], side_name(_angle_to(near.pos)), roundi(_flat(near.pos, pos)), more])
	elif heard:
		Speech.now(_none("in sight, but something is moving %s.") % side_name(_angle_to(heard.pos)))
	else:
		Speech.now(_none("in sight."))

func status() -> void:
	var score := "%s, %s. %s loaded.%s" % [_tally(hits), _count(shots, "shot"), _count(loaded(), "round"), " %s to tag." % _tally(_to_tag()) if _to_tag() > 0 else ""]
	if phase == "drive":
		score = _clock_text("left") + score
	if online:
		score += " " + _standing()
	elif was_online:
		score += " You have %d points." % points
	Speech.now(score)
