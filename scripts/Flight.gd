class_name Flight
extends Match
## Evening flight: duck and geese coming in to water at dusk, with guns hidden all round it.
## The middle of the water is the centre of the world and your hide is on the south bank,
## so facing 0 looks straight out over the water.

const FLIGHT_SECONDS := 720.0
const LEAST_GUNS := 3
const MOST_GUNS := 10

## flocks: how many lots of birds to expect on an ordinary evening.
const SITES := [
	{"name": "Flight pond", "about": "A small pond in the trees, fed with barley. Mostly teal and mallard, dropping in close.", "size": 18.0, "flocks": 15.0,
		"birds": {"mallard": 9, "teal": 8, "wigeon": 3, "gadwall": 2, "shoveler": 1, "pintail": 1, "tufted": 1, "greylag": 2, "canada": 2, "pinkfoot": 1}},
	{"name": "Farm reservoir", "about": "Open water on the farm. A good mixture, with plenty of geese.", "size": 36.0, "flocks": 21.0,
		"birds": {"mallard": 8, "teal": 5, "wigeon": 5, "gadwall": 4, "shoveler": 2, "pintail": 2, "tufted": 5, "goldeneye": 2, "greylag": 5, "canada": 5, "pinkfoot": 2, "whitefront": 1}},
	{"name": "Big lake", "about": "Wide open water where geese roost. The most birds and every kind, but often higher.", "size": 62.0, "flocks": 30.0,
		"birds": {"mallard": 7, "teal": 5, "wigeon": 8, "gadwall": 3, "shoveler": 2, "pintail": 4, "tufted": 6, "goldeneye": 6, "greylag": 6, "canada": 4, "pinkfoot": 8, "whitefront": 4}},
]

## speed is metres a second in level flight. circles: how many times they look round before
## dropping in. land: how often they mean to. wave: how much they jink. spring: how sharply they
## climb when shot at. tough: how hard they are to bring down. small: how much a thin pattern misses them.
const FOWL := {
	"mallard": {"label": "mallard", "many": "mallard", "low": 17.0, "high": 30.0, "speed": 18.0, "groups": [1, 1, 2, 2, 2, 3, 4, 6, 9], "circles": [0, 1, 1, 2, 3], "land": 0.75, "wave": 0.0, "spring": 12.0, "call": 0.6, "tough": 1.1, "small": 0.4},
	"teal": {"label": "teal", "many": "teal", "low": 11.0, "high": 22.0, "speed": 19.5, "groups": [1, 2, 3, 4, 5, 7, 10, 14], "circles": [0, 0, 0, 1], "land": 0.8, "wave": 2.4, "spring": 20.0, "call": 0.6, "tough": 0.7, "small": 0.9},
	"wigeon": {"label": "wigeon", "many": "wigeon", "low": 18.0, "high": 32.0, "speed": 18.5, "groups": [1, 2, 4, 6, 9, 13, 16], "circles": [1, 1, 2, 2], "land": 0.7, "wave": 0.8, "spring": 13.0, "call": 0.85, "tough": 0.95, "small": 0.5, "carry": 18.0},
	"pintail": {"label": "pintail", "many": "pintail", "low": 25.0, "high": 38.0, "speed": 21.0, "groups": [1, 1, 2, 2, 3, 5], "circles": [1, 2, 3], "land": 0.55, "wave": 0.0, "spring": 14.0, "call": 0.45, "tough": 1.1, "small": 0.4},
	"gadwall": {"label": "gadwall", "many": "gadwall", "low": 16.0, "high": 28.0, "speed": 17.5, "groups": [1, 2, 2, 3, 4], "circles": [0, 1, 1, 2], "land": 0.75, "wave": 0.0, "spring": 12.0, "call": 0.6, "tough": 1.0, "small": 0.4},
	"shoveler": {"label": "shoveler", "many": "shoveler", "low": 11.0, "high": 20.0, "speed": 16.5, "groups": [1, 2, 2, 3, 4], "circles": [0, 1], "land": 0.8, "wave": 0.6, "spring": 14.0, "call": 0.4, "tough": 0.95, "small": 0.45},
	"tufted": {"label": "tufted duck", "many": "tufted duck", "low": 9.0, "high": 18.0, "speed": 21.0, "groups": [1, 2, 3, 4, 6, 9], "circles": [0, 0, 1], "land": 0.7, "wave": 0.0, "spring": 5.0, "call": 0.3, "tough": 1.15, "small": 0.5},
	"goldeneye": {"label": "goldeneye", "many": "goldeneye", "low": 13.0, "high": 27.0, "speed": 21.5, "groups": [1, 1, 2, 2, 3, 5], "circles": [0, 0, 1], "land": 0.6, "wave": 0.0, "spring": 7.0, "call": 0.0, "tough": 1.25, "small": 0.45},
	"greylag": {"label": "greylag goose", "many": "greylag geese", "low": 22.0, "high": 40.0, "speed": 17.0, "groups": [2, 3, 5, 7, 10, 14], "circles": [0, 1, 1], "land": 0.5, "wave": 0.0, "spring": 7.0, "call": 0.9, "tough": 2.0, "small": 0.05, "goose": true, "carry": 28.0},
	"pinkfoot": {"label": "pink-footed goose", "many": "pink-footed geese", "low": 30.0, "high": 48.0, "speed": 18.0, "groups": [5, 8, 12, 16, 20], "circles": [0, 1], "land": 0.35, "wave": 0.0, "spring": 8.0, "call": 1.0, "tough": 1.7, "small": 0.1, "goose": true, "carry": 28.0},
	"canada": {"label": "Canada goose", "many": "Canada geese", "low": 17.0, "high": 34.0, "speed": 16.5, "groups": [2, 3, 4, 6, 9, 14], "circles": [0, 1, 1], "land": 0.6, "wave": 0.0, "spring": 5.0, "call": 0.9, "tough": 2.3, "small": 0.0, "goose": true, "carry": 28.0},
	"whitefront": {"label": "white-fronted goose", "many": "white-fronted geese", "low": 26.0, "high": 44.0, "speed": 18.5, "groups": [3, 5, 7, 10], "circles": [0, 1], "land": 0.4, "wave": 0.7, "spring": 11.0, "call": 0.95, "tough": 1.6, "small": 0.1, "goose": true, "carry": 28.0},
}

