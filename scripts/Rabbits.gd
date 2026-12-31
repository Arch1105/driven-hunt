class_name Rabbits
extends Match
## Rabbit stalking with a rifle on a summer evening. Rabbits feed, sit up, chase and leap around their
## warrens. They hear, see and smell you, and go to ground when they have had enough.
## You start at the gate, with the ground stretching away towards -Z.

const PLACES := [
	{"name": "Warren Hill", "about": "Short grass on a hillside with sheep and skylarks. Quiet to walk on, and you can see a long way, with only a few gorse bushes to hide behind.", "ground": "grass", "rabbits": 12, "warrens": 6, "sight": 105.0, "cover": "gorse",
		"sound": ["amb_hill"], "life": [["skylark", 5], ["sheep", 5], ["pipit", 3], ["curlew", 2], ["buzzard", 1], ["lapwing", 1]]},
	{"name": "Barley field", "about": "Along the edge of the barley, with quail and yellowhammers calling. The dry stalks are noisy underfoot.", "ground": "straw", "rabbits": 14, "warrens": 6, "sight": 78.0, "cover": "tall barley",
		"sound": ["amb_barley"], "life": [["yellowhammer", 5], ["cornbunting", 4], ["skylark", 3], ["quail", 3], ["swallow", 2]]},
	{"name": "Wood edge", "about": "Rough grass beside an old wood, with blackbirds singing. Brambles to hide in, but dead leaves in places.", "ground": "grass", "rabbits": 12, "warrens": 6, "sight": 84.0, "cover": "brambles",
		"sound": ["amb_edge"], "life": [["blackbird", 5], ["robin", 4], ["wren", 3], ["pigeon", 3], ["jay", 1], ["woodpecker", 1], ["owl", 1]]},
	{"name": "Sand dunes", "about": "Dunes by the sea. Soft sand is quiet to stalk on, but you cannot see far, and there are eight warrens to watch.", "ground": "sand", "rabbits": 16, "warrens": 8, "sight": 72.0, "cover": "marram grass",
		"sound": ["amb_dunes"], "life": [["gull", 5], ["oystercatcher", 4], ["redshank", 2], ["skylark", 3], ["pipit", 1]]},
]
## What to say, and how many minutes. 0 is no limit.
const TIMES := [["10 minutes", 10], ["20 minutes", 20], ["No time limit. Stay as long as you like", 0]]
const EDGE := 135.0
const GRAVITY := 9.8

enum {STAND, KNEEL, LIE, SIT, RIDE, BACK}      # sitting is for the high seats in deer stalking, riding for the safari, and back is behind your friend
const POSTURE := ["standing", "kneeling", "lying down", "up in a high seat", "riding an ATV", "on the back of the ATV"]
const EYE := [1.5, 0.9, 0.35, 4.2, 1.5, 1.7]
const PACE := [2.0, 1.0, 0.5, 0.0, 0.0, 0.0]
const SEES := [1.0, 0.92, 0.7, 1.3, 1.0, 1.0]      # how far you can see, compared with standing
const QUIET := [1.0, 0.45, 0.16, 0.12, 1.0, 1.0]        # how much of you can be heard and seen
const SWAY := [0.95, 0.42, 0.12, 0.2, 1.0, 0.6]        # degrees the rifle wanders

const LOUD := {"grass": 1.0, "straw": 1.55, "leaves": 1.7, "sand": 0.6}
const AIMING := [{"tol": 3.4, "wary": 0.7}, {"tol": 2.0, "wary": 1.0}, {"tol": 1.3, "wary": 1.25}]

class Rabbit extends Match.Bird:
	var home := {}
	var state := "feed"        # feed, move, sit, chase, bolt
	var wait := 3.0            # seconds until it thinks again
	var fear := 0.0
	var face := 0.0            # radians, the way it is pointing
	var goal := Vector3.ZERO
	var bounds := 0            # hops left in this move
	var air := 0.0             # seconds into the present bound
	var air_time := 0.0        # length of it. 0 means feet on the ground
	var ground := Vector3.ZERO
	var fwd := 0.0             # metres a second along the ground in this bound
	var rest := 0.0
	var after = null           # the rabbit it is chasing
	var eat = null
	var stay := 60.0           # seconds before it goes home
	var told := "feed"         # the state the other player was last told about

var place := 0
var warrens: Array[Dictionary] = []
var covers: Array[Vector3] = []         # places to hide
var rising: Array[Dictionary] = []      # rabbits just about to pop out
var again: Array[Dictionary] = []       # shot rabbits, until another takes the hole
var stance := STAND
var wind := 0.0                         # the way the wind blows, radians
var bullets: Array[Dictionary] = []
var seen := 0
var furthest := 0
var hopping := 0                        # shot while running or in the air
var _known := {}
var _breath := 5.0                      # seconds of held breath left
var _holding := false
var _puff := 0.0                        # out of breath from running
var _tune: Dictionary
var _sort_in := 0.0
var _noise := 0.0
var _people: Array[Dictionary] = []     # everybody the rabbits may notice
var _off_mark := Vector2.ZERO            # how far right and high the bullet was, where 1 is the edge of the mark
var _claims := {}                       # how each shot rabbit was hit, until the host agrees
var _creep_wait := 0.0
var _mag_cues: Array = []
var _how_many := 0
var _pop_in := 5.0                      # until something comes out of a warren somewhere
var _last_pop := 0
var _hid := false
var _left_warren := 0                   # so N goes on round, not straight back
var _asked := {}                        # the last place you asked about

func _init() -> void:
	super()
	_take_rifle()
	chamber = _full()
	use_level(Config.difficulty)
	_click_scale = [14.0, 7.0, 45.0]

func _take_rifle() -> void:
	gun = Rifles.LIST[Config.rifle]
	load_id = Config.rifle_load
	shell = Rifles.LOADS[load_id]

func _my_rifle() -> int:
	return Config.rifle

func _known_rifle(which: int, with_load: String) -> bool:
	return which >= 0 and which < Rifles.LIST.size() and Rifles.LOADS.has(with_load)

func _shot_sound(which: int, with_load: String) -> String:
	return Rifles.sound(which, with_load)

func _shot_noise(which: int, with_load: String) -> float:
	return Rifles.noise(which, with_load)

func use_level(n: int) -> void:
	super(n)
	if not gun.has("bore") or not shell.has("reach"):
		return          # the rifle has not been picked up yet
	_tune = AIMING[n]
	level = level.duplicate()
	level["tol"] = _tune["tol"] * gun["tol"] * shell.get("tol", 1.0)

