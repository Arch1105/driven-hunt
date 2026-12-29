class_name Driven
extends Match
## A day's driven pheasants. You choose the shoot, how many guns are in the line and your
## first peg, and everybody moves up three pegs after each drive. Birds come over the whole
## line, but not evenly: every drive has a part where most of them cross, and the wind moves it.

const MOVE_UP := 3
const LEAST_GUNS := 4
const MOST_GUNS := 10
const MPH := 0.447

## birds: roughly how many come over ten guns in a full drive. wind: calmest and windiest, in
## miles an hour. skill: how well the other guns shoot. hot: where birds cross, 0 is the left end.
const SHOOTS := [
	{"id": "farm", "name": "Alder Farm", "birds": 115, "wind": [3.0, 20.0], "skill": 0.13,
		"about": "A friendly farm shoot, with a bit of everything and a fair number of birds.", "drives": []},
	{"id": "rough", "name": "Thistle Bank", "birds": 55, "wind": [4.0, 22.0], "skill": 0.12,
		"about": "A small rough shoot. Quiet days and wild birds, with plenty of woodcock and pigeon.", "drives": [
		{"name": "Bramble Bottom", "about": "Thick brambles beside the water. Woodcock and a few wild pheasants.", "birds": {"woodcock": 6, "pheasant": 4}, "ground": "mud", "high": 0.0, "hot": 0.3, "sound": ["amb_carr"], "stream": -3.0, "life": [["wren", 4], ["redwing", 3], ["snipe", 2], ["robin", 2]]},
		{"name": "The Old Orchard", "about": "Fallen leaves under old trees. Pigeons drop in from anywhere.", "birds": {"pigeon": 6, "pheasant": 3}, "ground": "leaves", "high": 0.0, "hot": 0.7, "sound": ["amb_oaks"], "stream": -16.0, "life": [["fieldfare", 4], ["blackbird", 3], ["jay", 2], ["gtit", 2]]},
		{"name": "Rushy Meadow", "about": "Wet grass and rushes. Not many birds, but they get up fast.", "birds": {"pheasant": 5, "woodcock": 2, "partridge": 2}, "ground": "mud", "high": 0.0, "hot": 0.5, "sound": ["amb_field"], "stream": -6.0, "life": [["snipe", 3], ["lapwing", 3], ["heron", 1], ["rooks", 2]]},
		{"name": "Ivy Wood", "about": "A dark little wood. Listen hard for woodcock.", "birds": {"woodcock": 5, "pheasant": 4, "pigeon": 2}, "ground": "leaves", "high": 0.0, "hot": 0.15, "sound": ["amb_wood"], "stream": -13.0, "life": [["goldcrest", 3], ["nuthatch", 3], ["robin", 3], ["woodpecker", 1]]},
		{"name": "Gorse Hill", "about": "A bare hill in the wind. Whatever comes over comes quickly.", "birds": {"pheasant": 5, "partridge": 4, "pigeon": 1}, "ground": "grass", "high": 4.0, "hot": 0.85, "sound": ["amb_hill", "amb_wind"], "stream": -20.0, "life": [["skylark", 3], ["sheep", 3], ["buzzard", 2], ["raven", 1]]},
		{"name": "Long Hedge End", "about": "The last hedge before home. A mixed bag to finish.", "birds": {"pheasant": 4, "pigeon": 3, "partridge": 2, "woodcock": 2}, "ground": "grass", "high": 0.0, "hot": 0.4, "sound": ["amb_hedge"], "stream": -14.0, "life": [["sparrows", 4], ["blackbird", 3], ["goldfinch", 2], ["rooks", 1]]}]},
	{"id": "smart", "name": "Ashcombe Park", "birds": 240, "wind": [2.0, 18.0], "skill": 0.26,
		"about": "A very smart estate, with far more birds than anywhere else. They pour over in big flushes, and the other guns are good.", "drives": [
		{"name": "The Lime Avenue", "about": "In front of the big house. Clouds of pheasants over the lime trees.", "birds": {"pheasant": 9, "partridge": 1}, "ground": "grass", "high": 2.0, "hot": 0.5, "sound": ["amb_wood"], "stream": -13.0, "life": [["rooks", 4], ["nuthatch", 2], ["woodpecker", 2], ["robin", 2]]},
		{"name": "Lake Covert", "about": "Pheasants off the bank above the lake.", "birds": {"pheasant": 9, "pigeon": 1}, "ground": "grass", "high": 4.0, "hot": 0.25, "sound": ["amb_valley"], "stream": -4.0, "life": [["heron", 2], ["coot", 4], ["gull", 2], ["rooks", 2]]},
		{"name": "Partridge Belt", "about": "A strip of kale. Covey after covey of partridges.", "birds": {"partridge": 9, "pheasant": 2}, "ground": "straw", "high": 0.0, "hot": 0.7, "sound": ["amb_field"], "stream": -20.0, "life": [["skylark", 3], ["pipit", 2], ["lapwing", 2], ["rooks", 3]]},
		{"name": "Beech Hanger", "about": "Tall beeches on a steep bank. Good high pheasants.", "birds": {"pheasant": 10}, "ground": "leaves", "high": 7.0, "hot": 0.35, "sound": ["amb_oaks"], "stream": -16.0, "life": [["jay", 3], ["woodpecker", 3], ["gtit", 3], ["kite", 1]]},
		{"name": "Temple Wood", "about": "By the old stone temple. Birds from every corner of the wood.", "birds": {"pheasant": 7, "partridge": 2, "pigeon": 2}, "ground": "leaves", "high": 1.0, "hot": 0.85, "sound": ["amb_wood"], "stream": -15.0, "life": [["robin", 3], ["wren", 3], ["nuthatch", 3], ["owl", 1]]},
		{"name": "The Home Drive", "about": "The famous one. The biggest flushes of the day, right at the end.", "birds": {"pheasant": 10, "partridge": 1}, "ground": "grass", "high": 4.0, "hot": 0.55, "extra": 1.3, "sound": ["amb_hedge"], "stream": -14.0, "life": [["rooks", 4], ["blackbird", 3], ["fieldfare", 2], ["raven", 1]]}]},
	{"id": "high", "name": "Raven Combe", "birds": 135, "wind": [6.0, 24.0], "skill": 0.2,
		"about": "Deep, steep valleys with very high pheasants. Take a tight gun and a heavy cartridge.", "drives": [
		{"name": "The Cleave", "about": "A steep valley side. High birds with the wind in their tails.", "birds": {"pheasant": 10}, "ground": "grass", "high": 9.0, "hot": 0.4, "sound": ["amb_valley"], "stream": -5.0, "life": [["raven", 4], ["buzzard", 3], ["sheep", 3], ["kite", 1]]},
		{"name": "Black Rock", "about": "Under the crag. Some of these are nearly out of reach.", "birds": {"pheasant": 9, "pigeon": 1}, "ground": "grass", "high": 14.0, "hot": 0.65, "sound": ["amb_corrie"], "stream": -9.0, "life": [["raven", 5], ["buzzard", 2], ["sheep", 2]]},
		{"name": "Larch Bank", "about": "Pheasants off the top of a tall larch wood.", "birds": {"pheasant": 9, "woodcock": 1}, "ground": "leaves", "high": 11.0, "hot": 0.2, "sound": ["amb_pines"], "stream": -12.0, "life": [["goldcrest", 4], ["coaltit", 4], ["jay", 2]]},
		{"name": "Waterfall", "about": "At the bottom of the combe, where the stream is loud. Look up.", "birds": {"pheasant": 9, "pigeon": 1}, "ground": "mud", "high": 10.0, "hot": 0.5, "sound": ["amb_glen"], "stream": 0.0, "life": [["wren", 4], ["heron", 1], ["robin", 2], ["raven", 2]]},
		{"name": "Windy Gap", "about": "A gap in the hills with nothing to stop the wind.", "birds": {"pheasant": 7, "partridge": 3}, "ground": "grass", "high": 7.0, "hot": 0.8, "gale": true, "sound": ["amb_hill", "amb_wind"], "stream": -20.0, "life": [["kite", 3], ["raven", 3], ["sheep", 3], ["skylark", 1]]},
		{"name": "Raven's Seat", "about": "The highest birds on the shoot, to finish.", "birds": {"pheasant": 10}, "ground": "grass", "high": 16.0, "hot": 0.5, "sound": ["amb_valley"], "stream": -8.0, "life": [["raven", 5], ["sheep", 3], ["buzzard", 2]]}]},
	{"id": "down", "name": "Barrow Down", "birds": 155, "wind": [6.0, 25.0], "skill": 0.18,
		"about": "Open, windy chalk hills. Mostly partridges, fast and low, in coveys that burst apart.", "drives": [
		{"name": "The Barrow", "about": "By the old burial mound. Partridges skimming over the brow.", "birds": {"partridge": 9, "pheasant": 1}, "ground": "grass", "high": 0.0, "hot": 0.5, "sound": ["amb_hill"], "stream": -22.0, "life": [["skylark", 5], ["sheep", 2], ["kite", 2]]},
		{"name": "Kale Strip", "about": "A mixture of partridges and pheasants out of tall kale.", "birds": {"partridge": 6, "pheasant": 5}, "ground": "dirt", "high": 0.0, "hot": 0.25, "sound": ["amb_field", "amb_wind"], "stream": -22.0, "life": [["rooks", 3], ["pipit", 3], ["goldfinch", 2]]},
		{"name": "Chalk Pit", "about": "You stand down in the pit, so the coveys are higher here.", "birds": {"partridge": 8, "pheasant": 2, "pigeon": 1}, "ground": "gravel", "high": 5.0, "hot": 0.75, "sound": ["amb_edge"], "stream": -22.0, "life": [["blackbird", 2], ["yellowhammer", 4], ["kite", 1]]},
		{"name": "Barley Stubble", "about": "Miles of stubble and nothing to hide behind.", "birds": {"partridge": 9, "pigeon": 2}, "ground": "straw", "high": 0.0, "hot": 0.35, "sound": ["amb_field", "amb_wind"], "stream": -22.0, "life": [["lapwing", 4], ["skylark", 3], ["plover", 2], ["cornbunting", 2]]},
		{"name": "Thorn Clump", "about": "A lonely clump of thorns. Birds come out both sides.", "birds": {"partridge": 5, "pheasant": 4, "pigeon": 2}, "ground": "grass", "high": 0.0, "hot": 0.9, "sound": ["amb_hedge"], "stream": -22.0, "life": [["fieldfare", 4], ["sparrows", 3], ["blackbird", 2]]},
		{"name": "Long Down", "about": "The top of the hill, in the full wind. Hold on to your hat.", "birds": {"partridge": 8, "pheasant": 3}, "ground": "grass", "high": 2.0, "hot": 0.15, "gale": true, "sound": ["amb_hill", "amb_wind"], "stream": -22.0, "life": [["skylark", 4], ["buzzard", 2], ["sheep", 3]]}]},
	{"id": "moor", "name": "Carrick Moor", "birds": 165, "wind": [6.0, 25.0], "skill": 0.18, "odd": {"plover": 4, "snipe": 3, "teal": 2, "mallard": 1, "greylag": 1},
		"about": "A real grouse moor, high up in the heather. Packs of grouse come very fast and very low, twisting with the wind.", "drives": [
		{"name": "Heather Bank", "about": "Knee deep in heather. Grouse hugging the ground until the last moment.", "birds": {"grouse": 10}, "ground": "heather", "high": 0.0, "hot": 0.50, "sound": ["amb_hill", "amb_wind"], "stream": -20.0, "life": [["grouse", 4], ["curlew", 3], ["sheep", 2], ["pipit", 2]], "front": "moor"},
		{"name": "Peat Hags", "about": "Black, wet peat. Coveys jink between the banks.", "birds": {"grouse": 9}, "ground": "mud", "high": 0.0, "hot": 0.20, "sound": ["amb_hill"], "stream": -12.0, "life": [["plover", 4], ["grouse", 3], ["curlew", 2], ["snipe", 2]], "front": "moor"},
		{"name": "The Cairn", "about": "On the shoulder of the hill, beside an old stone cairn.", "birds": {"grouse": 10}, "ground": "heather", "high": 2.0, "hot": 0.75, "sound": ["amb_corrie"], "stream": -20.0, "life": [["raven", 3], ["grouse", 3], ["ouzel", 2], ["eagle", 1]], "front": "moor"},
		{"name": "Burn Side", "about": "By a tumbling burn. Grouse lift a little to cross the water.", "birds": {"grouse": 9}, "ground": "heather", "high": 4.0, "hot": 0.40, "sound": ["amb_glen"], "stream": -2.0, "life": [["ouzel", 3], ["grouse", 3], ["sheep", 2], ["wren", 1]], "front": "moor"},
		{"name": "Windy Ridge", "about": "Right on the top. The wind never stops, and nor do the grouse.", "birds": {"grouse": 10}, "ground": "heather", "high": 0.0, "hot": 0.85, "sound": ["amb_hill", "amb_wind"], "stream": -22.0, "life": [["raven", 3], ["plover", 3], ["grouse", 3]], "front": "moor", "gale": true},
		{"name": "The Long Drive", "about": "A mile of moor driven in one go, so the packs are the biggest of the day.", "birds": {"grouse": 10}, "ground": "heather", "high": 1.0, "hot": 0.50, "sound": ["amb_hill"], "stream": -18.0, "life": [["grouse", 5], ["curlew", 3], ["sheep", 2], ["buzzard", 1]], "front": "moor", "extra": 1.3}]},
	{"id": "fell", "name": "Fell End", "birds": 125, "wind": [7.0, 26.0], "skill": 0.15, "odd": {"plover": 2, "snipe": 3, "teal": 2, "mallard": 2, "greylag": 1},
		"about": "Where the farm meets the moor. Pheasants and partridges down below, and drives up in the heather where you get grouse.", "drives": [
		{"name": "Fell Gate", "about": "The last wood below the moor. Pheasants, with a few grouse over the top.", "birds": {"pheasant": 7, "grouse": 2}, "ground": "grass", "high": 2.0, "hot": 0.40, "sound": ["amb_valley"], "stream": -10.0, "life": [["sheep", 4], ["buzzard", 2], ["rooks", 2]]},
		{"name": "Bracken Bank", "about": "Steep bracken. Partridges and grouse together, so listen to which is which.", "birds": {"partridge": 5, "grouse": 5}, "ground": "heather", "high": 0.0, "hot": 0.65, "sound": ["amb_hill"], "stream": -16.0, "life": [["grouse", 3], ["pipit", 3], ["sheep", 2]], "front": "moor"},
		{"name": "Rowan Gill", "about": "A deep gill full of rowan trees. Pheasants and woodcock.", "birds": {"pheasant": 7, "woodcock": 3}, "ground": "leaves", "high": 5.0, "hot": 0.25, "sound": ["amb_glen"], "stream": -2.0, "life": [["fieldfare", 3], ["redwing", 3], ["wren", 2]]},
		{"name": "The Tops", "about": "Out on the open moor. Grouse and nothing else.", "birds": {"grouse": 10}, "ground": "heather", "high": 0.0, "hot": 0.50, "sound": ["amb_hill", "amb_wind"], "stream": -22.0, "life": [["curlew", 3], ["plover", 3], ["grouse", 4]], "front": "moor", "gale": true},
		{"name": "Sheepfold", "about": "By the old stone sheepfold. Partridges, and a stray grouse or two.", "birds": {"partridge": 7, "pheasant": 2, "grouse": 1}, "ground": "grass", "high": 0.0, "hot": 0.80, "sound": ["amb_hill"], "stream": -18.0, "life": [["sheep", 5], ["skylark", 2], ["raven", 1]]},
		{"name": "Hall Wood", "about": "Back down by the house for the best pheasants of the day.", "birds": {"pheasant": 9, "pigeon": 1}, "ground": "leaves", "high": 6.0, "hot": 0.50, "sound": ["amb_oaks"], "stream": -14.0, "life": [["rooks", 3], ["jay", 3], ["nuthatch", 2]]}]},
	{"id": "reed", "name": "Reed Hall", "birds": 140, "wind": [4.0, 22.0], "skill": 0.17, "odd": {"snipe": 4, "woodcock": 2, "greylag": 3, "pigeon": 2},
		"about": "Wet, low country with ponds in the woods. Pheasants mixed with mallard and teal flushed off the water.", "drives": [
		{"name": "Mill Pond", "about": "Mallard off the pond, climbing hard.", "birds": {"mallard": 6, "pheasant": 4}, "ground": "mud", "high": 0.0, "hot": 0.50, "sound": ["amb_carr"], "stream": -2.0, "life": [["coot", 4], ["heron", 2], ["wren", 2]]},
		{"name": "Osier Bed", "about": "Willows with their feet in the water. Pheasants and woodcock.", "birds": {"pheasant": 7, "woodcock": 3}, "ground": "mud", "high": 0.0, "hot": 0.25, "sound": ["amb_carr"], "stream": -4.0, "life": [["wren", 4], ["redwing", 3], ["waterrail", 2]]},
		{"name": "Teal Splash", "about": "A shallow flash full of teal. They go up like rockets.", "birds": {"teal": 8, "pheasant": 2}, "ground": "mud", "high": 0.0, "hot": 0.70, "sound": ["amb_field"], "stream": -3.0, "life": [["snipe", 3], ["lapwing", 3], ["redshank", 2]]},
		{"name": "Rookery Wood", "about": "A dry one. Pheasants over tall trees.", "birds": {"pheasant": 9, "pigeon": 2}, "ground": "leaves", "high": 4.0, "hot": 0.35, "sound": ["amb_wood"], "stream": -15.0, "life": [["rooks", 7], ["jay", 2], ["robin", 2]]},
		{"name": "The Decoy", "about": "An old duck decoy. Anything with wings might come out.", "birds": {"mallard": 4, "teal": 3, "pheasant": 4}, "ground": "grass", "high": 2.0, "hot": 0.85, "sound": ["amb_carr"], "stream": -5.0, "life": [["coot", 3], ["heron", 2], ["goldcrest", 2]]},
		{"name": "Lakeside", "about": "Along the shore of the big lake, with duck and pheasants together.", "birds": {"pheasant": 6, "mallard": 5}, "ground": "grass", "high": 3.0, "hot": 0.50, "sound": ["amb_valley"], "stream": 0.0, "life": [["grebe", 3], ["coot", 3], ["gull", 2]], "extra": 1.2}]},
]
const FARM_HOT := [0.5, 0.3, 0.75, 0.2, 0.85, 0.5]