class Fowl extends Match.Bird:
	var flock := {}
	var road: Curve3D
	var state := "fly"          # fly, water
	var landing := false
	var leaving := false
	var back := 0.0             # how far behind the leader, and how far to one side
	var lat := 0.0
	var lift := 0.0
	var wait := 0.0
	var beat := false           # close enough to be heard

var site := 0
var others := 5
var size := 18.0
var guns: Array[Dictionary] = []
var others_hits := 0
var luck := 1.0
var seen := 0
var swapped := false
var _next_flock := 10.0
var _sort_in := 0.0
var _dusk := 6.0

func _init() -> void:
	super()
	drive_seconds = FLIGHT_SECONDS
	time_left = FLIGHT_SECONDS
	var steel := Guns.steel_for(Config.gun, load_id)
	if steel == "":
		return
	swapped = steel != load_id
	use_load(steel)

func set_up(which: int, how_many: int) -> void:
	site = clampi(which, 0, SITES.size() - 1)
	others = clampi(how_many, LEAST_GUNS, MOST_GUNS)
	size = SITES[site]["size"]
	guns.clear()
	for i in range(1, others + 1):
		guns.append({"pos": _round(TAU * i / (others + 1), size + 4.0), "wait": 0.0, "shells": 3, "sound": ["semi", "semi", "shotgun", "sidebyside"].pick_random(), "tone": randf_range(0.95, 1.05)})

## A point on a circle round the water. Angle 0 is your bank.
func _round(angle: float, far: float, up := 0.0) -> Vector3:
	return Vector3(sin(angle) * far, up, cos(angle) * far)

func _add_water() -> void:
	# Small waves on your own bank, and along it to each side.
	for a in [0.0, -0.9, 0.9]:
		_stream.append(Sfx.loop_at("lapping", _round(a, size - 1.0), -9.0, 5.0, 1.0 + a * 0.05))