func set_up(where: int, how_long: int) -> void:
	place = clampi(where, 0, PLACES.size() - 1)
	set_minutes(how_long)

func _place() -> Dictionary:
	return PLACES[place]

func _add_water() -> void:
	_scene()

func begin(_start := 0) -> void:
	pos = Vector3(2.0 * _side() if online else 0.0, 0, 60)
	friend_pos = Vector3(-pos.x, 0, 60)
	dog_pos = pos + Vector3(1, 0, 0.6)
	yaw = 0.0
	pitch = -1.5
	if in_charge():
		_lay_out()
	if not online:
		_start_drive()
		return
	Speech.now("%s. Waiting for %s to get there." % [_place()["name"], Net.friend])
	if not Net.host:
		Net.send("ready_up")

## The guest has arrived, so tell them where everything is and start.
func _on_friend_ready() -> void:
	if phase != "walk" or not Net.host:
		return
	var at := PackedVector3Array()
	for w in warrens:
		at.append(w["pos"])
	Net.send("tell", ["land", [wind, at, PackedVector3Array(covers)]])
	Net.send("start_drive")
	_start_drive()

func _lay_out() -> void:
	wind = randf() * TAU
	var luck := randf_range(0.65, 1.35)
	var n: int = _place()["warrens"]
	var tries := 0
	while warrens.size() < n and tries < 400:
		tries += 1
		var p := Vector3(randf_range(-105, 105), 0, randf_range(-110, 45))
		if p.distance_to(pos) < 45.0 or warrens.any(func(w): return w["pos"].distance_to(p) < 52.0):
			continue
		warrens.append(_warren(p))
	_how_many = roundi(_place()["rabbits"] * luck)
	# Somewhere to hide within range of each warren, though not always on the right side for the wind.
	for w in warrens:
		for i in 60:
			var c: Vector3 = w["pos"] + Vector3(0, 0, randf_range(24.0, 40.0)).rotated(Vector3.UP, randf() * TAU)
			if absf(c.x) < EDGE - 4.0 and absf(c.z) < EDGE - 4.0 and not warrens.any(func(o): return o["pos"].distance_to(c) < 20.0):
				covers.append(c)
				break

## stock is how many are underground. shy is how long they are too frightened to come up.
func _warren(p: Vector3) -> Dictionary:
	return {"pos": p, "number": warrens.size() + 1, "stock": 0, "shy": 0.0}

func _start_drive() -> void:
	phase = "drive"
	run_time = 0.0
	time_left = drive_seconds
	if in_charge():
		for i in _how_many:
			warrens[i % warrens.size()]["stock"] += 1
		# Only one or two out to begin with.
		for i in randi_range(0, 2):
			var home: Dictionary = warrens.pick_random()
			if home["stock"] > 0:
				home["stock"] -= 1
				_come_up(home, true)
		_pop_in = randf_range(3.0, 9.0)
	var left := "Stay as long as you like, and press Escape to pack up." if endless() else "You have %d minutes before dark." % roundi(drive_seconds / 60.0)
	var hello := "You and %s are after the same rabbits. Most rabbits wins. " % Net.friend if online else ""
	Speech.now(hello + "%s. %s You have the %s, with %s, loaded. The wind is blowing %s. %s There are %d warrens, and rabbits can pop out of any of them, so keep listening. F checks the warrens you can see, N creeps to the next one, H finds somewhere to hide, and Z lies down." % [
		_place()["name"], _place()["about"], gun["name"], shell["name"], _wind_side(), left, warrens.size()])
	_say_friend_gun()

func gun_text() -> String:
	return "%s, %s" % [gun["name"], shell["name"]]

func spot() -> Vector3:
	return pos

func muzzle() -> Vector3:
	return pos + Vector3(0, EYE[stance], 0)

func surface_at(p: Vector3) -> String:
	# Drifts of dead leaves blown out from the wood.
	if place == 2 and sin(p.x * 0.13) + sin(p.z * 0.17) > 1.25:
		return "leaves"
	return _place()["ground"]

func _surface_name(s: String) -> String:
	return "Dead leaves." if s == "leaves" else ""

# ---------------------------------------------------------------- moving about

func _may_go(to: Vector3) -> bool:
	if absf(to.x) > EDGE or absf(to.z) > EDGE:
		_blocked("Fence. This is the edge of the ground.", "hedge")
		return false
	return true

func _pace_now(fast: bool) -> float:
	return 5.0 if fast else PACE[stance]

func _loudness(s: String) -> float:
	return LOUD[s]

func _walk(dt: float) -> void:
	_noise = 0.0
	_puff = maxf(0.0, _puff - dt * 0.12)
	if _holding:
		_breath -= dt
		if _breath <= 0.0:
			_holding = false
			Speech.queue("Breathe.")
	else:
		_breath = minf(5.0, _breath + dt * 1.2)
	if move_in.length() < 0.15:
		_step = minf(_step + dt, 0.45)
		return
	_holding = false
	var a := deg_to_rad(yaw)
	var way := (Vector3(sin(a), 0, -cos(a)) * move_in.y + Vector3(cos(a), 0, sin(a)) * move_in.x).limit_length(1.0)
	var fast := running and stance == STAND
	var speed := _pace_now(fast)
	var to := pos + way * speed * dt
	if not _may_go(to):
		return
	pos = to
	if fast:
		_puff = minf(1.0, _puff + dt * 0.3)
	var s := surface_at(pos)
	_noise = _loudness(s) * QUIET[stance] * (2.6 if fast else 1.0)
	if s != _surface:
		var first := _surface == ""
		_surface = s
		if not first and _surface_name(s) != "":
			Speech.queue(_surface_name(s))
	_step += dt * speed / [0.85, 0.6, 0.5, 0.5][stance]
	if _step >= 1.0:
		_step = 0.0
		Sfx.flat("stance" if stance == LIE else "step_" + s, -9.0 if stance == STAND else -15.0, randf_range(-0.12, 0.12), randf_range(0.93, 1.07))

## Low down beside a bush you are very hard to see.
func hidden(p: Vector3, low: int) -> bool:
	return low == SIT or (low != STAND and covers.any(func(c): return Vector2(c.x - p.x, c.z - p.z).length() < 3.0))

func _notice_cover() -> void:
	var now := hidden(pos, stance)
	if now != _hid:
		_hid = now
		if stance != SIT:
			Speech.queue("Hidden in the %s." % _zone(pos)["cover"] if now else "Out of cover.")