## Birds that are not on every shoot. voice, takeoff and wings are sounds shared with something else.
const EXTRA := {
	"grouse": {"low": 7.0, "high": 13.0, "speed": 18.5, "behind": 0.0, "call": 0.8, "wave": 1.6, "wings": "partridge", "takeoff": "takeoff_partridge", "tough": 1.05, "small": 0.5, "carry": 16.0},
	"mallard": {"low": 16.0, "high": 28.0, "speed": 17.0, "behind": 0.06, "call": 0.7, "wave": 0.0, "takeoff": "", "tough": 1.15, "small": 0.3},
	"teal": {"low": 13.0, "high": 24.0, "speed": 18.5, "behind": 0.08, "call": 0.7, "wave": 2.4, "takeoff": "", "tough": 0.8, "small": 0.8},
	"snipe": {"low": 11.0, "high": 20.0, "speed": 15.5, "behind": 0.1, "call": 0.95, "wave": 3.6, "voice": "life_snipe", "wings": "quail", "takeoff": "", "tough": 0.6, "small": 1.0},
	"plover": {"label": "golden plover", "low": 14.0, "high": 26.0, "speed": 18.0, "behind": 0.1, "call": 0.9, "wave": 1.2, "voice": "life_plover", "wings": "teal", "takeoff": "", "tough": 0.7, "small": 0.9},
	"greylag": {"label": "greylag goose", "low": 22.0, "high": 34.0, "speed": 14.5, "behind": 0.1, "call": 0.95, "wave": 0.0, "takeoff": "", "tough": 2.0, "small": 0.0, "carry": 26.0},
}
const WAVE := {"pheasant": 0.0, "partridge": 0.8, "woodcock": 3.2, "pigeon": 1.4}
## The odd birds that may turn up on any drive, and how likely each is, unless the shoot has its own.
const ODD := {"woodcock": 4, "snipe": 3, "mallard": 3, "teal": 3, "pigeon": 2, "greylag": 1}