func begin(_start := 0) -> void:
	pos = spot() + Vector3(-5.0, 0, 18.0)
	dog_pos = spot()
	var lead := " Lead is not allowed for duck and geese, so you have been given %s." % shell["name"] if swapped else ""
	Speech.now("%s, evening flight, with %d other guns hidden around the water. %s You have the %s.%s Your dog is waiting at your hide, ahead of you on the bank. Walk to the bark, or press N to go straight there." % [
		SITES[site]["name"], others, SITES[site]["about"], gun_text(), lead])

func spot() -> Vector3:
	return _round(0.0, size + 4.0)

func _info(kind: String) -> Dictionary:
	return FOWL[kind]

## How far this gun and cartridge will bring down this kind of bird.
func _range(b: Match.Bird) -> float:
	return clampf(gun["reach"].max() * shell["power"] / sqrt(FOWL[b.kind]["tough"]) * 0.98, 22.0, 60.0)

func in_reach(b: Match.Bird) -> bool:
	return not b.shot and b.pos.distance_to(muzzle()) < _range(b) and elevation(b) > SAFE_PITCH

# ------------------------------------------------------------- walking about

func _is_water(p: Vector3) -> bool:
	return Vector2(p.x, p.z).length() < size

func surface_at(p: Vector3) -> String:
	var r := Vector2(p.x, p.z).length()
	if r < size:
		return "water"
	return "dirt" if r < size + 2.0 else "grass"

func _surface_name(s: String) -> String:
	return {"water": "Water's edge.", "grass": "Bank."}.get(s, "")

func _peg_near() -> int:
	return 0

func _may_go(to: Vector3) -> bool:
	var r := Vector2(to.x, to.z).length()
	if phase == "drive" and to.distance_to(spot()) > 8.0:
		_blocked("Stay hidden until the flight is over.", "")
		return false
	if r < size - 2.5 and r < Vector2(pos.x, pos.z).length():
		_blocked("Too deep. Send your dog.", "")
		return false
	if r > size + 48.0:
		_blocked("Fence. The water is behind you.", "hedge")
		return false
	return true

func _arrive() -> void:
	_at_peg = true
	Speech.now("Your hide. The water is in front of you. Press Enter when you are ready for the flight.")

func where_is_peg() -> void:
	Speech.now("You are in your hide." if pos.distance_to(spot()) < 3.0 else "Your hide is %s." % _direction(spot()))

func where_am_i() -> void:
	var facing: String = ["the water", "along the bank to the right", "away from the water", "along the bank to the left"][posmod(roundi(yaw / 90.0), 4)]
	Speech.now("Facing %s. Gun raised %d degrees. Your hide is %s." % [facing, roundi(pitch), _direction(spot()) if pos.distance_to(spot()) > 3.0 else "here"])

# ---------------------------------------------------------------- the flight

func _start_drive() -> void:
	phase = "drive"
	pos = _stand()
	yaw = 0.0
	pitch = 30.0
	time_left = drive_seconds
	chamber = _full()
	reload_left = 0.0
	_said.clear()
	# Some evenings hardly anything comes. Some evenings they never stop.
	var r := randf()
	if r < 0.2:
		luck = randf_range(0.2, 0.45)
	elif r < 0.7:
		luck = randf_range(0.65, 1.25)
	else:
		luck = randf_range(1.4, 2.4)
	_next_flock = randf_range(8.0, 40.0) / clampf(luck, 0.5, 1.5)
	Speech.now("Loaded and hidden. The light is going. Keep still and listen.")

func _run_drive(dt: float) -> void:
	time_left -= dt
	for mark in [[60.0, "One minute of light left."], [300.0, "Five minutes of light left."]]:
		if time_left < mark[0] and drive_seconds > mark[0] and not _said.has(mark[1]):
			_said[mark[1]] = _clock
			Speech.queue(mark[1])
	if time_left <= 0.0:
		_end_drive()
		return
	_next_flock -= dt
	if _next_flock <= 0.0 and time_left > 15.0:
		_send_flock(_choose_kind())
		_next_flock = _gap()
	for g in guns:
		_other_gun(g, dt)
	_sort_in -= dt
	if _sort_in <= 0.0:
		_sort_in = 0.25
		_nearest_wings()