## Tells you where something is. Press the same key again to turn and face it.
func _ask(what: String, p: Vector3, more := "") -> void:
	if _asked.get("what", "") == what and _asked["pos"] == p and _clock - _asked["at"] < 10.0:
		var d := p - pos
		yaw = rad_to_deg(atan2(d.x, -d.z))
		_yaw_v = 0.0
		Speech.now("Facing the %s, %d metres." % [what, roundi(Vector2(d.x, d.z).length())])
		_asked["at"] = -99.0
		return
	_asked = {"what": what, "pos": p, "at": _clock}
	Speech.now("%s, %s.%s" % [what.left(1).to_upper() + what.substr(1), _direction(p), more])

func _nearest(list: Array) -> Vector3:
	var best: Vector3 = list[0]
	for p in list:
		if p.distance_to(pos) < best.distance_to(pos):
			best = p
	return best

## The H key.
func find_hide() -> void:
	if covers.is_empty() or phase != "drive":
		return
	var c := _nearest(covers)
	if hidden(pos, KNEEL):
		Speech.now("You are beside the %s. %s" % [_place()["cover"], "You are hidden." if stance != STAND else "Kneel or lie down to hide."])
	else:
		_ask(_place()["cover"], c, " Kneel or lie down there to hide.")

func set_stance(to: int) -> void:
	stance = to
	Sfx.flat("stance", -8.0, 0.0, [1.15, 1.05, 0.95][to])
	Speech.now(["Standing. The rifle is unsteady.", "Kneeling. Steadier, and harder to see.", "Lying down. The rifle is steady."][to])

func lie_down() -> void:
	set_stance(STAND if stance == LIE else LIE)

func kneel() -> void:
	set_stance(STAND if stance == KNEEL else KNEEL)

## The B key goes round all three.
func select_barrel() -> void:
	set_stance((stance + 1) % 3)

## N creeps round to the nearest warren you are not already watching, with the wind in your face.
func go_to_peg() -> void:
	if phase != "drive":
		return
	var best := {}
	for w in warrens:
		if pos.distance_to(w["pos"]) > 46.0 and w["number"] != _left_warren and (best.is_empty() or pos.distance_to(w["pos"]) < pos.distance_to(best["pos"])):
			best = w
	if _creep_wait > 0.0 and not best.is_empty():
		Speech.now("You have only just moved. Wait %d seconds." % ceili(_creep_wait))
		return
	if best.is_empty():
		return
	var here := warrens.filter(func(w): return pos.distance_to(w["pos"]) <= 46.0)
	_left_warren = here[0]["number"] if not here.is_empty() else 0
	var down := Vector3(sin(wind), 0, -cos(wind))
	var far: float = clampf(shell["reach"] * 0.62, 24.0, 42.0)
	var to := Vector3.ZERO
	# Straight down the wind if there is room, or as near to it as the fence allows.
	for turn in [0.0, 0.5, -0.5, 1.0, -1.0, 1.5, -1.5, 2.2, -2.2, PI]:
		to = best["pos"] + down.rotated(Vector3.UP, turn) * far
		if absf(to.x) < EDGE and absf(to.z) < EDGE and not warrens.any(func(w): return w["pos"].distance_to(to) < 20.0):
			break
	if online:
		to += down.cross(Vector3.UP) * 3.0 * _side()      # not on top of your friend
		_creep_wait = 20.0
	pos = Vector3(clampf(to.x, -EDGE + 1, EDGE - 1), 0, clampf(to.z, -EDGE + 1, EDGE - 1))
	dog_pos = pos + Vector3(1, 0, 0.6)
	var d: Vector3 = best["pos"] - pos
	yaw = rad_to_deg(atan2(d.x, -d.z))
	pitch = -1.5
	stance = KNEEL
	if not endless() and not online:
		time_left = maxf(time_left - 15.0, 1.0)
	_calm()
	if online and not Net.host:
		Net.send("ask", ["creep", [pos]])
	Sfx.flat("stance", -8.0)
	var side := _wind_side()
	Speech.now("You creep round to warren %d, %s. It is %d metres ahead, with %s. You are kneeling." % [best["number"], "with the wind in your face" if side == "into your face" else "with the wind blowing " + side, roundi(far), _out_text(best)])

func _out_text(w: Dictionary) -> String:
	var n := best_near(w)
	return "%s out" % _count(n, "rabbit") if n > 0 else "nothing out"

## Creeping round quietly is not noticed.
func _calm() -> void:
	for b in birds:
		b.fear = 0.0

func best_near(w: Dictionary) -> int:
	return birds.filter(func(b): return b.home == w and b.state != "bolt").size()

# ---------------------------------------------------------------- aiming

func hold_breath() -> void:
	if _holding:
		return
	if _breath < 2.0:
		Speech.now("Get your breath back first.")
		return
	_holding = true
	Speech.now("Holding.")

func start_or_continue() -> void:
	if phase == "final":
		_finish_day()
	else:
		hold_breath()

## The rifle never stays quite still. Lying down and holding your breath help most.
func _wander() -> Vector2:
	var much: float = SWAY[stance] * (1.0 + 1.6 * _puff) * (0.25 if _holding else 1.0) * level["tol"] / 2.0
	if move_in.length() > 0.15:
		much += 1.2
	return Vector2(sin(_clock * 1.7) + 0.6 * sin(_clock * 2.9 + 1.0), 0.8 * sin(_clock * 1.3 + 2.0) + 0.5 * sin(_clock * 3.3)) * much * 0.7

func gun_dir() -> Vector3:
	var w := _wander()
	return dir_of(yaw + w.x, pitch + w.y)

func lead_point(b: Bird) -> Vector3:
	return b.pos + b.vel * (b.pos.distance_to(muzzle()) / shell["speed"])

## How far you can pick one out from where you are. Lower down you see less.
func _sight() -> float:
	return _zone(pos)["sight"] * SEES[stance]

func can_see(b: Bird) -> bool:
	return b.pos.distance_to(muzzle()) < _sight()

func in_reach(b: Bird) -> bool:
	return not b.shot and b.pos.distance_to(muzzle()) < _range(b) and can_see(b)

## A far off animal is a smaller mark, so it needs a steadier rifle.
func _tol(b: Bird) -> float:
	return level["tol"] * clampf(pow(40.0 / maxf(b.pos.distance_to(muzzle()), 1.0), 0.45), 0.5, 1.15)

func _range(_b: Bird) -> float:
	return shell["reach"]

func _coming(b: Bird) -> bool:
	return not b.shot and b.pos.distance_to(muzzle()) < _range(b) + Config.click_range * 15.0 and can_see(b)