## Everything about a bird's flight is settled as it breaks cover, so both players see the same.
class Flier extends Bird:
	var age := 0.0
	var bend := 0.0          # how far it ends up turning, in radians, positive towards side
	var bend_at := 50.0      # metres out where the turn starts
	var change := 1.0        # it speeds up or slows down to this
	var change_at := 99.0    # seconds out
	var peg := 1
	var odd := false         # one that nobody was expecting
const FLIER := ["bend", "bend_at", "change", "change_at", "peg", "odd"]

var shoot: Dictionary = SHOOTS[0]
var order: Array = [0, 1, 2, 3, 4, 5]
var friend_peg := 0
var line_bag := 0                # shot by the other guns today
var line_drive := 0
var line_over := 0               # birds that came over the line this drive
var wind := 8.0                  # miles an hour
var wind_to := 0.0               # the way it blows: 0 is towards the wood, positive to the right
var _wind_want := 8.0
var _wind_to_want := 0.0
var _wind_in := 30.0
var _wind_gap := 30.0
var _wind_goal := 8.0            # what it is slowly working towards
var _goal_in := 0.0
var _gale_left := 0.0
var _told_wind := 0.0            # what you last heard about it
var _told_from := 0.0
var _told_strength := ""
var _wind_voice = null
var _day_size := 1.0
var _odd_at: Array = []         # when something unexpected turns up in this drive