## Few birds in good light, most as it gets properly dusk, then a tail of late ones.
func _busy() -> float:
	var p := 1.0 - time_left / drive_seconds
	return 0.45 + 1.15 * smoothstep(0.08, 0.45, p) - 0.8 * smoothstep(0.78, 1.0, p)

func _gap() -> float:
	var mean: float = drive_seconds / (SITES[site]["flocks"] * luck * _busy())
	return clampf(-log(maxf(randf(), 0.001)) * mean, 1.5, 150.0)

func _choose_kind() -> String:
	var table: Dictionary = SITES[site]["birds"]
	var total := 0
	for k in table:
		total += table[k]
	var r := randi() % total
	for k in table:
		r -= table[k]
		if r < 0:
			return k
	return "mallard"

func _send_flock(kind: String) -> Array:
	var info: Dictionary = FOWL[kind]
	var n: int = info["groups"].pick_random()
	var goose: bool = info.get("goose", false)
	var lands: bool = randf() < info["land"]
	var road := _road(info, lands)
	var flock := {"kind": kind, "id": _next_id, "size": n, "alarmed": false, "let_in": randf() < 0.3}
	var speed: float = info["speed"] * level["speed"] * randf_range(0.92, 1.08)
	var out := []
	seen += n
	for i in n:
		var b := Fowl.new()
		b.kind = kind
		b.label = info["label"]
		b.flock = flock
		b.road = road
		b.landing = lands
		b.speed = speed
		b.wave = info["wave"]
		b.phase = randf() * TAU
		b.chatty = 1.0 / pow(n, 0.55)
		b.call_in = randf_range(0.0, 3.0)
		b.id = _next_id
		_next_id += 1
		if goose:
			# A skein: a V with the leader at the point.
			b.lat = (1.0 if i % 2 else -1.0) * ceilf(i / 2.0) * 2.6 + randf_range(-0.4, 0.4)
			b.back = ceilf(i / 2.0) * 3.0 + randf_range(-0.5, 0.5)
			b.lift = randf_range(-0.6, 0.6)
		elif i > 0:
			var loose := 1.6 if kind == "teal" else 2.6
			b.lat = randf_range(-1.0, 1.0) * loose * sqrt(n)
			b.back = randf_range(0.5, 2.2) * loose * sqrt(n)
			b.lift = randf_range(-1.5, 1.5)
		b.pos = _path(b, 0.0)
		b.vel = (_path(b, 1.0) - b.pos) * speed
		birds.append(b)
		out.append(b)
	return out

## The way a flock comes: over one of the guns, then straight on, or round and down on to the water.
func _road(info: Dictionary, lands: bool) -> Curve3D:
	var h := randf_range(info["low"], info["high"])
	if info.get("goose", false) and not lands and randf() < 0.2:
		h += randf_range(12.0, 25.0)          # some skeins are simply too high
	var over: Vector3 = spot() if randf() < 0.55 else guns.pick_random()["pos"]
	var a := atan2(over.x, over.z)
	var from := a + randf_range(-0.7, 0.7)     # in over the gun's shoulder
	if randf() < 0.4:
		from = a + PI + randf_range(-0.8, 0.8)  # or from across the water
	var start := _round(from, size + 175.0, h + randf_range(2.0, 12.0))
	var via := over + Vector3(randf_range(-11, 11), h, randf_range(-11, 11))
	var points := [start, via]
	if not lands:
		var on := via - start
		on.y = 0.0
		on = on.normalized()
		points.append(via + on * 60.0)
		points.append(via + on * (size * 2.0 + 190.0) + Vector3(0, 4, 0))
		return _curve(points)
	var turns: int = info["circles"].pick_random()
	if turns > 0:
		var way := 1.0 if randf() < 0.5 else -1.0
		var wide := maxf(size + randf_range(-5.0, 7.0), 27.0)
		var low := maxf(h * randf_range(0.55, 0.8), 13.0)
		var steps := turns * 12 + randi_range(-3, 4)
		var angle := atan2(via.x, via.z)
		for i in range(1, steps + 1):
			points.append(_round(angle + way * i * TAU / 12.0, wide, lerpf(h, low, float(i) / steps)))
	var last: Vector3 = points[-1]
	var down := _round(randf() * TAU, size * randf_range(0.1, 0.65), 0.3)
	points.append(last.lerp(down, 0.6) + Vector3(0, last.y * 0.05, 0))
	points.append(down)
	return _curve(points)