## Near rabbits count for more, so the clicks do not jump to one far away behind it.
func best_target(within := 180.0) -> Bird:
	var best: Bird = null
	var score := INF
	for b in birds:
		if in_reach(b):
			var e := error_to(b)
			var s := e + b.pos.distance_to(muzzle()) * 0.12
			if e < within and s < score:
				score = s
				best = b
	return best

func _aim(dt: float) -> void:
	var b := guide_target()
	var slow := 1.0
	if b:
		slow = lerpf(0.12, 1.0, clampf(error_to(b) / 22.0, 0.0, 1.0))
	var top: float = 80.0 * gun["swing"] * slow
	_yaw_v = _turn(_yaw_v, aim_in.x * top, dt)
	_pitch_v = _turn(_pitch_v, aim_in.y * top * 0.35, dt)
	yaw = wrapf(yaw + _yaw_v * dt, -180.0, 180.0)
	if level["auto_pitch"] and b:
		var d := lead_point(b) - muzzle()
		pitch = move_toward(pitch, rad_to_deg(atan2(d.y, Vector2(d.x, d.z).length())), 25.0 * dt)
	else:
		pitch += _pitch_v * dt
	var settle := minf(_recoil, 3.0 * dt)
	_recoil -= settle
	pitch = clampf(pitch - settle, -30.0, 30.0)

func _turn(v: float, want: float, dt: float) -> float:
	if absf(want) < 0.3:
		return 0.0
	if v * want < 0.0:
		v = 0.0
	if absf(v) < 4.0:
		v = signf(want) * minf(4.0, absf(want))
	return move_toward(v, want, (400.0 if absf(v) > absf(want) else 120.0) * dt)

# ---------------------------------------------------------------- shooting

func one_at_a_time() -> bool:
	return gun["type"] in ["lever", "pump"]

func fire(trigger := 0) -> void:
	if trigger == 1:
		hold_breath()
		return
	if phase != "drive":
		Speech.now("You have finished shooting." if phase == "final" else "Not started yet.")
		return
	if _friend_in_the_way():
		_once("friend", 1.5, "Do not shoot! %s is in front of your rifle." % Net.friend)
		return
	if _fire_wait > 0.0:
		return
	if reload_left > 0.0:
		if not one_at_a_time() or loaded() == 0:
			return
		reload_left = 0.0
	if loaded() == 0:
		Sfx.flat("dry", -4.0)
		_once("empty", 6.0, "Empty. Press R to reload.")
		return
	chamber[chamber.find(true)] = false
	_fire_wait = gun["wait"]
	if gun["action"] != "":
		_action = [0.06 if gun["type"] == "semi" else 0.3, gun["action"]]
	shots += 1
	drive_shots += 1
	var loud := _shot_noise(_my_rifle(), load_id)
	Sfx.flat(_shot_sound(_my_rifle(), load_id), 0.0 if loud > 30.0 else -5.0, 0.0, randf_range(0.98, 1.02))
	if online:
		Net.send("shot", [_my_rifle(), load_id])
	rumble.emit(clampf(gun["kick"] + 0.2, 0.2, 1.0), 0.12)
	var aimed := gun_dir()
	if rad_to_deg(asin(aimed.y)) > _safe_top():
		low_shots += 1
		_shot_note("Careful! There was no ground behind that shot to stop the bullet.")
	var target := best_target(25.0)
	if target:
		var far := target.pos.distance_to(muzzle())
		bullets.append({"in": far / shell["speed"], "from": muzzle(), "dir": aimed, "far": far, "b": target, "flying": _on_the_move(target)})
	else:
		var early := guide_target()
		if early and error_to(early) < _tol(early) * 1.5:
			_shot_note("Too far for that rifle.", early)
		bullets.append({"in": 60.0 / shell["speed"], "from": muzzle(), "dir": aimed, "far": 60.0, "b": null, "flying": false})
	pitch += gun["kick"]
	_recoil += gun["kick"]
	_shot_heard(loud, pos)

## Above this, the bullet has no ground behind it.
func _safe_top() -> float:
	return 3.0

func _on_the_move(b: Bird) -> bool:
	return (b as Rabbit).state in ["bolt", "chase"] or b.pos.y > 0.35

func _off_the_ground(b: Bird) -> bool:
	return b.pos.y > 0.3

func _ground_y(_p: Vector3) -> float:
	return 0.0

func _friend_in_the_way() -> bool:
	if not online:
		return false
	var d := friend_pos - pos
	d.y = 0.0
	return d.length() > 1.0 and d.length() < 200.0 and absf(wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)) < 7.0

## Your friend's own rifle, heard from wherever they are.
func _friend_bang(which: int, with_load: String) -> void:
	if not _known_rifle(which, with_load):
		return
	var loud := _shot_noise(which, with_load)
	Sfx.at(_shot_sound(which, with_load), friend_pos + Vector3(0, EYE[friend_posture], 0), 0.0, 16.0 if loud > 30.0 else 5.0, randf_range(0.98, 1.02), true)
	_shot_heard(loud, friend_pos)

## The bullet takes time to get there, and the rabbit may have moved by then.
func _strike(s: Dictionary) -> void:
	var b := s["b"] as Rabbit
	if b == null or b.shot or not birds.has(b):
		_dust(s)
		return
	var to := b.pos - (s["from"] as Vector3)
	var err := rad_to_deg((s["dir"] as Vector3).angle_to(to))
	var tol := _tol(b)
	var reach := _range(b)
	var chance := 1.0 - smoothstep(tol * 0.8, tol * 1.3, err)
	chance *= 1.0 - 0.7 * smoothstep(reach * 0.75, reach * 1.1, to.length())
	if randf() < chance:
		_claims[b.id] = [roundi(to.length()), s["flying"]]
		var d: Vector3 = s["dir"]
		_off_mark = Vector2(rad_to_deg(wrapf(atan2(d.x, -d.z) - atan2(to.x, -to.z), -PI, PI)), rad_to_deg(asin(clampf(d.normalized().y, -1, 1)) - asin(clampf(to.normalized().y, -1, 1)))) / tol
		_connect(b, to.length() / reach, err / tol, s["flying"])
		return
	_dust(s)
	var near: float = clampf(1.0 - err / 8.0, 0.0, 1.0)
	b.fear += 0.5 + near
	if err <= tol:
		_shot_note("Missed, a long shot.", b)
		return
	var off := (s["dir"] as Vector3).normalized() - to.normalized()
	var side := off - Vector3(0, off.y, 0)
	if absf(off.y) > side.length():
		if off.y < 0.0:
			_shot_note("Missed. It jumped over the shot." if _off_the_ground(b) else "Missed, too low.", b)
		else:
			_shot_note("Missed, too high.", b)
	elif Vector2(b.vel.x, b.vel.z).length() > 1.0:
		_shot_note("Missed, in front." if side.dot(b.vel) > 0.0 else "Missed, behind.", b)
	else:
		var a := wrapf(atan2(s["dir"].x, -s["dir"].z) - atan2(to.x, -to.z), -PI, PI)
		_shot_note("Missed, to the right." if a > 0.0 else "Missed, to the left.", b)

