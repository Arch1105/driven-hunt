class_name Tasks
extends RefCounted
## Tasks for deer stalking and the safari, played alone. You choose from a board, and they carry on from one
## trip to the next until they are done. Each has a level, ready for when they earn money.

const MODES := ["deer", "safari"]
const LEVELS := ["Easy", "Medium", "Hard"]
const PER_LEVEL := 3           # on each board
const MOST := 3                # that you can have at once
const KEPT := 100              # finished ones remembered
## Every task has all of these. Whatever is 0, empty or false does not matter for that task.
const BLANK := {"mode": "deer", "level": 0, "type": "", "title": "", "kinds": [], "need": 1, "kilos": 0, "rack": 0, "part": "", "far": 0, "moving": false, "single": false, "each": false, "trip": false, "within": 0, "done": 0, "got": []}

## For tasks about any animal, by level: a few to choose from, each how many and over what.
const ANY_RACK := {"deer": [[[4, 6], [3, 7]], [[3, 8], [4, 10]], [[5, 12], [3, 14]]], "safari": [[[4, 50], [3, 70]], [[4, 90], [3, 100]], [[3, 130], [2, 150]]]}
const ANY_KILOS := {"deer": [[[5, 40], [4, 60]], [[4, 120], [3, 180]], [[4, 250], [3, 350]]], "safari": [[[5, 150], [4, 250]], [[5, 600], [4, 1000]], [[4, 2500], [3, 4500]]]}
const FAR := {"deer": [[[3, 80]], [[3, 120], [2, 140]], [[4, 150], [3, 170]]], "safari": [[[4, 100]], [[4, 150]], [[4, 190], [3, 200]]]}
const PARTS := [[["lungs", 3], ["heart", 2]], [["heart", 4], ["lungs", 6], ["head", 3], ["neck", 3]], [["heart", 8], ["head", 6], ["head", 8]]]
const MOVING := [2, 4, 7]
const SINGLE := [4, 8, 14]
const EACH := {"deer": [3, 6, 10], "safari": [5, 11, 22]}
const TRIP := {"deer": [2, 3], "safari": [3, 5, 8]}
const WITHIN := {"deer": [10, 2, 3, 4], "safari": [15, 3, 5, 7]}      # minutes, then how many
const SETS := {"deer": [], "safari": [[], [["The big cats", ["lion", "leopard", "cheetah"]], ["The giants", ["elephant", "rhino", "hippo", "giraffe"]], ["The small antelopes", ["dikdik", "klipspringer", "duiker"]], ["The night hunters", ["hyena", "brownhyena", "jackal"]]], [["The big five", ["elephant", "rhino", "buffalo", "lion", "leopard"]], ["The twisted horns", ["kudu", "lesserkudu", "mountainnyala", "sitatunga", "bongo"]], ["The six corners", ["mountainnyala", "gerenuk", "topi", "sable", "sitatunga", "brownhyena"]]]]}
const TYPES := ["count", "count", "count", "kilos", "kilos", "kilos", "rack", "rack", "rack", "any_rack", "any_kilos", "part", "far", "moving", "single", "each", "trip", "set", "within"]

static func kinds_of(mode: String) -> Dictionary:
	return Safari.GAME if mode == "safari" else Deer.KINDS

static func _values(mode: String) -> Dictionary:
	return Safari.WORTH if mode == "safari" else Deer.VALUE

static func lands_of(mode: String) -> Array:
	return Safari.LANDS if mode == "safari" else Deer.GROUNDS

static func _measured(k: Dictionary) -> bool:
	return k["points"][1] > k["points"][0]

# ---------------------------------------------------------------- making them up

static func board(mode: String) -> Array:
	var b: Array = Config.task_board[mode]
	while b.size() < PER_LEVEL * LEVELS.size():
		b.append(_new_one(mode, b.size() / PER_LEVEL, b))
	return b

static func swap(mode: String) -> void:
	Config.task_board[mode] = []
	board(mode)
	Config.save()