## setup: shoot, guns, and order, the six drives in the order you shoot them.
func set_up(setup: Dictionary) -> void:
	shoot = SHOOTS[clampi(int(setup.get("shoot", 0)), 0, SHOOTS.size() - 1)]
	line = clampi(int(setup.get("guns", MOST_GUNS)), LEAST_GUNS, MOST_GUNS)
	var o = setup.get("order", [])
	if o is Array and o.size() == DRIVES and range(DRIVES).all(func(i): return i in o):
		order = o
	_day_size = randf_range(0.85, 1.15)
	_new_wind(true)
	var w = setup.get("wind", [])
	if w is Array and w.size() == 2:
		_wind_want = clampf(float(w[0]), 0.0, 45.0)      # the same for both players
		_wind_to_want = float(w[1])
		_wind_goal = _wind_want
	wind = _wind_want
	wind_to = _wind_to_want

static func drives_of(s: Dictionary) -> Array:
	return DRIVE_INFO if s["drives"].is_empty() else s["drives"]

static func hot_of(s: Dictionary, which: int) -> float:
	return FARM_HOT[which] if s["drives"].is_empty() else s["drives"][which]["hot"]

func _drive_at(n: int) -> Dictionary:
	return drives_of(shoot)[order[n]]

func _info(kind: String) -> Dictionary:
	return EXTRA[kind] if EXTRA.has(kind) else SPECIES[kind]