func _curve(points: Array) -> Curve3D:
	var c := Curve3D.new()
	c.bake_interval = 1.0
	for i in points.size():
		var before: Vector3 = points[maxi(i - 1, 0)]
		var after: Vector3 = points[mini(i + 1, points.size() - 1)]
		var here: Vector3 = points[i]
		var t := (after - before).normalized()
		# Handles follow the nearer neighbour, so a long straight does not swing wide.
		c.add_point(here, -t * here.distance_to(before) / 3.0, t * here.distance_to(after) / 3.0)
	return c

func _path(b: Match.Bird, along: float) -> Vector3:
	var f := b as Fowl
	var on := along - f.back
	var total := f.road.get_baked_length()
	var p := f.road.sample_baked(clampf(on, 0.0, total), true)
	# Heading is taken over a few metres so a wide skein swings round smoothly.
	var ahead := f.road.sample_baked(clampf(on + 9.0, 1.0, total), true) - f.road.sample_baked(clampf(on - 9.0, 0.0, total - 1.0), true)
	ahead.y = 0.0
	ahead = ahead.normalized() if ahead.length() > 0.01 else Vector3.FORWARD
	if on < 0.0:
		p += ahead * on
	var side := Vector3(-ahead.z, 0, ahead.x)
	p += side * (f.lat + sin(f.phase + along * 0.16) * f.wave * clampf(along / 12.0, 0.0, 1.0))
	p.y = maxf(p.y + f.lift, 0.3)
	return p

func _advance(b: Match.Bird, dt: float) -> bool:
	var f := b as Fowl
	if f.state == "water":
		f.wait -= dt
		if f.wait <= 0.0:
			_take_off(f)
		return true
	var left := f.road.get_baked_length() + f.back - f.gone
	# Coming in to land they set their wings and lose speed.
	var slow := lerpf(0.45, 1.0, clampf(left / 45.0, 0.0, 1.0)) if f.landing else 1.0
	f.gone += f.speed * slow * dt
	# Birds on the outside of a turn fly a little faster, but only a little.
	var p := f.pos.move_toward(_path(f, f.gone), f.speed * 1.4 * dt)
	f.vel = (p - f.pos) / dt
	f.pos = p
	if f.gone < f.road.get_baked_length() + f.back:
		return true
	if not f.landing:
		return false
	f.state = "water"
	f.landing = false
	f.vel = Vector3.ZERO
	f.pos.y = 0.3
	f.wait = randf_range(15.0, 70.0)
	Sfx.release(f.wings)
	f.wings = null
	Sfx.at("land_goose" if _goose(f) else "land_duck", f.pos, 2.0, 10.0, randf_range(0.93, 1.07))
	return true

func _goose(b: Match.Bird) -> bool:
	return FOWL[b.kind].get("goose", false)

## Up off the water and away over somebody's head.
func _take_off(f: Fowl) -> void:
	var over: Vector3 = spot() if randf() < 0.4 else guns.pick_random()["pos"]
	var d := over + Vector3(randf_range(-9, 9), 0, randf_range(-9, 9)) - f.pos
	d.y = 0.0
	var far := maxf(d.length(), 8.0)
	d = d.normalized()
	var up: float = FOWL[f.kind]["spring"]
	Sfx.at("lift_goose" if _goose(f) else "lift_duck", f.pos, 2.0, 11.0, randf_range(0.94, 1.06))
	_new_road(f, [f.pos, f.pos + d * far * 0.4 + Vector3(0, up * 0.7, 0), f.pos + d * (far + 6.0) + Vector3(0, up + 6.0, 0), f.pos + d * (far + 210.0) + Vector3(0, up + 22.0, 0)])