## The bullet has hit. off is 0 for dead centre and about 1 at the edge, far is 1 at the end of the rifle's reach.
func _connect(b: Rabbit, _far: float, _off: float, _moving: bool) -> void:
	if not online:
		_kill(b)
	elif Net.host:
		_settle(b.id, 1)
	else:
		Net.send("claim", [b.id])

func _dust(s: Dictionary) -> void:
	var p: Vector3 = s["from"] + s["dir"] * s["far"]
	p.y = _ground_y(p)
	Sfx.at("bullet_ground", p, 0.0, 14.0, randf_range(0.92, 1.08), true)

func _kill(b: Bird) -> void:
	var how: Array = _claims.get(b.id, [roundi(b.pos.distance_to(pos)), false])
	_bag(b as Rabbit, how[0], how[1])

## Your friend's rabbit. They fetch it themselves.
func _drop(b: Bird, _mine: bool) -> void:
	_falls(b as Rabbit)

func _falls(b: Rabbit) -> void:
	b.shot = true
	Sfx.at("hit", b.pos, 3.0, 16.0, 1.0, true)
	Sfx.at("rabbit_land", Vector3(b.pos.x, 0, b.pos.z), 0.0, 12.0, 0.85, true)
	_quiet(b)
	birds.erase(b)
	if in_charge():
		again.append({"in": randf_range(50.0, 110.0), "home": b.home})       # another takes over the hole in time

func _bag(b: Rabbit, far: int, flying: bool) -> void:
	hits += 1
	drive_hits += 1
	by_kind["rabbit"] = by_kind.get("rabbit", 0) + 1
	furthest = maxi(furthest, far)
	_falls(b)
	downs.append({"pos": Vector3(b.pos.x, 0, b.pos.z), "vel": Vector3.ZERO, "label": "rabbit", "mine": true})
	var how := " In mid air!" if flying and b.pos.y > 0.35 else (" On the run!" if flying else "")
	if how != "":
		hopping += 1
	Speech.queue("Rabbit down, %d metres.%s" % [far, how])
	_log_kill(b.id, "You shot a rabbit, %d metres.%s" % [far, how])

## Quiet rifles only upset the rabbits nearby. A loud one clears the field.
func _shot_heard(loud: float, at: Vector3) -> void:
	if not in_charge():
		return
	# Anything underground close enough to hear it stays there a while longer.
	for w in warrens:
		var off: float = w["pos"].distance_to(at)
		if off < loud:
			w["shy"] = maxf(w["shy"], (6.0 + loud * 0.3 * (1.0 - 0.5 * off / loud)) * randf_range(0.8, 1.25))
	rising = rising.filter(func(u): return u["home"]["shy"] <= 0.0)
	for b in birds:
		var far := b.pos.distance_to(at)
		var r := b as Rabbit
		var shock := clampf(1.4 - far / loud, 0.0, 1.3)
		if randf() < shock * 0.75:
			_bolt(r)
		elif shock > 0.0 or far < loud * 2.0:
			_sit(r, randf_range(2.5, 6.0))
			r.fear += shock * 0.4

func start_reload() -> void:
	if reload_left > 0.0:
		return
	if loaded() == chamber.size():
		Speech.now("Already loaded.")
		return
	if one_at_a_time():
		reload_left = 0.5
		return
	reload_left = gun["reload"]
	if gun["type"] == "double":
		_mag_cues = [[reload_left - 0.1, "gun_open"], [reload_left - 1.3, "shell_in"], [reload_left - 2.0, "shell_in"], [0.35, "gun_close"]]
		return
	_mag_cues = [[reload_left - 0.15, "mag_out"], [reload_left - 1.5, "mag_in"], [0.75, gun["action"]]]

func _reload(dt: float) -> void:
	if not _action.is_empty():
		_action[0] -= dt
		if _action[0] <= 0.0:
			Sfx.flat(_action[1], -9.0)
			_action = []
	if reload_left <= 0.0:
		return
	reload_left -= dt
	if one_at_a_time():
		if reload_left <= 0.0:
			var empty := loaded() == 0
			chamber[chamber.rfind(false)] = true
			Sfx.flat("round_in", -4.0, randf_range(-0.1, 0.1))
			if empty:
				_action = [0.3, gun["action"]]
			if loaded() < chamber.size():
				reload_left = 0.75 if empty else 0.45
			else:
				Speech.queue("Full.")
		return
	while not _mag_cues.is_empty() and reload_left <= _mag_cues[0][0]:
		Sfx.flat(_mag_cues.pop_front()[1], -6.0)
	if reload_left <= 0.0:
		chamber = _full()
		Speech.queue("Loaded.")

# ---------------------------------------------------------------- the rabbits

## Something to add when time is running out.
func _time_note() -> String:
	return ""

func _run_drive(dt: float) -> void:
	run_time += dt
	_creep_wait -= dt
	_notice_cover()
	if not endless():
		time_left -= dt
		var note := _time_note()
		for mark in [[60.0, "One minute of light left."], [120.0, "Two minutes of light left."], [300.0, "Five minutes of light left."]]:
			if time_left < mark[0] and drive_seconds > mark[0] and not _said.has(mark[1]):
				_said[mark[1]] = _clock
				if mark[0] != 120.0 or note != "":
					Speech.queue(mark[1] + note)
		if time_left <= 0.0 and in_charge():
			_end_drive()
			return
	if in_charge():
		_warrens(dt)
	for s in bullets.duplicate():
		s["in"] -= dt
		if s["in"] <= 0.0:
			bullets.erase(s)
			_strike(s)
	_sort_in -= dt
	if _sort_in <= 0.0:
		_sort_in = 0.3
		_nearest_eating()