func _front() -> String:
	return _place().get("front", "wood")

## Grouse come at you low over open moor, with nobody standing behind them.
func _lowest() -> float:
	return 6.0 if _front() == "moor" else SAFE_PITCH

func _place() -> Dictionary:
	return _drive_at(drive)

static func move_up(from: int, guns: int) -> int:
	return (from + MOVE_UP - 1) % guns + 1

func next_peg(n: int) -> int:
	return move_up(n, line)

# ----------------------------------------------------------------- the pegs

## How much of a drive comes over each peg. 1 is an even share.
static func share(n: int, guns: int, hot: float) -> float:
	var total := 0.0
	for i in range(1, guns + 1):
		total += _pull(i, guns, hot)
	return _pull(n, guns, hot) * guns / total

static func _pull(n: int, guns: int, hot: float) -> float:
	var x := (n - 1.0) / (guns - 1.0)
	return 0.2 + exp(-pow((x - hot) / 0.2, 2.0) / 2.0)

static func where_hot(hot: float) -> String:
	if hot < 0.22:
		return "the far left of the line"
	if hot < 0.42:
		return "left of the middle"
	if hot < 0.6:
		return "the middle of the line"
	if hot < 0.8:
		return "right of the middle"
	return "the far right of the line"

static func peg_worth(n: int, guns: int, hot: float) -> String:
	var s := share(n, guns, hot)
	return "a hot peg" if s > 1.4 else ("a quiet peg" if s < 0.6 else "a fair peg")

## A side wind carries birds along the line.
func _hot_now() -> float:
	return clampf(hot_of(shoot, order[drive]) + _wind_vec().x / MPH / 30.0 * 0.22, 0.0, 1.0)

func _choose_peg() -> int:
	var hot := _hot_now()
	var total := 0.0
	for n in range(1, line + 1):
		total += _pull(n, line, hot)
	var r := randf() * total
	for n in range(1, line + 1):
		r -= _pull(n, line, hot)
		if r < 0.0:
			return n
	return line

func begin(start_peg: int) -> void:
	peg = clampi(start_peg, 1, line)
	pos = peg_pos(peg) + Vector3(-6.0, 0, 16.0)
	friend_pos = pos
	dog_pos = peg_pos(peg)
	var hello := ""
	if online:
		if friend_peg == 0:
			hello = "%s is choosing a peg. " % Net.friend
		else:
			hello = "%s is on peg %d. " % [Net.friend, friend_peg]
			Net.send("ask", ["peg", [peg]])
		hello += "Any bird you can reach is yours to shoot, and most birds wins. "
	Speech.now(hello + "%s, with %s. %d guns, and you move up %d pegs after each drive. %s. Drive 1, %s. %s You are on peg %d, %s. %s Your dog is waiting there: walk to the bark with W, A, S and D, and turn with the left and right arrows. Press N to go straight there." % [
		shoot["name"], gun_text(), line, MOVE_UP, _wind_text(), _drive_at(0)["name"], _drive_at(0)["about"], peg, peg_worth(peg, line, hot_of(shoot, order[0])), _crossing()])

func _crossing() -> String:
	return "Birds here mostly cross %s." % where_hot(hot_of(shoot, order[drive]))

func _next_text() -> String:
	var text := " It is %s. %s %s." % [peg_worth(peg, line, hot_of(shoot, order[drive])), _crossing(), _wind_text()]
	if friend_peg > 0:
		friend_peg = next_peg(friend_peg)
		text += " %s moves to peg %d." % [Net.friend, friend_peg]
	return text

func _line_text() -> String:
	history[-1]["name"] = _drive_at(drive)["name"]
	history[-1]["peg"] = peg
	return " The other guns shot %s. That makes %d altogether today." % [_count(line_drive, "bird"), day_bag()]

func _start_drive() -> void:
	line_drive = 0
	line_over = 0
	super()
	_spawn = randf_range(4.0, 14.0)
	_wind_gap = randf_range(15.0, 45.0)
	_wind_in = _wind_gap
	_odd_at = []
	for i in [0, 1, 1, 1, 2].pick_random():
		_odd_at.append(randf_range(10.0, 150.0))

func _stand() -> Vector3:
	return super() if friend_peg == peg else spot()

func _summary(more: Dictionary) -> Dictionary:
	more.merge({"mode": "pheasant", "shoot": shoot["id"], "shoot_name": shoot["name"], "guns": line - (2 if was_online else 1), "others": line_bag, "day": day_bag()})
	return super(more)

# ----------------------------------------------------------------- the wind

func _wind_vec() -> Vector3:
	return Vector3(sin(wind_to), 0, -cos(wind_to)) * wind * MPH

const GALE := 26.0
const RISE := 4.0 / 60.0         # the most the wind can get up, in miles an hour each second
const DROP := 1.5 / 60.0         # it takes much longer to die down

## Wind is squeezed through a valley and blows hard over bare hills. The edge of a wood is a little quicker too.
func _funnel() -> float:
	var here := _place()
	if here.has("gale") or ["amb_valley", "amb_glen", "amb_corrie"].any(func(k): return k in here["sound"]):
		return 1.2
	return 1.1 if ["amb_wood", "amb_oaks", "amb_pines"].any(func(k): return k in here["sound"]) else 1.0