## Something different from what is already on the board, and from what you are doing.
static func _new_one(mode: String, level: int, others: Array) -> Dictionary:
	var t := {}
	for i in 60:
		t = make(mode, level, TYPES.pick_random())
		if t.is_empty():
			continue
		var same := others.filter(func(o): return o["type"] == t["type"]).size()
		var taken: bool = (others + Config.tasks).any(func(o): return describe(o) == describe(t))
		if not taken and same < (2 if t["type"] in ["count", "kilos", "rack"] else 1):
			return t
	return make(mode, level, "count") if t.is_empty() else t

## Empty if that type does not suit.
static func make(mode: String, level: int, type: String) -> Dictionary:
	var t: Dictionary = BLANK.duplicate(true)
	t["mode"] = mode
	t["level"] = level
	t["type"] = type
	var all := kinds_of(mode)
	match type:
		"count", "kilos", "rack":
			var kind: String = all.keys().pick_random()
			t["kinds"] = [kind]
			# Fewer of the rare ones.
			var most: float = [5.0, 10.0, 17.0][level] * clampf(sqrt(100.0 / _values(mode)[kind]), 0.45, 1.1)
			if type != "count":
				if type == "rack" and not _measured(all[kind]):
					return {}
				var found := _over(mode, kind, type, [0.6, 0.4, 0.22][level])
				if found.is_empty():
					return {}
				t[type] = found[0]
				# You can look them over first, so you need not shoot every one you meet.
				most *= clampf(found[1] * 2.5, 0.12, 0.65)
			t["need"] = clampi(roundi(most), 1, 15)
		"any_rack", "any_kilos":
			var one: Array = (ANY_RACK if type == "any_rack" else ANY_KILOS)[mode][level].pick_random()
			t["need"] = one[0]
			t["rack" if type == "any_rack" else "kilos"] = one[1]
		"part":
			var one: Array = PARTS[level].pick_random()
			t["part"] = one[0]
			t["need"] = one[1]
		"far":
			var one: Array = FAR[mode][level].pick_random()
			t["need"] = one[0]
			t["far"] = one[1]
		"moving":
			t["moving"] = true
			t["need"] = MOVING[level]
		"single":
			t["single"] = true
			t["need"] = SINGLE[level]
		"each":
			t["each"] = true
			t["need"] = EACH[mode][level]
		"trip":
			if level >= TRIP[mode].size():
				return {}
			t["each"] = true
			t["trip"] = true
			t["need"] = TRIP[mode][level]
		"set":
			t["each"] = true
			var named: Array = SETS[mode][level] if not SETS[mode].is_empty() else []
			if not named.is_empty() and randf() < 0.5:
				var one: Array = named.pick_random()
				t["title"] = one[0]
				t["kinds"] = one[1].duplicate()
			else:
				var pool := all.keys()
				pool.shuffle()
				t["kinds"] = pool.slice(0, 3 + level)
			t["need"] = t["kinds"].size()
		"within":
			t["trip"] = true
			t["within"] = WITHIN[mode][0]
			t["need"] = WITHIN[mode][level + 1]
	return t

## A tidy number that about this share of them are over, counting only those with horns or antlers, and what share
## of all of them that comes to.
static func _over(mode: String, kind: String, what: String, share: float) -> Array:
	var k: Dictionary = kinds_of(mode)[kind]
	var list: Array[int] = []
	while list.size() < 500:
		var n := randi_range(k["group"][0], k["group"][1])
		for i in n:
			var born: Array = Deer.born(k, kind, i, n)
			list.append(born[1] if what == "kilos" else born[2])
	var some := list.filter(func(v): return v > 0)
	some.sort()
	var at: int = some[int(some.size() * (1.0 - share))]
	var step := 1
	if what == "rack":
		step = 1 if mode == "deer" else 5
	elif at >= 30:
		step = 5 if at < 200 else (10 if at < 500 else (50 if at < 2000 else 100))
	at = int(at / float(step)) * step
	var over := list.filter(func(v): return v > at).size() / float(list.size())
	if over < 0.02 and at - step > 0:
		at -= step
		over = list.filter(func(v): return v > at).size() / float(list.size())
	return [at, over] if at > 0 and over >= 0.02 else []