func _new_road(f: Fowl, points: Array) -> void:
	f.road = _curve(points)
	f.state = "fly"
	f.landing = false
	f.leaving = true
	f.gone = 0.0
	f.back = 0.0
	f.lat = 0.0
	f.lift = 0.0

## A shot goes off. Birds nearby flare: they jump upwards and turn away from it.
func _alarm(at: Vector3) -> void:
	var spooked := {}
	for b in birds:
		var flock: Dictionary = (b as Fowl).flock
		if not flock["alarmed"] and not spooked.has(flock["id"]) and b.pos.distance_to(at) < 75.0:
			# Close to the shot nearly all flare. Further off, some keep coming.
			spooked[flock["id"]] = randf() < lerpf(0.9, 0.3, clampf((b.pos.distance_to(at) - 25.0) / 45.0, 0.0, 1.0))
	for b in birds:
		var f := b as Fowl
		if not spooked.get(f.flock["id"], false) or f.leaving:
			continue
		f.flock["alarmed"] = true
		if f.state == "water":
			f.wait = minf(f.wait, randf_range(0.1, 1.8))
			continue
		var ahead := Vector3(f.vel.x, 0, f.vel.z).normalized()
		var away := Vector3(f.pos.x - at.x, 0, f.pos.z - at.z).normalized()
		var d := (ahead * 0.9 + away * 0.5 + Vector3(randf_range(-0.35, 0.35), 0, randf_range(-0.35, 0.35))).normalized()
		var up: float = FOWL[f.kind]["spring"] * randf_range(0.8, 1.2)
		f.speed *= 1.15
		_new_road(f, [f.pos, f.pos + ahead * 6.0 + d * 8.0 + Vector3(0, up * 0.45, 0), f.pos + d * 48.0 + Vector3(0, up, 0), f.pos + d * 240.0 + Vector3(0, up + 10.0, 0)])

func fire(trigger := 0) -> void:
	if phase != "drive":
		Speech.now("No shooting until the flight starts." if phase == "walk" else "The flight is over. No more shooting.")
		return
	var before := shots
	super.fire(trigger)
	if shots > before:
		_alarm(pos)

## The guns in the other hides leave birds that are nearer to you than to them, and let some
## flocks come right in and settle.
func _other_gun(g: Dictionary, dt: float) -> void:
	g["wait"] -= dt
	if g["wait"] > 0.0:
		return
	var eye: Vector3 = g["pos"] + Vector3(0, 1.5, 0)
	for b in birds:
		var f := b as Fowl
		var far := f.pos.distance_to(eye)
		if f.state != "fly" or far > 37.0 or f.pos.y < 8.0 or f.flock["let_in"] or far > f.pos.distance_to(muzzle()):
			continue
		var near := eye.distance_to(muzzle()) < 60.0
		if near:
			Sfx.at(g["sound"], eye, -2.0, 11.0, g["tone"], true)
		else:
			Sfx.at("gun_far", eye, 4.0, 24.0, g["tone"], true)
		g["shells"] -= 1
		g["wait"] = randf_range(0.6, 1.1)
		if g["shells"] <= 0:
			g["shells"] = 2 if g["sound"] in ["shotgun", "sidebyside"] else 3
			g["wait"] = randf_range(4.0, 8.0)
		if randf() < (0.14 if _goose(f) else 0.26):
			others_hits += 1
			_drop(f, false)
		_alarm(g["pos"])
		return

## Only the closest birds get a wing sound, so a big skein does not use every voice.
func _nearest_wings() -> void:
	var near := birds.filter(func(b): return b.state == "fly")
	near.sort_custom(func(a, b): return a.pos.distance_squared_to(pos) < b.pos.distance_squared_to(pos))
	for i in near.size():
		var f := near[i] as Fowl
		f.beat = i < 9
		if not f.beat and f.wings:
			Sfx.release(f.wings)
			f.wings = null