## The wind builds and dies away slowly, and a gale lasts about two drives. Only the host decides.
func _new_wind(fresh: bool, gone := 0.0) -> void:
	var from: float = shoot["wind"][0]
	var to: float = shoot["wind"][1]
	_goal_in -= gone
	if fresh or _goal_in <= 0.0:
		_goal_in = randf_range(120.0, 300.0)
		_wind_goal = randf_range(from, to)
	if fresh:
		_wind_to_want = randf_range(-PI, PI)
		_wind_want = _wind_goal
	else:
		var was := _wind_want
		var goal := minf(_wind_goal * _funnel(), 40.0)
		_wind_want = clampf(goal, was - DROP * gone, was + RISE * gone)
		if _gale_left > 0.0 and _gale_left <= gone:
			# It has blown itself out, and starts to fade.
			_wind_goal = randf_range(from, lerpf(from, to, 0.5))
			_goal_in = 300.0
		_gale_left -= gone
		if was >= GALE and _gale_left > 0.0:
			_wind_want = maxf(_wind_want, GALE)
		if randf() > 0.55:
			_wind_to_want = wrapf(_wind_to_want + randf_range(0.5, 1.9) * (1.0 if randf() < 0.5 else -1.0), -PI, PI)
		if was < GALE and _wind_want >= GALE:
			_gale_left = DRIVE_SECONDS * 2.0
	if fresh and _wind_want >= GALE:
		_gale_left = DRIVE_SECONDS * 2.0

func step(dt: float) -> void:
	super(dt)
	wind = move_toward(wind, _wind_want, 1.5 * dt)
	wind_to = wrapf(wind_to + clampf(wrapf(_wind_to_want - wind_to, -PI, PI), -0.15 * dt, 0.15 * dt), -PI, PI)
	if phase == "drive" and in_charge():
		_wind_in -= dt
		if _wind_in <= 0.0:
			var gone := _wind_gap
			_wind_gap = randf_range(25.0, 60.0)
			_wind_in = _wind_gap
			_new_wind(false, gone)
			if online:
				Net.send("tell", ["wind", [_wind_want, _wind_to_want, true]])
			_say_wind()
		for at in _odd_at.duplicate():
			if run_time > at and time_left > 12.0:
				_odd_at.erase(at)
				_odd_bird()
	# You hear it on the side it blows from, and louder as it gets up.
	if _wind_voice == null:
		_wind_voice = Sfx.loop_at("amb_wind", muzzle(), -60.0, 20.0)
	if _wind_voice:
		_wind_voice.pos = muzzle() - Vector3(sin(wind_to), 0, -cos(wind_to)) * 20.0
		_wind_voice.gain = lerpf(-30.0, -5.0, clampf(wind / 32.0, 0.0, 1.0))

func _wind_from() -> String:
	return ["from behind the guns", "from behind you on the left", "from the left", "from the %s on the left" % _front(), "from the " + _front(), "from the %s on the right" % _front(), "from the right", "from behind you on the right"][posmod(roundi(_wind_to_want / (PI / 4.0)), 8)]

func _strength() -> String:
	return "Hardly any wind" if _wind_want < 5.0 else ("A light wind" if _wind_want < 11.0 else ("A steady wind" if _wind_want < 18.0 else ("A strong wind" if _wind_want < 26.0 else "Blowing a gale")))

func _wind_text() -> String:
	_told_wind = _wind_want
	_told_from = _wind_to_want
	_told_strength = _strength()
	return "%s, %d miles an hour, %s" % [_strength(), roundi(_wind_want), _wind_from()]

## Only said when it is noticeably different from what you were last told.
func _say_wind() -> void:
	var more: float = _wind_want - _told_wind
	if absf(more) < 4.0 and _strength() == _told_strength and absf(wrapf(_wind_to_want - _told_from, -PI, PI)) < 0.5:
		return
	var what := "The wind is getting up slowly." if more >= 1.5 else ("The wind is slowly dying down." if more <= -1.5 else "The wind is changing.")
	Speech.queue("%s %s" % [what, _wind_text()])

func where_am_i() -> void:
	var facing := "the " + _front() if absf(yaw) < 45 else ("the stream" if absf(yaw) > 135 else ("the right end of the line" if yaw > 0 else "the left end of the line"))
	Speech.now("%s. Facing %s, gun raised %d degrees. Your peg, number %d of %d, is %s. %s" % [_wind_text(), facing, roundi(pitch), peg, line, _direction(peg_pos(peg)) if pos.distance_to(peg_pos(peg)) > 3.0 else "here", _crossing()])

# ---------------------------------------------------------------- the birds

## Birds over the whole line in this drive.
func _drive_size() -> float:
	return shoot["birds"] * _day_size * (0.4 + 0.06 * line) * _drive_at(drive).get("extra", 1.0)

var _just_flushed := 1

## A big flush is followed by a longer wait, so each shoot keeps to its own numbers.
func _quiet_spell() -> float:
	return maxf(0.4, _just_flushed * 160.0 / _drive_size() * randf_range(0.35, 1.65) - _just_flushed * 0.4)