# ---------------------------------------------------------------- putting them into words

static func _many(kind: String, mode: String) -> String:
	var k: Dictionary = kinds_of(mode)[kind]
	return k.get("many", k["name"])

static func _join(list: Array, last := "and") -> String:
	return list[0] if list.size() == 1 else "%s %s %s" % [", ".join(list.slice(0, -1)), last, list[-1]]

static func describe(t: Dictionary) -> String:
	var mode: String = t["mode"]
	var kinds: Array = t["kinds"]
	var n: int = t["need"]
	var safari := mode == "safari"
	var text := ""
	if t["each"] and not kinds.is_empty():
		text = "%sShoot one of each: %s" % [t["title"] + ". " if t["title"] != "" else "", _join(kinds.map(func(k): return kinds_of(mode)[k]["name"]))]
	elif t["each"]:
		text = "Shoot %d different kinds of %s" % [n, "animal" if safari else "deer"]
	elif kinds.is_empty():
		text = "Shoot %d %s" % [n, ("animal" if n == 1 else "animals") if safari else "deer"]
	else:
		text = "Shoot %s" % (Match._a(kinds_of(mode)[kinds[0]]["name"]) if n == 1 else "%d %s" % [n, _many(kinds[0], mode)])
	var all := " " if n == 1 else ", each "
	if t["kilos"] > 0:
		text += "%sweighing over %d kilos" % [all, t["kilos"]]
	if t["rack"] > 0:
		if not safari:
			text += "%swith more than %d antler points" % [all, t["rack"]]
		elif kinds.is_empty():
			text += "%swith horns or tusks over %d centimetres" % [all, t["rack"]]
		else:
			var k: Dictionary = kinds_of(mode)[kinds[0]]
			if k["rack"] == "body":
				text += "%sover %d centimetres long" % [all, t["rack"]]
			else:
				text += "%swith %s over %d centimetres %s" % [all, "a horn" if k["rack"] == "horn" else k["rack"], t["rack"], "across" if k.has("across") else "long"]
	if t["part"] != "":
		text += "%swith a %s" % [all, Deer.MARKS[t["part"]]]
	if t["far"] > 0:
		text += "%sfrom over %d metres away" % [all, t["far"]]
	if t["moving"]:
		text += " while running"
	if t["single"]:
		text += "%swith a single bullet" % all
	if t["within"] > 0:
		text += " in the first %d minutes of a %s" % [t["within"], "safari" if safari else "stalk"]
	elif t["trip"]:
		text += " in one %s" % ("safari" if safari else "stalk")
	return text + "."

static func progress(t: Dictionary) -> String:
	var text := "%d of %d done" % [t["done"], t["need"]]
	if t["each"] and not t["got"].is_empty():
		text += ": " + _join(t["got"].map(func(k): return kinds_of(t["mode"])[k]["name"]))
	return text + "."

## A little help with where to go or what to look for.
static func hint(t: Dictionary) -> String:
	var mode: String = t["mode"]
	var kinds: Array = t["kinds"]
	var text := ""
	if not kinds.is_empty():
		for k in kinds:
			var where := lands_of(mode).filter(func(l): return l["herds"].has(k)).map(func(l): return l["name"])
			text += "%s %s: %s. " % ["You find" if text == "" else "And", _many(k, mode), _join(where)]
	elif t["rack"] > 0 or t["kilos"] > 0:
		var big := kinds_of(mode).keys().filter(func(k):
			var one: Dictionary = kinds_of(mode)[k]
			if t["rack"] > 0:
				return _measured(one) and one.get("rack", "") != "body" and maxi(one["points"][1], one.get("her_points", [0, 0])[1]) > t["rack"]
			return maxi(one["kg"][1], one["her_kg"][1]) > t["kilos"])
		text = "The ones that grow big enough: %s. " % _join(big.map(func(k): return kinds_of(mode)[k]["name"]))
	elif t["far"] > 0:
		var open := lands_of(mode).filter(func(l): return l["sight"] > t["far"]).map(func(l): return l["name"])
		text = "Where you can see that far: %s. " % _join(open)
	match t["part"]:
		"heart": text += "The heart is low down, just behind the front leg. "
		"lungs": text += "Aim for the middle, and wait until it stands side on. "
		"head", "neck": text += "Aim high, and to the side it is facing. "
	if t["trip"]:
		text += "It must all be done in one go. If you run out of time, it starts again from nothing next time. "
	return text