func _hears_wings(b: Match.Bird, far: float) -> bool:
	return b.beat and b.state == "fly" and far < 85.0

func _on_ground(p: Vector3) -> Vector3:
	return Vector3(p.x, 0, p.z).limit_length(size + 60.0)

func _landed(p: Vector3) -> void:
	if _is_water(p):
		Sfx.at("drop_water", p, 2.0, 13.0, randf_range(0.93, 1.07))
	else:
		super._landed(p)

func _end_drive() -> void:
	for b in birds:
		Sfx.release(b.wings)
	birds.clear()
	phase = "final"
	history.append({"hits": hits, "shots": shots, "friend": 0})
	var text := ("It is too dark to shoot. The flight is over." if time_left <= 0.0 else "You unload and pack up early.") + " You shot %s with %s. The other guns shot %d between them." % [_count(hits, "bird"), _count(shots, "shot"), others_hits]
	if time_left <= 0.0 and seen < 40:
		text += " A quiet night."
	elif seen > 200:
		text += " What a night. They never stopped coming."
	var lying := downs.size() + falling.size() + (1 if dog_state == "out" and not dog_bird.is_empty() else 0)
	if lying > 0:
		text += " %s still to pick up. Press Q to send your dog." % _count(lying, "bird")
	Speech.now(text + " Press Enter to finish.")

## Leaving early, from the pause menu.
func pack_up() -> void:
	if phase == "drive":
		_end_drive()
	else:
		_finish_day()

func _finish_day() -> void:
	phase = "over"
	day_over.emit({"mode": "flight", "hits": hits, "shots": shots, "picked": picked, "low": low_shots, "kinds": by_kind, "history": [], "online": false,
		"site": SITES[site]["name"], "guns": others, "others": others_hits, "seen": seen})

# --------------------------------------------------------------- dusk and help

func _countryside(dt: float) -> void:
	_dusk -= dt
	if _dusk > 0.0:
		return
	_dusk = randf_range(9.0, 26.0)
	var late := 1.0 - time_left / drive_seconds
	var a := randf() * TAU
	if randf() < 0.3:
		Sfx.at("dusk_coot", _round(a, size * 0.7, 0.3), -4.0, 14.0)
	elif randf() < 0.25 + late * 0.55:
		Sfx.at("dusk_owl", _round(a, size + randf_range(40, 110), 8), 0.0, 26.0, randf_range(0.97, 1.03))
	elif randf() < 0.6:
		Sfx.at("dusk_curlew", _round(a, size + randf_range(30, 110), 25), 0.0, 26.0, randf_range(0.97, 1.03))
	else:
		Sfx.at("rooks", _round(a, size + 110, 20), -4.0, 28.0)

func call_bird() -> void:
	var near: Fowl = null
	for b in birds:
		if near == null or b.pos.distance_to(pos) < near.pos.distance_to(pos):
			near = b as Fowl
	if near == null or near.pos.distance_to(pos) > 160.0:
		Speech.now("Nothing near yet.")
		return
	var n := birds.filter(func(b): return b.flock == near.flock).size()
	var who: String = "%d %s" % [n, FOWL[near.kind]["many"]] if n > 1 else String(near.label).capitalize()
	var d := near.pos - muzzle()
	var a := wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)
	if near.state == "water":
		Speech.now("%s on the water, %s, %d metres." % [who, side_name(a), roundi(d.length())])
		return
	var high := " Too far to shoot." if d.length() > _range(near) else ""
	Speech.now("%s, %s, %d up, %d metres.%s" % [who, side_name(a), roundi(elevation(near)), roundi(d.length()), high])

func status() -> void:
	var score := "%s, %s. %d down to pick up." % [_count(hits, "bird"), _count(shots, "shot"), downs.size()]
	if phase == "drive":
		Speech.now("%d minutes %d seconds of light left. %s %s loaded." % [int(time_left) / 60, int(time_left) % 60, score, _count(loaded(), "cartridge")])
	else:
		Speech.now(score)