func _flush(mine: bool) -> float:
	if not mine:
		return 0.0           # every flush is for the whole line now
	var kind := _choose_kind()
	var busy := clampf(shoot["birds"] / 115.0, 0.6, 2.0)
	var r := randf()
	var n := 1
	var gap := 0.9
	match kind:
		"woodcock":
			n = 2 if r > 0.93 else 1
		"pigeon":
			n = 1 if r < 0.6 else randi_range(2, 4)
		"mallard", "teal":
			n = 1 if r < 0.3 else (randi_range(2, 4) if r < 0.7 else randi_range(5, 9))
			gap = 0.4
		"partridge", "grouse":
			n = 1 if r < 0.25 else (randi_range(2, 5) if r < 0.65 else randi_range(6, 10))
			gap = 0.3
		_:
			if r > 0.9:
				n = roundi(randi_range(8, 14) * busy)
			elif r > 0.5:
				n = roundi(randi_range(2, 5) * busy)
			gap = 0.8 / busy
	_just_flushed = n
	var at := 0.0
	var middle := _choose_peg()
	# Every covey has its own speed, and the birds in it keep together.
	var covey := kind in COVEYS
	var pace := _own_pace()
	for i in n:
		# A covey keeps together over one or two pegs. A flush of pheasants spreads along the line.
		var to := clampi(roundi(middle + randfn(0.0, 0.35 if covey else 0.9)), 1, line)
		_waiting.append({"in": at, "kind": kind, "mine": false, "index": i if covey else 0, "route": "front" if n > 1 else "", "peg": to, "pace": pace * randf_range(0.96, 1.04) if covey else _own_pace()})
		at += randf_range(0.2, 1.8) * gap
	return at

const COVEYS := ["partridge", "grouse", "teal", "mallard"]

## Most fly at the usual speed for their kind, but some are a good deal slower or faster.
func _own_pace() -> float:
	return clampf(randfn(1.0, 0.15), 0.72, 1.38)

## Something you do not expect here, on its own or with one or two others.
func _odd_bird() -> void:
	var table: Dictionary = shoot.get("odd", ODD)
	var usual: Dictionary = _drive_at(drive)["birds"]
	var kinds := []
	for k in table:
		if not usual.has(k):
			for i in table[k]:
				kinds.append(k)
	if kinds.is_empty():
		return
	var kind: String = kinds.pick_random()
	var to := randi_range(1, line)
	for i in (1 if kind in ["woodcock", "snipe"] else randi_range(1, 3)):
		_send_over(kind, to, i, "", _own_pace(), i == 0)

func _break_cover(w: Dictionary) -> void:
	_send_over(w["kind"], w["peg"], w["index"], w["route"], w["pace"])

func spawn(kind: String, mine: bool, index: int, route := "") -> Bird:
	return _send_over(kind, peg if mine else _choose_peg(), index, route)

func _send_over(kind: String, to: int, index: int, route: String, pace := 1.0, odd := false) -> Bird:
	var s: Dictionary = _info(kind)
	var b := Flier.new()
	b.kind = kind
	b.peg = to
	b.odd = odd
	b.label = s.get("label", kind)
	if kind == "pheasant":
		b.label = ["cock pheasant", "hen pheasant"].pick_random()
	elif kind == "pigeon":
		b.label = "wood pigeon"
	var blow: Vector3 = _wind_vec() * level["speed"]
	var hard := clampf(wind / 25.0, 0.0, 1.0)
	# With a wind behind the guns, some birds swing round and come back with it. A side wind
	# brings more of them in along the line, from the side it blows from.
	if route == "" or (hard > 0.3 and randf() < 0.3 * hard):
		var back: float = s["behind"] + 0.3 * hard * maxf(0.0, cos(wind_to))
		var across := 0.3 + 0.35 * hard * absf(sin(wind_to))
		var r := randf()
		if r < back:
			route = "behind"
		elif r < back + across:
			route = "left" if randf() < 0.5 + 0.45 * hard * sin(wind_to) else "right"
		else:
			route = "front"
	var over := peg_pos(to)
	var through := over + Vector3(randf_range(-13, 13), 0, randf_range(-9, 3))
	match route:
		"behind":
			b.start = Vector3(over.x + randf_range(-30, 30) - blow.x * 2.0, 0, 75)
			through.z = randf_range(4, 14)
		"left", "right":
			through = over + Vector3(0, 0, randf_range(-27, -14))
			b.start = through + Vector3(-78.0 if route == "left" else 78.0, 0, randf_range(-24, -2))
		_:
			b.start = Vector3(over.x + randf_range(-38, 38) - blow.x * 2.5, 0, -78)
	b.start += Vector3(index * 3.5, 0, -index * 2.5 if route in ["left", "right"] else index * 2.5)
	b.dir = through + Vector3(index * 3.0, 0, 0) - b.start
	b.dir.y = 0
	b.dir = b.dir.normalized()
	b.side = Vector3(-b.dir.z, 0, b.dir.x)
	b.height = randf_range(s["low"], s["high"]) + _drive_at(drive)["high"] * (0.6 if kind in ["partridge", "grouse", "woodcock"] else 1.0)
	b.phase = randf() * TAU
	b.wave = s.get("wave", WAVE.get(kind, 0.0))
	b.call_in = randf_range(0.2, 0.9)
	var usual: float = s["speed"] * level["speed"]
	# Every bird drifts a little with the wind. Some do something you do not expect, and more
	# of them when it is blowing hard.
	b.bend = clampf(blow.dot(b.side) / usual * 0.45, -0.5, 0.5)
	b.bend_at = randf_range(35.0, 60.0)
	if randf() < 0.22 + 0.4 * hard:
		match randi() % 6:
			0, 1:
				var way := signf(b.bend) if absf(b.bend) > 0.08 and randf() < 0.85 else (1.0 if randf() < 0.5 else -1.0)
				b.bend = way * randf_range(0.6, 1.0)
			2:
				b.change = randf_range(1.35, 1.7)
				b.change_at = randf_range(2.0, 4.5)
			3:
				b.change = randf_range(0.55, 0.7)
				b.change_at = randf_range(2.0, 4.0)
			4: b.height = minf(b.height * randf_range(1.3, 1.5), 44.0)
			5: b.height = maxf(b.height * 0.55, 7.0)
	b.speed = clampf(usual * pace + blow.dot(b.dir) * 0.6, usual * 0.55, usual * 1.85)
	b.change = clampf(b.change, 0.5 * usual / b.speed, maxf(1.0, 2.0 * usual / b.speed))
	b.id = _next_id
	_next_id += 1
	line_over += 1
	_release_bird(b, index == 0)
	if online:
		var data := {"noise": index == 0}
		for k in SHARED + FLIER:
			data[k] = b.get(k)
		Net.send("flush", [data])
	return b