## One warren, then another. Usually a single rabbit, sometimes two or three close together,
## and now and then nothing anywhere for a while.
func _warrens(dt: float) -> void:
	for w in warrens:
		w["shy"] = maxf(0.0, w["shy"] - dt)
	for u in again.duplicate():
		u["in"] -= dt
		if u["in"] <= 0.0:
			again.erase(u)
			u["home"]["stock"] += 1
	for u in rising.duplicate():
		u["in"] -= dt
		if u["in"] <= 0.0:
			rising.erase(u)
			if u["home"]["stock"] > 0:
				u["home"]["stock"] -= 1
				_come_up(u["home"], false)
	_pop_in -= dt
	if _pop_in > 0.0:
		return
	_pop_in = randf_range(30.0, 60.0) if randf() < 0.2 else randf_range(6.0, 21.0)
	# They will not come up right beside somebody, and seldom from the same warren twice running.
	var ready := warrens.filter(func(w): return w["stock"] > 0 and w["shy"] <= 0.0 and pos.distance_to(w["pos"]) > 9.0 and (not online or friend_pos.distance_to(w["pos"]) > 9.0))
	if ready.size() > 1 and randf() < 0.85:
		ready = ready.filter(func(w): return w["number"] != _last_pop)
	if ready.is_empty():
		_pop_in = randf_range(3.0, 7.0)
		return
	var w: Dictionary = ready.pick_random()
	_last_pop = w["number"]
	var r := randf()
	var at := 0.0
	for i in (1 if r < 0.52 else (2 if r < 0.84 else randi_range(3, 4))):
		rising.append({"in": at, "home": w})
		at += randf_range(0.8, 5.0)

func _come_up(home: Dictionary, already: bool) -> void:
	var face := randf() * TAU
	var at: Vector3 = home["pos"] + Vector3(randf_range(-2, 2), 0, randf_range(-2, 2))
	if already:
		at = home["pos"] + Vector3(sin(face), 0, cos(face)) * randf_range(3.0, 14.0)
	if online:
		Net.send("tell", ["up", [_next_id, home["number"], at, face, already]])
	_add_rabbit(_next_id, home, at, face, already)
	_next_id += 1

func _add_rabbit(id: int, home: Dictionary, at: Vector3, face: float, already: bool) -> void:
	var r := Rabbit.new()
	r.kind = "rabbit"
	r.label = "rabbit"
	r.home = home
	r.id = id
	r.face = face
	r.ground = at
	r.stay = randf_range(12.0, 45.0)
	if already:
		r.wait = randf_range(1.0, 10.0)
	else:
		Sfx.at("rabbit_burrow", r.ground, 3.0, 16.0)
		_sit(r, randf_range(2.0, 5.0))      # always a good look round first
	r.pos = r.ground + Vector3(0, 0.12, 0)
	birds.append(r)

func _quiet(r: Rabbit) -> void:
	Sfx.release(r.eat)
	r.eat = null

func _sit(r: Rabbit, seconds: float) -> void:
	if r.state == "bolt":
		return
	_quiet(r)
	r.state = "sit"
	r.wait = seconds
	r.bounds = 0

func _bolt(r: Rabbit) -> void:
	if r.state == "bolt":
		return
	_quiet(r)
	r.state = "bolt"
	r.goal = r.home["pos"]
	r.after = null
	r.rest = randf_range(0.0, 0.25)

func _fly(dt: float) -> void:
	_people = [{"pos": pos, "low": stance, "noise": _noise, "hid": hidden(pos, stance)}]
	if online:
		_people.append({"pos": friend_pos, "low": friend_posture, "noise": friend_noise, "hid": hidden(friend_pos, friend_posture)})
	var telling := online and Net.host
	for b in birds.duplicate():
		var r := b as Rabbit
		if in_charge():
			_think(r, dt)
		if birds.has(r):
			_move(r, dt)
			if telling and r.state != r.told and birds.has(r):
				r.told = r.state
				Net.send("tell", ["state", [r.id, r.state]])
			if r.eat:
				r.eat.pos = r.pos
			if not _known.has(r.id) and r.pos.distance_to(pos) < 70.0:
				_known[r.id] = true
				seen += 1

## How worried a rabbit is by what it can hear, see and smell.
func _worry(r: Rabbit, dt: float) -> void:
	var danger := 0.0
	for who in _people:
		var d: Vector3 = r.pos - who["pos"]
		d.y = 0.0
		var far := maxf(d.length(), 1.0)
		var this: float = 18.0 * who["noise"] + 15.0 * QUIET[who["low"]] * (1.0 if who["noise"] > 0.0 else 0.22) * (0.3 if who["hid"] else 1.0)
		if far < 45.0 and d.normalized().dot(Vector3(sin(wind), 0, -cos(wind))) > 0.75:
			this += 13.0           # your scent is blowing straight to it
		danger = maxf(danger, this * _tune["wary"] / far)
	if dog_state != "heel" and dog_pos.distance_to(r.pos) < 22.0:
		danger += 1.6
	if danger > 0.55:
		r.fear += (danger - 0.4) * 0.45 * dt
	else:
		r.fear = maxf(0.0, r.fear - 0.09 * dt)

func _think(r: Rabbit, dt: float) -> void:
	if r.state == "bolt":
		return
	_worry(r, dt)
	if r.fear > 1.0:
		# One thump of a back foot, and everybody nearby knows about it.
		if randf() < 0.6:
			Sfx.at("rabbit_thump", r.ground, 2.0, 20.0, randf_range(0.93, 1.05))
			if online:
				Net.send("tell", ["thump", [r.ground]])
		for o in birds:
			if o != r and o.pos.distance_to(r.pos) < 26.0:
				(o as Rabbit).fear += randf_range(0.25, 0.75)
		_bolt(r)
		return
	if r.fear > 0.5 and r.state in ["feed", "move"] and r.air_time <= 0.0:
		_sit(r, randf_range(2.5, 5.0))
		return
	r.wait -= dt
	r.stay -= dt
	if r.stay < 0.0 and r.state in ["feed", "sit", "move"] and r.air_time <= 0.0:
		_quiet(r)
		r.state = "home"        # had enough, and off back to its hole
	if r.state == "home":
		return
	if r.state == "chase":
		if r.wait <= 0.0 or r.after == null or r.after.shot or not birds.has(r.after):
			_graze(r)
		return
	if r.wait > 0.0 or r.air_time > 0.0 or r.bounds > 0:
		return
	var x := randf()
	if r.state != "feed" and r.fear < 0.5:
		_graze(r)
	elif x < 0.07 and _start_chase(r):
		pass
	elif x < 0.17:
		r.face += randf_range(-1.5, 1.5)
		_jump(r, randf_range(0.6, 1.0), randf_range(0.0, 1.4))      # a leap for the fun of it
	elif x < 0.36:
		_sit(r, randf_range(2.0, 5.5))
	else:
		# A few hops on to fresh grass, never too far from home.
		_quiet(r)
		r.state = "move"
		r.bounds = randi_range(2, 7)
		var back: Vector3 = r.home["pos"] - r.ground
		if back.length() > randf_range(16.0, 32.0):
			r.face = atan2(back.x, -back.z) + randf_range(-0.6, 0.6)
		else:
			r.face += randf_range(-1.3, 1.3)