# ---------------------------------------------------------------- doing them

static func mine(mode: String) -> Array:
	return Config.tasks.filter(func(t): return t["mode"] == mode)

static func accept(mode: String, at: int) -> Dictionary:
	var b := board(mode)
	var t: Dictionary = b[at]
	Config.tasks.append(t)
	b[at] = {}
	b[at] = _new_one(mode, t["level"], b.filter(func(o): return not o.is_empty()))
	Config.save()
	return t

static func give_up(t: Dictionary) -> void:
	Config.tasks.erase(t)
	Config.save()

## Those that must be done in one trip start again.
static func set_off(mode: String) -> void:
	for t in mine(mode):
		if t["trip"]:
			t["done"] = 0
			t["got"] = []

static func fits(t: Dictionary, d: Dictionary) -> bool:
	if not t["kinds"].is_empty() and not d["kind"] in t["kinds"]:
		return false
	if t["each"] and d["kind"] in t["got"]:
		return false
	if t["rack"] > 0 and (d["points"] <= t["rack"] or (t["kinds"].is_empty() and kinds_of(t["mode"])[d["kind"]].get("rack", "") == "body")):
		return false
	if t["part"] != "" and (d["faded"] or d["marks"].is_empty() or d["marks"][-1][1] != t["part"]):
		return false
	if t["single"] and (d["faded"] or d["marks"].size() != 1):
		return false
	if t["within"] > 0 and d["when"] > t["within"] * 60.0:
		return false
	return d["kg"] > t["kilos"] and d["far"] > t["far"] and (d["moving"] or not t["moving"])

## You have found an animal you shot. Says which tasks it counts for. Finished ones go into won.
static func count(mode: String, d: Dictionary, won: Array) -> String:
	var text := ""
	var changed := false
	for t in mine(mode):
		if not fits(t, d):
			continue
		changed = true
		t["done"] += 1
		if t["each"]:
			t["got"].append(d["kind"])
		if t["done"] < t["need"]:
			text += " That is %d of %d for your task: %s" % [t["done"], t["need"], describe(t)]
			continue
		text += " Task complete! %s" % describe(t)
		won.append(describe(t))
		Config.tasks.erase(t)
		Config.tasks_done += 1
		Config.task_log.push_front([t["level"], describe(t)])
		if Config.task_log.size() > KEPT:
			Config.task_log.resize(KEPT)
	if changed:
		Config.save()
	return text

## Throws away anything in the settings file that this version cannot use.
static func tidy() -> void:
	Config.tasks = Config.tasks.filter(_sound).slice(0, MOST)
	for mode in MODES:
		var kept = Config.task_board.get(mode, [])
		kept = kept if kept is Array else []
		Config.task_board[mode] = kept if kept.size() == PER_LEVEL * LEVELS.size() and kept.all(func(t): return _sound(t) and t["mode"] == mode) else []
	Config.task_log = Config.task_log.filter(func(e): return e is Array and e.size() == 2 and e[0] is int and e[0] in range(LEVELS.size()) and e[1] is String)

static func _sound(t) -> bool:
	if not t is Dictionary:
		return false
	for k in BLANK:
		if not t.has(k) or typeof(t[k]) != typeof(BLANK[k]):
			return false
	return t["mode"] in MODES and t["level"] in range(LEVELS.size()) and (t["part"] == "" or Deer.MARKS.has(t["part"])) and (t["kinds"] + t["got"]).all(func(k): return kinds_of(t["mode"]).has(k))