## Birds for your own peg sound a little louder than the rest of the line's.
func _release_bird(b: Bird, noise: bool) -> void:
	b.mine = (b as Flier).peg == peg
	super(b, noise and (b.mine or birds.size() < 14))
	# The beaters shout when it is something special, if it is coming anywhere near you.
	if (b as Flier).odd and absi((b as Flier).peg - peg) <= 2:
		Speech.queue("%s coming over!" % (b.label.left(1).to_upper() + b.label.substr(1)))

func _on_flushed(data: Dictionary) -> void:
	if not SPECIES.has(data.get("kind", "")) and not EXTRA.has(data.get("kind", "")):
		return
	var b := Flier.new()
	for k in SHARED + FLIER:
		b.set(k, data[k])
	line_over += 1
	_release_bird(b, data["noise"])

## How far it has flown by now, with the change of speed brought in over a second.
func _flown(b: Flier) -> float:
	var x := b.age - b.change_at
	var extra := 0.0 if x < 0.0 else (x * x / 2.0 if x < 1.0 else x - 0.5)
	return b.speed * (b.age + (b.change - 1.0) * extra)

func _path(b: Bird, along: float) -> Vector3:
	var p := super(b, along)
	var f := b as Flier
	var x := along - f.bend_at
	if f and x > 0.0:
		# A steady curve for forty metres, and then straight on the new way.
		var t := tan(f.bend)
		p += b.side * (t * x * x / 80.0 if x < 40.0 else t * (x - 20.0))
	return p

func _advance(b: Bird, dt: float) -> bool:
	var f := b as Flier
	f.age += dt
	b.gone = _flown(f)
	var p := _path(b, b.gone)
	b.vel = (p - b.pos) / dt
	b.pos = p
	return b.gone <= b.length

func _retime(b: Bird, drift: float) -> void:
	var f := b as Flier
	f.age = maxf(0.0, f.age + drift)
	b.gone = _flown(f)
	b.pos = _path(b, b.gone)

## A busy drive has more birds up than there are sounds, so the near ones come first.
func _hears_wings(b: Bird, far: float) -> bool:
	var used := 0
	for o in birds:
		used += int(o.wings != null)
	return used < (15 if b.mine else (12 if far < 45.0 else 7)) and far < (95.0 if b.mine else 75.0)

func _fly(dt: float) -> void:
	for b in birds:
		if b.wings and not b.mine and b.pos.distance_to(muzzle()) > 85.0:
			Sfx.release(b.wings)
			b.wings = null
	super(dt)

## Each of the other guns shoots at what comes over their own peg, and never at yours.
func _neighbours(b: Bird) -> void:
	var n := roundi(b.pos.x / PEG_GAP + (line + 1) / 2.0)
	if n < 1 or n > line or n == peg or n == friend_peg or b.shot:
		return
	if b.tried.get("shots", 0) >= 2 or _clock < b.tried.get("next", 0.0):
		return
	var g := peg_pos(n) + Vector3(0, 1.5, 0)
	if b.pos.distance_to(g) > b.height + 8.0:
		return
	b.tried["shots"] = b.tried.get("shots", 0) + 1
	b.tried["next"] = _clock + randf_range(0.6, 1.3)
	_gun_heard(g, "gun_far", 1.0)
	if online:
		Net.send("neighbour", [g, "gun_far", 1.0])
	if randf() < shoot["skill"] * (1.0 - clampf((b.height - 20.0) / 45.0, 0.0, 0.6)):
		line_drive += 1
		line_bag += 1
		if online:
			killed_log[b.id] = 0
			Net.send("kill", [b.id, 0, b.pos, b.vel])
		_drop(b, false)

# ----------------------------------------------------------- with a friend

func _end_drive() -> void:
	if online and in_charge():
		Net.send("tell", ["bag", [line_drive]])      # so both of you hear the same total
	super()

## Everything shot today, by you, your friend and the rest of the line.
func day_bag() -> int:
	return hits + friend_hits + line_bag

func _award(b: Bird, who: int) -> void:
	if who == 0:
		line_drive += 1
		line_bag += 1
	super(b, who)

func _on_told(what: String, args: Array) -> void:
	if what == "bag":
		line_bag += int(args[0]) - line_drive
		line_drive = int(args[0])
	elif what == "wind":
		if args[0] >= GALE and _wind_want < GALE:
			_gale_left = DRIVE_SECONDS * 2.0      # in case the host leaves
		_wind_want = args[0]
		_wind_to_want = args[1]
		if args[2]:
			_say_wind()
		else:
			wind = _wind_want
			wind_to = _wind_to_want
	else:
		super(what, args)

## Your friend has picked their own peg, and has come out to the line.
func _on_asked(what: String, args: Array) -> void:
	if what != "peg":
		super(what, args)
		return
	friend_peg = clampi(int(args[0]), 1, line)
	friend_pos = peg_pos(friend_peg)
	Speech.queue("%s is on peg %d%s." % [Net.friend, friend_peg, ", the same as you" if friend_peg == peg else ""])
	Net.send("tell", ["wind", [_wind_want, _wind_to_want, false]])
	if _me_ready:
		Net.send("ready_up")        # they were not here to hear it the first time

func _on_friend_left() -> void:
	friend_peg = 0
	super()