func _graze(r: Rabbit) -> void:
	r.state = "feed"
	r.after = null
	r.bounds = 0
	r.wait = randf_range(4.0, 13.0)

func _start_chase(r: Rabbit) -> bool:
	for o in birds:
		var q := o as Rabbit
		if q != r and q.home == r.home and q.state in ["feed", "sit"] and q.ground.distance_to(r.ground) < 14.0:
			_quiet(r)
			_quiet(q)
			r.state = "chase"
			q.state = "chase"
			r.after = q
			q.after = r
			q.face = atan2(q.ground.x - r.ground.x, -(q.ground.z - r.ground.z))
			r.wait = randf_range(3.5, 7.0)
			q.wait = r.wait
			q.goal = Vector3.ZERO
			r.goal = Vector3.ONE         # this one follows
			return true
	return false

## Leave the ground. The time in the air comes from how high it goes.
func _jump(r: Rabbit, high: float, along: float) -> void:
	var secs := 2.0 * sqrt(2.0 * high / GRAVITY)
	if online:
		r.told = r.state
		Net.send("tell", ["hop", [r.id, r.ground, r.face, secs, along / secs, r.state]])
	_leave_ground(r, secs, along / secs)

func _leave_ground(r: Rabbit, secs: float, fwd: float) -> void:
	r.air = 0.0
	r.air_time = secs
	r.fwd = fwd
	var high := GRAVITY * secs * secs / 8.0
	if high > 0.4:
		_quiet(r)
		Sfx.at("rabbit_leap", r.pos, 4.0, 14.0, randf_range(0.95, 1.1))

func _move(r: Rabbit, dt: float) -> void:
	if r.air_time > 0.0:
		r.air += dt
		var step_ := Vector3(sin(r.face), 0, -cos(r.face)) * r.fwd
		r.ground += step_ * minf(dt, r.air_time - (r.air - dt))
		if r.air < r.air_time:
			r.pos = r.ground + Vector3(0, 0.12 + 0.5 * GRAVITY * r.air * (r.air_time - r.air), 0)
			r.vel = step_ + Vector3(0, GRAVITY * (r.air_time * 0.5 - r.air), 0)
			return
		_touch_down(r)
	r.pos = r.ground + Vector3(0, 0.28 if r.state == "sit" else 0.12, 0)
	r.vel = Vector3.ZERO
	if not in_charge():
		return          # the other computer decides what it does next
	r.rest -= dt
	if r.rest > 0.0:
		return
	var pace: float = lerpf(0.7, 1.0, (level["speed"] - 0.62) / 0.38)
	match r.state:
		"move":
			if r.bounds > 0:
				r.bounds -= 1
				_jump(r, randf_range(0.07, 0.13), randf_range(0.35, 0.7))
				if r.bounds == 0:
					_graze(r)
		"home":
			var way: Vector3 = r.home["pos"] - r.ground
			if way.length() < 1.6:
				_go_under(r)
				return
			r.face = atan2(way.x, -way.z) + randf_range(-0.35, 0.35)
			_jump(r, randf_range(0.07, 0.13), minf(randf_range(0.5, 0.9), way.length()))
		"chase", "bolt":
			var speed := (10.5 if r.state == "bolt" else 5.5) * pace
			if r.state == "bolt":
				var to: Vector3 = r.goal - r.ground
				if to.length() < 1.8:
					_go_under(r)
					return
				# Straight for the hole, but jinking all the way.
				r.face = atan2(to.x, -to.z) + (randf_range(-0.9, 0.9) if to.length() > 6.0 and randf() < 0.45 else randf_range(-0.15, 0.15))
				speed = minf(speed, to.length() / 0.2)
			elif r.goal != Vector3.ZERO and r.after:
				var on: Vector3 = r.after.ground - r.ground
				r.face = atan2(on.x, -on.z) + randf_range(-0.3, 0.3)
				if on.length() < 1.2:
					speed *= 0.4
			else:
				var back: Vector3 = r.home["pos"] - r.ground
				r.face = atan2(back.x, -back.z) + randf_range(-0.7, 0.7) if back.length() > 24.0 else r.face + randf_range(-0.8, 0.8)
			var leap := randf() < (0.13 if r.state == "bolt" else 0.22)
			var high := randf_range(0.5, 0.85) if leap else randf_range(0.09, 0.16)
			_jump(r, high, speed * 2.0 * sqrt(2.0 * high / GRAVITY) * (0.75 if leap else 1.0))

func _touch_down(r: Rabbit) -> void:
	var high := GRAVITY * r.air_time * r.air_time / 8.0
	var hard := high > 0.4
	r.air_time = 0.0
	r.ground = Vector3(clampf(r.ground.x, -EDGE, EDGE), 0, clampf(r.ground.z, -EDGE, EDGE))
	if hard:
		Sfx.at("rabbit_land", r.ground, 4.0, 15.0, randf_range(0.95, 1.1))
	elif r.state in ["bolt", "chase"]:
		Sfx.at("rabbit_run", r.ground, 1.0, 15.0, randf_range(0.92, 1.1))
	else:
		Sfx.at("rabbit_hop", r.ground, 1.0, 14.0, randf_range(0.92, 1.1))
	r.rest = randf_range(0.03, 0.06) if r.state in ["bolt", "chase"] else randf_range(0.15, 0.6)

func _go_under(r: Rabbit) -> void:
	Sfx.at("rabbit_burrow", r.ground, -2.0, 11.0, randf_range(0.95, 1.05))
	_quiet(r)
	birds.erase(r)
	if online and Net.host:
		Net.send("tell", ["under", [r.id]])
	if in_charge():
		r.home["stock"] += 1
		if r.state == "bolt":
			r.home["shy"] = maxf(r.home["shy"], randf_range(12.0, 30.0))

## News of the rabbits from the player who created the game.
func _on_told(what: String, args: Array) -> void:
	if what == "land" and phase == "walk":
		wind = args[0]
		warrens.clear()
		for p in args[1]:
			warrens.append(_warren(p))
		covers.assign(Array(args[2]))
		return
	if phase != "drive":
		return
	match what:
		"up":
			if args[1] >= 1 and args[1] <= warrens.size():
				_add_rabbit(args[0], warrens[args[1] - 1], args[2], args[3], args[4])
		"thump": Sfx.at("rabbit_thump", args[0], 2.0, 20.0, randf_range(0.93, 1.05))
		"packed_up": _packer = Net.friend
		_:
			var r := _bird(args[0]) as Rabbit
			if r == null:
				return
			match what:
				"state":
					r.state = args[1]
				"under": _go_under(r)
				"hop":
					if r.air_time > 0.0:
						_touch_down(r)
					r.ground = args[1]
					r.face = args[2]
					r.state = args[5]
					_leave_ground(r, args[3], args[4])

func _on_asked(what: String, args: Array) -> void:
	if what == "creep" and Net.host:
		friend_pos = args[0]
		_calm()
	else:
		super(what, args)

func _retime(_b: Bird, _drift: float) -> void:
	pass

func _posture() -> int:
	return stance

func _my_noise() -> float:
	return _noise

func _take_over() -> void:
	if warrens.is_empty():
		_lay_out()
	if phase == "walk":
		_start_drive()
		return
	for i in maxi(0, roundi(_place()["rabbits"]) - birds.size()):
		warrens.pick_random()["stock"] += 1

## Only the nearest few are heard eating, so a big warren does not use every voice.
func _nearest_eating() -> void:
	var near := birds.duplicate()
	near.sort_custom(func(a, b): return a.pos.distance_squared_to(pos) < b.pos.distance_squared_to(pos))
	for i in near.size():
		var r := near[i] as Rabbit
		var on := i < 7 and r.state == "feed" and r.air_time <= 0.0 and r.pos.distance_to(pos) < 85.0
		if on and r.eat == null:
			r.eat = Sfx.loop_at("rabbit_eat", r.pos, 3.0, 15.0, randf_range(0.94, 1.08))
		elif not on and r.eat:
			_quiet(r)

# ---------------------------------------------------------------- finishing

func _end_drive() -> void:
	if online and in_charge():
		Net.send("end_drive", [drive_hits, drive_shots, friend_drive_hits, friend_drive_shots])
	for b in birds:
		_quiet(b as Rabbit)
	birds.clear()
	bullets.clear()
	reload_left = 0.0
	phase = "final"
	var text := ("It is too dark to shoot." if time_left < 1.0 else ("%s has packed up, so it is over." % _packer if _packer != "" else "You unload and pack up.")) + " You shot %s with %s." % [_count(hits, "rabbit"), _count(shots, "shot")]
	if online:
		text += " %s shot %s with %s. %s" % [Net.friend, _count(friend_hits, "rabbit"), _count(friend_shots, "shot"), _standing()]
	var lying := downs.size() + (1 if dog_state == "out" and not dog_bird.is_empty() else 0)
	if lying > 0:
		text += " %s still to pick up. Press Q to send your dog." % _count(lying, "rabbit")
	Speech.now(text + " Press Enter to finish.")

func pack_up() -> void:
	if phase == "drive":
		_end_drive()
	else:
		_finish_day()

func _finish_day() -> void:
	phase = "over"
	day_over.emit(_summary({"mode": "rabbits", "seen": seen, "furthest": furthest, "moving": hopping, "site": _place()["name"]}))

# ---------------------------------------------------------------- help

func _countryside(dt: float) -> void:
	_wildlife(dt, pos, 35.0, 110.0, Vector2(6.0, 17.0))

func _wind_side() -> String:
	var a := wrapf(rad_to_deg(wind) - yaw, -180.0, 180.0)
	return ["away from you", "ahead to the right", "to the right", "from in front, past your right side", "into your face", "from in front, past your left side", "to the left", "ahead to the left"][posmod(roundi(a / 45.0), 8)]

func where_is_peg() -> void:
	var list := warrens.duplicate()
	list.sort_custom(func(a, b): return a["pos"].distance_to(pos) < b["pos"].distance_to(pos))
	var text := ""
	var far := 0
	for w in list:
		if pos.distance_to(w["pos"]) < _sight():
			text += "Warren %d, %s, %s. " % [w["number"], _direction(w["pos"]), _out_text(w)]
		elif far < 2:
			far += 1
			text += "Warren %d, %s, too far to see. " % [w["number"], _direction(w["pos"])]
	Speech.now(text)

func where_am_i() -> void:
	Speech.now("%s, %s, on %s. Rifle %s. The wind is blowing %s.%s" % [_place()["name"], POSTURE[stance] + (", hidden" if _hid else ""),
		{"grass": "grass", "straw": "dry barley", "leaves": "dead leaves", "sand": "sand"}[surface_at(pos)],
		"level" if absf(pitch) < 1.0 else "%d degrees %s" % [roundi(absf(pitch)), "up" if pitch > 0.0 else "down"], _wind_side(),
		" %s is %s, %s." % [Net.friend, _direction(friend_pos), POSTURE[friend_posture]] if online else ""])

func call_bird() -> void:
	var near: Rabbit = null
	for b in birds:
		if not can_see(b):
			continue
		if near == null or b.pos.distance_to(pos) < near.pos.distance_to(pos):
			near = b as Rabbit
	if near == null:
		Speech.now("No rabbits in sight.")
		return
	var d := near.pos - pos
	var a := wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)
	var doing: String = {"feed": "feeding", "move": "hopping", "sit": "sitting up", "chase": "chasing", "home": "going home", "bolt": "running"}[near.state]
	Speech.now("Rabbit %s, %s, %d metres.%s" % [doing, side_name(a), roundi(d.length()), " Too far to shoot." if not in_reach(near) else ""])

func status() -> void:
	var score := "%s, %s. %s loaded. %d down to pick up." % [_count(hits, "rabbit"), _count(shots, "shot"), _count(loaded(), "round"), downs.size()]
	if phase == "drive":
		score = _clock_text("of light left") + score
	if online:
		score += " " + _standing()
	Speech.now(score)

func send_dog() -> void:
	if downs.is_empty() and dog_state == "heel":
		Speech.now("Nothing down to fetch.")     # no whistle, it would only frighten the rabbits
		return
	super()

func pick_up() -> void:
	if downs.is_empty():
		Speech.now("No rabbits of yours on the ground.")
		return
	downs.sort_custom(func(a, b): return a["pos"].distance_to(pos) < b["pos"].distance_to(pos))
	if downs[0]["pos"].distance_to(pos) < 3.5:
		downs.pop_front()
		picked += 1
		Sfx.flat("stance", -4.0)
		Speech.now("Picked up a rabbit.")
	else:
		Speech.now("Nearest rabbit down is %s." % _direction(downs[0]["pos"]))
