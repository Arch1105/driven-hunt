class_name Match
extends Node
## One day's driven shooting: six drives, ten pegs, four kinds of bird.
## World: 1 unit = 1 metre. The wood the birds come from is towards -Z,
## the pegs run left to right along X, and the stream is behind.

signal day_over(summary: Dictionary)
signal rumble(strength: float, seconds: float)

const DRIVES := 6
const DRIVE_SECONDS := 180.0
const PEGS := 10
const PEG_GAP := 25.0
const FIELD_X := 140.0
const FIELD_BACK := 34.0
const FIELD_FRONT := -52.0
const SHOT_SPEED := 340.0
const JUST_A_SHOT := -1       # in the kill log, a shot that did not kill
const SAFE_PITCH := 12.0      # below this a shot is dangerous to people

const DRIVE_INFO := [
	{"name": "Home Wood", "about": "A steady start in front of the big wood. Mostly pheasants, straight over the line.", "birds": {"pheasant": 7, "pigeon": 2, "partridge": 1}, "ground": "grass", "high": 0.0,
		"sound": ["amb_wood"], "stream": -13.0, "life": [["robin", 4], ["rooks", 3], ["gtit", 3], ["nuthatch", 2], ["woodpecker", 1]]},
	{"name": "The Stubble", "about": "Out in the open on barley stubble. Partridges in small coveys, fast and low.", "birds": {"partridge": 8, "pheasant": 2}, "ground": "straw", "high": 0.0,
		"sound": ["amb_field", "amb_wind"], "stream": -20.0, "life": [["rooks", 4], ["lapwing", 3], ["skylark", 3], ["pipit", 2], ["plover", 1], ["gull", 1]]},
	{"name": "Alder Carr", "about": "Wet ground, with water dripping in the alders. Listen for woodcock twisting between the trees.", "birds": {"woodcock": 5, "pheasant": 4, "pigeon": 1}, "ground": "mud", "high": 0.0,
		"sound": ["amb_carr"], "stream": -3.0, "life": [["wren", 4], ["goldcrest", 3], ["redwing", 3], ["snipe", 1], ["heron", 1], ["robin", 1]]},
	{"name": "Pigeon Oaks", "about": "Wind in the dry oak leaves. Wood pigeons from any side, as well as pheasants.", "birds": {"pigeon": 6, "pheasant": 4}, "ground": "leaves", "high": 0.0,
		"sound": ["amb_oaks"], "stream": -16.0, "life": [["jay", 4], ["woodpecker", 4], ["nuthatch", 3], ["gtit", 2], ["rooks", 1]]},
	{"name": "Long Hedge", "about": "Along the old hedge, full of small birds. A bit of everything comes over.", "birds": {"pheasant": 4, "partridge": 4, "woodcock": 2, "pigeon": 2}, "ground": "grass", "high": 0.0,
		"sound": ["amb_hedge"], "stream": -14.0, "life": [["sparrows", 4], ["blackbird", 3], ["fieldfare", 3], ["goldfinch", 2], ["robin", 2], ["rooks", 1]]},
	{"name": "The Valley", "about": "Down in the valley, with sheep on the hill. High pheasants to finish. Give them plenty of lead.", "birds": {"pheasant": 9, "partridge": 1}, "ground": "grass", "high": 7.0,
		"sound": ["amb_valley"], "stream": -6.0, "life": [["sheep", 4], ["raven", 3], ["kite", 3], ["buzzard", 2], ["rooks", 1]]},
]

const SPECIES := {
	"pheasant": {"low": 17.0, "high": 25.0, "speed": 15.0, "behind": 0.03, "call": 0.75},
	"partridge": {"low": 11.0, "high": 16.0, "speed": 16.0, "behind": 0.0, "call": 0.6},
	"woodcock": {"low": 10.0, "high": 16.0, "speed": 11.5, "behind": 0.15, "call": 0.9},
	"pigeon": {"low": 15.0, "high": 23.0, "speed": 15.0, "behind": 0.25, "call": 0.35},
}

const LEVELS := [
	{"speed": 0.62, "tol": 8.0, "sticky": 0.22, "auto_pitch": true},
	{"speed": 0.8, "tol": 5.0, "sticky": 0.24, "auto_pitch": false},
	{"speed": 1.0, "tol": 3.6, "sticky": 0.24, "auto_pitch": false},
]

class Bird:
	var kind := ""
	var label := ""
	var mine := true
	var start := Vector3.ZERO
	var dir := Vector3.ZERO
	var side := Vector3.ZERO
	var height := 20.0
	var speed := 14.0
	var gone := 0.0
	var length := 170.0
	var wave := 0.0
	var phase := 0.0
	var pos := Vector3.ZERO
	var vel := Vector3.ZERO
	var shot := false
	var call_in := 0.5
	var tried := {}
	var id := 0
	var wings = null
	var chatty := 1.0        # birds in a big flock each call a little less

var level: Dictionary
var gun: Dictionary
var load_id := ""
var shell: Dictionary
var phase := "walk"              # walk, drive, final
var drive := 0
var peg := 1
var line := PEGS                   # how many guns stand in the line
var pos := Vector3.ZERO
var yaw := 0.0
var pitch := 30.0
var aim_in := Vector2.ZERO
var move_in := Vector2.ZERO
var running := false

var birds: Array[Bird] = []
var falling: Array[Dictionary] = []
var downs: Array[Dictionary] = []
var chamber := [true, true]
var first_barrel := 0
var reload_left := 0.0
var drive_seconds := DRIVE_SECONDS
var time_left := DRIVE_SECONDS
var run_time := 0.0               # seconds since the shooting started
var drive_shots := 0
var drive_hits := 0
var shots := 0
var hits := 0
var picked := 0
var low_shots := 0
var by_kind := {}
var history: Array[Dictionary] = []

var _recoil := 0.0
var _yaw_v := 0.0
var _pitch_v := 0.0
var _step := 0.0
var _spawn := 0.0
var _waiting: Array[Dictionary] = []      # birds about to break from cover
var _next_id := 1
var _spawn_other := 3.0
var _fire_wait := 0.0
var _guide := 0.0
var _last_hit_at := -99.0
var _clock := 0.0
var _near_peg := 0
var _surface := ""
var _bump := 0.0
var _said := {}
var _at_peg := false
var _reload_cues: Array = []
var _action := []                  # the bolt or pump working after a shot
var _beat := 2.0
var _life_in := 5.0
var _click_scale := [25.0, 25.0, 90.0]      # how the clicks turn error into left and right, high and low, and speed
var _next_bark := 1.0
var _horns: Array[float] = []

# Playing with a friend. The host's game releases birds and settles who hit first.
var online := false
var was_online := false          # still true if the friend leaves part way
var friend_hits := 0
var friend_shots := 0
var friend_drive_hits := 0
var friend_drive_shots := 0
var friend_pos := Vector3.ZERO
var friend_posture := 0
var friend_noise := 0.0
var killed_log := {}
var _friend_step := 0.0
var _me_ready := false
var _friend_is_ready := false
var _send_in := 0.0
var kill_log: Array = []         # [which one, what to say] for every kill by you or your friend, and how each of your shots went, oldest first
var _log_at := 0                 # where comma and full stop have got to
var _packer := ""               # the friend, if they ended it early

var dog_pos := Vector3.ZERO
var dog_state := "heel"           # heel, out, back
var dog_bird := {}
var _dog_run = null
var _dog_pant = null
var _dog_swims := false
var _stream: Array = []

func _init() -> void:
	use_level(Config.difficulty)
	gun = Guns.LIST[Config.gun]
	use_load(Config.load_id if Guns.fits(Config.gun, Config.load_id) else String(gun["load"]))
	chamber = _full()

func use_level(n: int) -> void:
	level = LEVELS[n]

## How long the shooting lasts. 0 is no limit.
func set_minutes(m: float) -> void:
	drive_seconds = m * 60.0 if m > 0.0 else INF
	time_left = drive_seconds

func endless() -> bool:
	return is_inf(drive_seconds)

func _clock_text(what := "left") -> String:
	return "No time limit. " if endless() else "%d minutes %d seconds %s. " % [int(maxf(time_left, 0)) / 60, int(maxf(time_left, 0)) % 60, what]

func use_load(id: String) -> void:
	load_id = id
	shell = Guns.LOADS[id]

func _full() -> Array:
	var c := []
	c.resize(gun["shots"])
	c.fill(true)
	return c

func loaded() -> int:
	return chamber.count(true)

## Semi-automatics, pumps and lever actions are loaded one cartridge at a time.
func one_at_a_time() -> bool:
	return gun["type"] in ["auto", "pump", "lever"]

func gun_text() -> String:
	return "%s, %s" % [gun["name"], shell["name"]]

## Your own place: the peg, or your hide by the water.
func spot() -> Vector3:
	return peg_pos(peg)

func _info(kind: String) -> Dictionary:
	return SPECIES[kind]

func _ready() -> void:
	was_online = online
	if online:
		Net.friend_ready.connect(_on_friend_ready)
		Net.drive_started.connect(_start_drive)
		Net.bird_flushed.connect(_on_flushed)
		Net.bird_claimed.connect(func(id): _settle(id, 2))
		Net.claim_refused.connect(func(): if phase == "drive": _shot_note("%s got it first." % Net.friend))
		Net.bird_killed.connect(_on_killed)
		Net.friend_shot.connect(_on_friend_shot)
		Net.friend_moved.connect(_on_friend_moved)
		Net.neighbour_shot.connect(_gun_heard)
		Net.told.connect(_on_told)
		Net.asked.connect(_on_asked)
		Net.drive_ended.connect(_on_drive_ended)
		Net.left.connect(_on_friend_left)
		Net.send("armed", [gun_text()])
	_add_water()

func _add_water() -> void:
	for x in [-60.0, 30.0]:
		_stream.append(Sfx.loop_at("stream", Vector3(x, 0, 28), -7.0, 7.0))
	_scene()

## The background sound of wherever you are standing.
func _scene() -> void:
	var here := _place()
	Sfx.ambience(here["sound"])
	for v in _stream:
		if v and here.has("stream"):
			v.gain = here["stream"]

func _drive_at(n: int) -> Dictionary:
	return DRIVE_INFO[n]

func _place() -> Dictionary:
	return _drive_at(drive)

## What it is like just there. Only the safari map has more than one kind of country.
func _zone(_p: Vector3) -> Dictionary:
	return _place()

## Birds and animals that belong to the place, now and then, from all around.
func _wildlife(dt: float, centre: Vector3, from: float, to: float, wait: Vector2) -> void:
	_life_in -= dt
	if _life_in > 0.0:
		return
	_life_in = randf_range(wait.x, wait.y)
	var list: Array = _zone(centre)["life"]
	var total := 0
	for l in list:
		total += l[1]
	var r := randi() % total
	for l in list:
		r -= l[1]
		if r < 0:
			var a := randf() * TAU
			var far := randf_range(from, to)
			var kind: String = l[0]
			Sfx.at(LIFE.get(kind, "life_" + kind), centre + Vector3(sin(a) * far, HEIGHTS.get(kind, 5.0), cos(a) * far), -4.0, 24.0, randf_range(0.97, 1.03))
			return

## Sounds already in the game under another name, and how high up each one is.
const LIFE := {"rooks": "rooks", "owl": "dusk_owl", "coot": "dusk_coot", "curlew": "dusk_curlew", "pigeon": "call_pigeon"}
const HEIGHTS := {"rooks": 14.0, "skylark": 40.0, "buzzard": 60.0, "kite": 45.0, "raven": 50.0, "gull": 30.0, "sheep": 1.0, "fox": 0.5, "coot": 0.3, "fish": 0.0, "waterrail": 0.3, "grebe": 0.3, "quail": 0.3, "curlew": 25.0}

func _exit_tree() -> void:
	Sfx.stop_world()

func begin(start_peg: int) -> void:
	peg = start_peg
	# Start on the track behind the line, not already on the peg.
	pos = peg_pos(peg) + Vector3(-6.0, 0, 16.0)
	if online:
		pos.x += 3.0 * _side()
	friend_pos = pos - Vector3(6.0 * _side(), 0, 0)
	dog_pos = peg_pos(peg)
	var hello := "You and %s share a peg and the same birds. Most birds wins. " % Net.friend if online else ""
	Speech.now(hello + "%s. Drive 1, %s. %s Your peg is number %d. Your dog is waiting there: walk to the bark with W, A, S and D, and turn with the left and right arrows. Press N to go straight there." % [
		gun_text(), _drive_at(0)["name"], _drive_at(0)["about"], peg])

func peg_pos(n: int) -> Vector3:
	return Vector3((n - (line + 1) / 2.0) * PEG_GAP, 0, 0)

func next_peg(n: int) -> int:
	return (n + 1) % line + 1

func gun_dir() -> Vector3:
	return dir_of(yaw, pitch)

static func dir_of(y: float, p: float) -> Vector3:
	var a := deg_to_rad(y)
	var b := deg_to_rad(p)
	return Vector3(sin(a) * cos(b), sin(b), -cos(a) * cos(b))

func muzzle() -> Vector3:
	return pos + Vector3(0, 1.5, 0)

## Where to point so the shot and the bird arrive together.
func lead_point(b: Bird) -> Vector3:
	return b.pos + b.vel * (b.pos.distance_to(muzzle()) / SHOT_SPEED)

func error_to(b: Bird) -> float:
	return rad_to_deg(gun_dir().angle_to(lead_point(b) - muzzle()))

func _process(delta: float) -> void:
	# Catch up in small steps after a hitch, so both players stay in time.
	var left := minf(delta, 2.0)
	while left > 0.0:
		step(minf(left, 0.05))
		left -= 0.05
	if online:
		_send_in -= delta
		if _send_in <= 0.0:
			_send_in = 0.1
			Net.send("moved", [pos, run_time, _posture(), _my_noise()])

func step(dt: float) -> void:
	_clock += dt
	_fire_wait -= dt
	_bump -= dt
	_walk(dt)
	_aim(dt)
	Sfx.listener = muzzle()
	Sfx.yaw = deg_to_rad(yaw)
	_reload(dt)
	_fly(dt)
	_fall(dt)
	_dog(dt)
	_countryside(dt)
	if phase == "drive":
		_run_drive(dt)
	_aim_guide(dt)

# ---------------------------------------------------------------- walking

func surface_at(p: Vector3) -> String:
	if p.z < -42.0:
		return "leaves"
	if absf(p.z - 14.0) < 2.5:
		return "gravel"
	if absf(p.z - 28.0) < 1.6:
		return "water"
	return _drive_at(drive)["ground"]

## Hedges, deep water and staying by your peg.
func _may_go(to: Vector3) -> bool:
	if phase == "drive" and to.distance_to(peg_pos(peg)) > 8.0:
		_blocked("Stay by your peg while the drive is on.", "")
		return false
	if absf(to.x) > FIELD_X:
		_blocked("Hedge.", "hedge")
		return false
	if to.z > FIELD_BACK:
		_blocked("Hedge. The stream and the pegs are behind you if you turn round.", "hedge")
		return false
	if to.z < FIELD_FRONT:
		_blocked("Thick cover. The birds are in there. Turn back.", "hedge")
		return false
	return true

func _surface_name(s: String) -> String:
	return {"water": "Stream.", "gravel": "Track."}.get(s, "")

func _peg_near() -> int:
	for n in range(1, line + 1):
		if pos.distance_to(peg_pos(n)) < 3.0:
			return n
	return 0

func _gait() -> float:
	return 6.0 if running and phase != "drive" else 2.4

func _walk(dt: float) -> void:
	if move_in.length() < 0.15:
		_step = minf(_step + dt, 0.45)
		return
	var a := deg_to_rad(yaw)
	var fwd := Vector3(sin(a), 0, -cos(a))
	var right := Vector3(cos(a), 0, sin(a))
	var way := (fwd * move_in.y + right * move_in.x).limit_length(1.0)
	var speed := _gait()
	if surface_at(pos) == "water":
		speed *= 0.6
	var to := pos + way * speed * dt
	if not _may_go(to):
		return
	pos = to
	var s := surface_at(pos)
	if s != _surface:
		var first := _surface == ""
		_surface = s
		if not first and _surface_name(s) != "":
			Speech.queue(_surface_name(s))
	_step += dt * speed / 0.85
	if _step >= 1.0:
		_step = 0.0
		Sfx.flat("step_" + s, -9.0, randf_range(-0.12, 0.12), randf_range(0.93, 1.07))
	var near := _peg_near()
	if near != _near_peg:
		_near_peg = near
		if near > 0 and near != peg:
			Speech.queue("Peg %d." % near)
	if phase == "walk":
		var here := pos.distance_to(spot()) < 3.0
		if here and not _at_peg:
			_arrive()
		_at_peg = here

func _blocked(text: String, sound: String) -> void:
	if _bump > 0.0:
		return
	_bump = 2.0
	if sound != "":
		Sfx.flat("step_leaves", -3.0)
	Speech.now(text)

func _arrive() -> void:
	_at_peg = true
	Speech.now("Peg %d, your peg. Load up and press Enter to start the drive." % peg)

func go_to_peg() -> void:
	if phase != "walk":
		return
	pos = _stand() + Vector3(0, 0, 0.5)
	yaw = 0.0
	_arrive()

# ---------------------------------------------------------------- aiming

func _aim(dt: float) -> void:
	var slow := 1.0
	var b := best_target(60.0)
	if b and phase == "drive":
		slow = lerpf(level["sticky"], 1.0, clampf(error_to(b) / 28.0, 0.0, 1.0))
	var top: float = 100.0 * gun["swing"] * slow
	_yaw_v = _swing(_yaw_v, aim_in.x * top, dt)
	_pitch_v = _swing(_pitch_v, aim_in.y * top * 0.7, dt)
	yaw = wrapf(yaw + _yaw_v * dt, -180.0, 180.0)
	b = guide_target()
	if level["auto_pitch"] and b and phase == "drive":
		var d := lead_point(b) - muzzle()
		pitch = move_toward(pitch, rad_to_deg(atan2(d.y, Vector2(d.x, d.z).length())), 80.0 * dt)
	else:
		pitch += _pitch_v * dt
	# The barrels settle back down after the kick.
	var settle := minf(_recoil, 14.0 * dt)
	_recoil -= settle
	pitch = clampf(pitch - settle, 0.0, 88.0)

func _swing(v: float, want: float, dt: float) -> float:
	if absf(want) < 0.5:
		return move_toward(v, 0.0, 900.0 * dt)     # letting go stops the gun
	if v * want < 0.0:
		v = 0.0
	if absf(v) < 14.0:
		v = signf(want) * minf(14.0, absf(want))
	if absf(v) > absf(want):
		return move_toward(v, want, 900.0 * dt)
	return move_toward(v, want, gun["accel"] * dt)

func in_reach(b: Bird) -> bool:
	return not b.shot and b.pos.distance_to(muzzle()) < _range(b) and elevation(b) > _lowest()

## How far this gun and cartridge can be trusted, so the clicks suit the gun you carry.
func _range(_b: Bird) -> float:
	return clampf(gun["reach"].max() * shell["power"] * 0.98, 22.0, 62.0)

## Still too far to shoot, but close enough for the player's click distance setting.
func _coming(b: Bird) -> bool:
	return not b.shot and b.pos.distance_to(muzzle()) < _range(b) + Config.click_range * 15.0 and elevation(b) > 2.5

## How close the aim must be, in degrees.
func _tol(_b: Bird) -> float:
	return level["tol"]

## Below this a shot is dangerous.
func _lowest() -> float:
	return SAFE_PITCH

func elevation(b: Bird) -> float:
	var d := b.pos - muzzle()
	return rad_to_deg(atan2(d.y, Vector2(d.x, d.z).length()))

## The bird the clicks lead you to: one you can shoot, or else one on its way.
func guide_target() -> Bird:
	var best := best_target()
	if best or Config.click_range == 0:
		return best
	var score := INF
	for b in birds:
		if _coming(b):
			# Prefer the one the gun is nearly on, then the nearer one.
			var s := error_to(b) + b.pos.distance_to(muzzle()) * 0.4
			if s < score:
				score = s
				best = b
	return best

func best_target(within := 180.0) -> Bird:
	var best: Bird = null
	var score := within
	for b in birds:
		if in_reach(b):
			var e := error_to(b)
			if e < score:
				score = e
				best = b
	return best

## Clicks from the bird's side: quicker as you get closer, higher when the gun
## must go up, lower when it must come down. A double click means shoot.
func _aim_guide(dt: float) -> void:
	if not Config.aim_guide or phase != "drive":
		return
	_guide -= dt
	if _guide > 0.0:
		return
	var b := guide_target()
	if b == null:
		_guide = 0.1
		return
	var e := error_to(b)
	var tol := _tol(b)
	var ready := in_reach(b)
	if e < tol * 0.75:
		# The double click means shoot. A quick dull click means on it, but wait.
		Sfx.click("guide_on" if ready else "guide_far", -7.0 if ready else -9.0)
		_guide = 0.16
		return
	var d := lead_point(b) - muzzle()
	var up := rad_to_deg(atan2(d.y, Vector2(d.x, d.z).length())) - pitch
	var turn := wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)
	Sfx.click("guide" if ready else "guide_far", -13.0 if ready else -12.0, clampf(turn / _click_scale[0], -1.0, 1.0), pow(2.0, clampf(up / _click_scale[1], -1.0, 1.0)))
	_guide = clampf(e / _click_scale[2], 0.13, 0.55)

# ---------------------------------------------------------------- shooting

## trigger 0 is the main trigger, 1 the back trigger of a side by side.
func fire(trigger := 0) -> void:
	if _fire_wait > 0.0:
		return
	if reload_left > 0.0:
		if not one_at_a_time() or loaded() == 0:
			return
		reload_left = 0.0          # stop loading and shoot what is in there
	if phase != "drive":
		Speech.now("No shooting until the drive starts.")
		return
	var barrel := 0
	var round_ := 0
	match gun["type"]:
		"sxs": barrel = trigger
		"ou": barrel = first_barrel if chamber[first_barrel] else 1 - first_barrel
		_: round_ = maxi(chamber.find(true), 0)
	if not one_at_a_time():
		round_ = barrel
	if not chamber[round_]:
		Sfx.flat("dry", -4.0)
		if loaded() == 0:
			_once("empty", 6.0, "Empty. Press R to reload.")
		return
	chamber[round_] = false
	_fire_wait = gun.get("wait", 0.28)
	if gun["type"] == "auto":
		_action = [0.07, "auto_cycle"]
	elif gun["type"] == "pump":
		_action = [0.2, "pump"]
	elif gun["type"] == "lever":
		_action = [0.22, "lever_big"]
	var weight: float = shell["grams"] / 30.0
	drive_shots += 1
	shots += 1
	Sfx.flat(gun["sound"], _bang_gain(weight), 0.0, _bang_pitch(gun, weight))
	rumble.emit(1.0, 0.25)
	if online:
		Net.send("shot", [Config.gun, load_id])
	var target := best_target()
	var aimed := gun_dir()
	var was_pitch := pitch
	var kick: float = gun["kick"] * weight
	pitch += kick
	_recoil += kick
	yaw += randf_range(-0.8, 0.8) * kick * 0.4
	if was_pitch < _lowest():
		low_shots += 1
		_shot_note("Careful! That was a low shot. Keep your barrels up in the sky.")
		return
	if target == null:
		for b in birds:
			if not b.shot and elevation(b) > _lowest() and b.pos.distance_to(muzzle()) < 90.0 and rad_to_deg(aimed.angle_to(lead_point(b) - muzzle())) < level["tol"] * 1.5:
				_shot_note("Too far for that gun. Wait for the double click.", b)
				break
		return
	var to := lead_point(target) - muzzle()
	var err := rad_to_deg(aimed.angle_to(to))
	var tol: float = level["tol"] * gun["tol"][barrel] * _pattern(target)
	var far := to.length()
	var reach: float = gun["reach"][barrel] * shell["power"] / sqrt(_info(target.kind).get("tough", 1.0))
	var chance := 1.0 - smoothstep(tol * 0.75, tol * 1.35, err)
	chance *= 1.0 - 0.96 * smoothstep(reach * 0.85, reach * 1.3, far)
	if randf() < chance:
		if not online:
			_kill(target)
		elif Net.host:
			_settle(target.id, 1)
		else:
			Net.send("claim", [target.id])
	elif err <= tol * 0.9 and far > reach:
		_shot_note("Missed, too far for that cartridge.", target)
	elif err < 30.0:
		_shot_note("Missed, " + _why(target, aimed, to, err <= tol), target)

## Bigger cartridges are a little louder and deeper.
func _bang_gain(weight: float) -> float:
	return clampf((weight - 1.0) * 4.0, -2.5, 1.5)

func _bang_pitch(which: Dictionary, weight: float) -> float:
	return which["tone"] * randf_range(0.98, 1.02) * (1.0 - clampf(weight - 1.0, -0.3, 0.5) * 0.12)

## More pellets fill the pattern better, which matters most on small birds.
func _pattern(b: Bird) -> float:
	return clampf(pow(shell["count"] / 286.0, 0.12 + 0.3 * _info(b.kind).get("small", 0.4)), 0.75, 1.1)

func _why(b: Bird, aimed: Vector3, to: Vector3, lined_up: bool) -> String:
	if lined_up:
		return "at long range."
	var off := aimed.normalized() - to.normalized()
	var along := b.vel.normalized()
	var ahead := off.dot(along)
	if absf(ahead) > (off - along * ahead).length():
		return "in front." if ahead > 0.0 else "behind."
	return "too high." if aimed.y > to.normalized().y else "too low."

func _kill(b: Bird) -> void:
	hits += 1
	drive_hits += 1
	by_kind[b.kind] = by_kind.get(b.kind, 0) + 1
	_drop(b, true)
	_log_kill(b.id, "You shot %s.%s" % [_prize(b), " A right and left!" if _clock - _last_hit_at < 2.5 else ""])
	if _clock - _last_hit_at < 2.5:
		Speech.queue("%s down. A right and left!" % b.label.capitalize())
		_last_hit_at = -99.0
	else:
		Speech.queue("%s down." % b.label.capitalize())
		_last_hit_at = _clock

## A bird is hit and starts to fall. mine means it is yours to pick up.
func _drop(b: Bird, mine: bool) -> void:
	b.shot = true
	Sfx.at("hit", b.pos, 2.0, 14.0)
	Sfx.release(b.wings)
	b.wings = null
	birds.erase(b)
	falling.append({"pos": b.pos, "vel": b.vel, "label": b.label, "mine": mine})

func select_barrel() -> void:
	if one_at_a_time():
		Speech.now("This gun has one barrel and %d shots." % gun["shots"])
		return
	if gun["type"] == "single":
		Speech.now("This gun has one barrel and one shot.")
		return
	if gun["type"] == "sxs":
		Speech.now("Side by side has two triggers. Space for the right barrel, Enter for the left.")
		return
	first_barrel = 1 - first_barrel
	Sfx.flat("dry", -8.0, 0.0, 1.3)
	Speech.now("%s first. %s." % [String(gun["barrels"][first_barrel]).capitalize(), "Wider pattern, closer birds" if first_barrel == 0 else "Tighter pattern, further birds"])

func start_reload() -> void:
	if reload_left > 0.0:
		return
	if loaded() == chamber.size():
		Speech.now("Already loaded.")
		return
	if one_at_a_time():
		reload_left = 0.55
		return
	var spent := chamber.count(false)
	var total: float = gun["reload"] - (0.7 if spent == 1 and chamber.size() == 2 else 0.0)
	reload_left = total
	_reload_cues = [[total, "gun_open"], [total - 0.45, "shell_drop"], [total - 1.1, "shell_in"]]
	if spent == 2:
		_reload_cues.append([total - 1.75, "shell_in"])

func _reload(dt: float) -> void:
	if not _action.is_empty():
		_action[0] -= dt
		if _action[0] <= 0.0:
			Sfx.flat(_action[1], -7.0)
			_action = []
	if reload_left <= 0.0:
		return
	reload_left -= dt
	if one_at_a_time():
		if reload_left <= 0.0:
			# The first cartridge goes straight in the breech, the rest into the magazine.
			var empty := loaded() == 0
			chamber[chamber.rfind(false)] = true
			Sfx.flat("shell_in", -4.0, randf_range(-0.1, 0.1))
			if empty:
				_action = [0.3, "bolt_close"]
			if loaded() < chamber.size():
				reload_left = 0.95 if empty else 0.7
			elif not empty:
				Sfx.flat("dry", -8.0, 0.0, 0.9)
		return
	while not _reload_cues.is_empty() and reload_left <= _reload_cues[0][0]:
		Sfx.flat(_reload_cues.pop_front()[1], -5.0, randf_range(-0.15, 0.15))
	if reload_left <= 0.0:
		chamber = _full()
		Sfx.flat("gun_close", -3.0)

# ---------------------------------------------------------------- birds

func start_or_continue() -> void:
	if phase == "walk":
		if not _at_peg:
			where_is_peg()
		elif online:
			_ready_up()
		else:
			_start_drive()
	elif phase == "final":
		_finish_day()
	elif phase == "drive" and gun["type"] == "sxs":
		fire(1)

func _start_drive() -> void:
	phase = "drive"
	if not downs.is_empty():
		downs.clear()                # pickers-up gather the rest
	pos = _stand()
	yaw = 0.0
	pitch = 30.0
	_me_ready = false
	_friend_is_ready = false
	friend_drive_hits = 0
	friend_drive_shots = 0
	_waiting.clear()
	time_left = drive_seconds
	run_time = 0.0
	drive_shots = 0
	drive_hits = 0
	chamber = _full()
	reload_left = 0.0
	_spawn = randf_range(5.0, 22.0)
	_spawn_other = randf_range(8.0, 28.0)
	_said.clear()
	Sfx.at("horn", Vector3(pos.x * 0.5, 2, -60), 0.0, 45.0)
	Speech.now("Drive %d, %s. The beaters are coming through. The %s is in front of you." % [drive + 1, _drive_at(drive)["name"], _front()])
	if drive == 0:
		_say_friend_gun()

## What the birds come out of.
func _front() -> String:
	return "wood"

func _run_drive(dt: float) -> void:
	time_left -= dt
	run_time += dt
	for mark in [[60.0, "One minute left."], [120.0, "Two minutes left."]]:
		if time_left < mark[0] and drive_seconds > mark[0] and not _said.has(mark[1]):
			_said[mark[1]] = _clock
			Speech.queue(mark[1])
	if not in_charge():
		return
	if time_left <= 0.0:
		_end_drive()
		return
	for w in _waiting.duplicate():
		w["in"] -= dt
		if w["in"] <= 0.0:
			_waiting.erase(w)
			_break_cover(w)
	if time_left < 12.0:
		return
	_spawn -= dt
	_spawn_other -= dt
	if _spawn <= 0.0:
		_spawn = _quiet_spell() + _flush(true)
	if _spawn_other <= 0.0:
		_flush(false)
		_spawn_other = randf_range(10.0, 38.0)

func _break_cover(w: Dictionary) -> void:
	spawn(w["kind"], w["mine"], w["index"], w["route"])

## How long until something else breaks cover. Often a short wait, sometimes
## more than half a minute with nothing at all.
func _quiet_spell() -> float:
	var r := randf()
	if r < 0.22:
		return randf_range(2.0, 7.0)
	if r < 0.68:
		return randf_range(9.0, 20.0)
	return randf_range(21.0, 38.0)

## Birds break from the wood: usually one, sometimes a few, now and then a whole
## flush pouring out over several seconds. Returns how long it takes.
func _flush(mine: bool) -> float:
	var kind := _choose_kind()
	var r := randf()
	var n := 1
	var gap := 0.9
	match kind:
		"woodcock":
			n = 2 if r > 0.95 else 1
		"pigeon":
			n = 1 if r < 0.7 else randi_range(2, 3)
		"partridge":
			n = 1 if r < 0.3 else (randi_range(2, 4) if r < 0.75 else randi_range(5, 8))
			gap = 0.3
		_:
			if r > 0.93:
				n = randi_range(8, 12)
			elif r > 0.6:
				n = randi_range(2, 3)
	if not mine:
		n = mini(n, 3)
	var at := 0.0
	for i in n:
		# A covey leaves together on one line. Other birds pick their own way out.
		_waiting.append({"in": at, "kind": kind, "mine": mine, "index": i if kind == "partridge" else 0, "route": "front" if n > 1 else ""})
		at += randf_range(0.2, 1.8) * gap
	return at

func _choose_kind() -> String:
	var table: Dictionary = _drive_at(drive)["birds"]
	var total := 0
	for k in table:
		total += table[k]
	var r := randi() % total
	for k in table:
		r -= table[k]
		if r < 0:
			return k
	return "pheasant"

func spawn(kind: String, mine: bool, index: int, route := "") -> Bird:
	var s: Dictionary = SPECIES[kind]
	var b := Bird.new()
	b.kind = kind
	b.mine = mine
	b.label = kind
	if kind == "pheasant":
		b.label = ["cock pheasant", "hen pheasant"].pick_random()
	elif kind == "pigeon":
		b.label = "wood pigeon"
	var over := peg_pos(peg)
	if not mine:
		var other := peg
		while other == peg:
			other = randi_range(1, line)
		over = peg_pos(other)
	if route == "":
		var r := randf()
		if r < s["behind"]:
			route = "behind"
		elif r < 0.58 or not mine:
			route = "front"
		else:
			route = "left" if randf() < 0.5 else "right"
	var through := over + Vector3(randf_range(-13, 13), 0, randf_range(-9, 3))
	match route:
		"front":
			b.start = Vector3(over.x + randf_range(-38, 38), 0, -78)
		"behind":
			b.start = Vector3(over.x + randf_range(-30, 30), 0, 75)
			through.z = randf_range(4, 14)
		"left", "right":
			var sgn := -1.0 if route == "left" else 1.0
			through = over + Vector3(0, 0, randf_range(-27, -16))
			b.start = through + Vector3(sgn * 78, 0, randf_range(-14, 4))
	b.start += Vector3(index * 3.5, 0, index * 2.5)
	b.dir = (through + Vector3(index * 3.0, 0, 0) - b.start)
	b.dir.y = 0
	b.dir = b.dir.normalized()
	b.side = Vector3(-b.dir.z, 0, b.dir.x)
	b.height = randf_range(s["low"], s["high"]) + (_drive_at(drive)["high"] if kind == "pheasant" else 0.0)
	b.speed = s["speed"] * level["speed"] * randf_range(0.92, 1.08)
	b.phase = randf() * TAU
	b.wave = {"pheasant": 0.0, "partridge": 0.8, "woodcock": 3.2, "pigeon": 1.4}[kind]
	b.call_in = randf_range(0.2, 0.9)
	b.id = _next_id
	_next_id += 1
	_release_bird(b, index == 0)
	if online:
		var data := {"noise": index == 0}
		for k in SHARED:
			data[k] = b.get(k)
		Net.send("flush", [data])
	return b

func _release_bird(b: Bird, noise: bool) -> void:
	b.pos = _path(b, 0.0)
	b.vel = b.dir * b.speed
	birds.append(b)
	var up: String = _info(b.kind).get("takeoff", "takeoff_" + b.kind)
	if noise and up != "":
		Sfx.at(up, b.pos, 3.0 if b.mine else -3.0, 16.0)

const SHARED := ["id", "kind", "label", "mine", "start", "dir", "side", "height", "speed", "wave", "phase"]

func _path(b: Bird, along: float) -> Vector3:
	var p := b.start + b.dir * along
	p.y = 2.0 + (b.height - 2.0) * smoothstep(0.0, 48.0, along)
	p += b.side * sin(b.phase + along * 0.13) * b.wave
	if b.kind == "woodcock":
		p.y += sin(b.phase * 2.0 + along * 0.21) * 1.2
	return p

## Moves a bird along. False once it has flown right away.
func _advance(b: Bird, dt: float) -> bool:
	b.gone += b.speed * dt
	var p := _path(b, b.gone)
	b.vel = (p - b.pos) / dt
	b.pos = p
	return b.gone <= b.length

func _hears_wings(_b: Bird, far: float) -> bool:
	return far < 95.0

func _fly(dt: float) -> void:
	for b: Bird in birds.duplicate():
		if not _advance(b, dt):
			Sfx.release(b.wings)
			birds.erase(b)
			continue
		var far := b.pos.distance_to(muzzle())
		if b.wings == null and _hears_wings(b, far):
			b.wings = Sfx.loop_at("wings_" + _info(b.kind).get("wings", b.kind), b.pos, 6.0 if b.mine else 0.0, 11.0, randf_range(0.95, 1.05))
		if b.wings:
			b.wings.pos = b.pos
			b.wings.vel = b.vel
		b.call_in -= dt
		if b.call_in <= 0.0:
			b.call_in = randf_range(1.8, 3.4)
			if randf() < _info(b.kind)["call"] * b.chatty:
				var v = Sfx.at(_info(b.kind).get("voice", "call_" + b.kind), b.pos, 2.0 if b.mine else -4.0, _info(b.kind).get("carry", 13.0), randf_range(0.96, 1.05))
				if v:
					v.vel = b.vel
		if not b.mine and in_charge():
			_neighbours(b)

## The guns on the other pegs shoot at their own birds.
func _neighbours(b: Bird) -> void:
	for n in range(1, line + 1):
		if n == peg or b.tried.has(n):
			continue
		var g := peg_pos(n) + Vector3(0, 1.5, 0)
		if b.pos.distance_to(g) < 27.0:
			b.tried[n] = true
			_gun_heard(g, "gun_far", 1.0)
			if online:
				Net.send("neighbour", [g, "gun_far", 1.0])
			if randf() < 0.45:
				if online:
					killed_log[b.id] = 0
					Net.send("kill", [b.id, 0, b.pos, b.vel])
				_drop(b, false)
				return

## Another gun somewhere along the line.
func _gun_heard(at: Vector3, _sound: String, _tone: float) -> void:
	Sfx.at("gun_far", at, 4.0, 22.0, randf_range(0.94, 1.06), true)

func _fall(dt: float) -> void:
	for f in falling.duplicate():
		f["vel"] = f["vel"] * (1.0 - 0.7 * dt) + Vector3(0, -9.8 * dt, 0)
		f["pos"] += f["vel"] * dt
		if f["pos"].y <= 0.0:
			var p: Vector3 = f["pos"]
			p = _on_ground(p)
			f["pos"] = p
			_landed(p)
			falling.erase(f)
			if f["mine"]:
				downs.append(f)
			else:
				_others_down(f)

## A bird somebody else shot has landed. Only a shared dog cares.
func _others_down(_f: Dictionary) -> void:
	pass

## Where a bird ends up, kept inside the ground the dog can reach.
func _on_ground(p: Vector3) -> Vector3:
	return Vector3(clampf(p.x, -FIELD_X + 2, FIELD_X - 2), 0, clampf(p.z, FIELD_FRONT + 2, FIELD_BACK - 2))

func _landed(p: Vector3) -> void:
	Sfx.at("thump", p, 3.0, 12.0)

func _end_drive() -> void:
	if online and in_charge():
		Net.send("end_drive", [drive_hits, drive_shots, friend_drive_hits, friend_drive_shots])
	Sfx.at("horn", Vector3(pos.x * 0.5, 2, -50), 0.0, 45.0)
	_horns = [2.2]
	for b in birds:
		Sfx.release(b.wings)
	birds.clear()
	_waiting.clear()
	history.append({"hits": drive_hits, "shots": drive_shots, "friend": friend_drive_hits})
	var text := "End of drive %d. You shot %s with %s." % [drive + 1, _count(drive_hits, "bird"), _count(drive_shots, "shot")]
	if online:
		text += " %s shot %s with %s. %s" % [Net.friend, _count(friend_drive_hits, "bird"), _count(friend_drive_shots, "shot"), _standing()]
	text += _line_text()
	var lying := downs.size() + falling.filter(func(f): return f["mine"]).size() + (1 if dog_state == "out" and not dog_bird.is_empty() else 0)
	if lying > 0:
		text += " %s still to pick up. Press Q to send your dog." % _count(lying, "bird")
	if drive + 1 >= DRIVES:
		phase = "final"
		text += " That was the last drive. Press Enter to finish the day."
	else:
		drive += 1
		_scene()
		peg = next_peg(peg)
		phase = "walk"
		_at_peg = false
		_near_peg = 0
		text += " Next is drive %d, %s. %s You move to peg %d, %s. Walk there, or press N to go straight there." % [
			drive + 1, _drive_at(drive)["name"], _drive_at(drive)["about"], peg, _direction(peg_pos(peg))]
		text += _next_text()
	Speech.now(text)

## More to say at the end of a drive: about the rest of the line, and about the next one.
func _line_text() -> String:
	return ""

func _next_text() -> String:
	return ""

func _finish_day() -> void:
	phase = "over"
	day_over.emit(_summary({"kinds": by_kind, "history": history}))

func _summary(more: Dictionary) -> Dictionary:
	var s := {"hits": hits, "shots": shots, "picked": picked, "low": low_shots, "kinds": {}, "history": [], "online": was_online, "friend": Net.friend, "friend_hits": friend_hits, "friend_shots": friend_shots, "friend_gun": Net.friend_gun}
	s.merge(more, true)
	return s

# ---------------------------------------------------------------- the dog

func _is_water(_p: Vector3) -> bool:
	return false

func send_dog() -> void:
	if dog_state != "heel":
		Speech.now("Your dog is already working.")
		return
	Sfx.flat("whistle", -9.0)
	if downs.is_empty():
		Speech.queue("Nothing down to fetch.")
		return
	downs.sort_custom(func(a, b): return a["pos"].distance_to(pos) < b["pos"].distance_to(pos))
	dog_bird = downs.pop_front()
	dog_state = "out"
	dog_pos = pos + Vector3(0.8, 0, 0)

func pick_up() -> void:
	for d in downs:
		if d["pos"].distance_to(pos) < 3.5:
			downs.erase(d)
			picked += 1
			Sfx.flat("feathers", -4.0)
			Speech.now("Picked up a %s." % d["label"])
			return
	if downs.is_empty():
		Speech.now("No birds of yours on the ground.")
		return
	var near: Dictionary = downs[0]
	for d in downs:
		if d["pos"].distance_to(pos) < near["pos"].distance_to(pos):
			near = d
	Speech.now("Nearest bird down is %s." % _direction(near["pos"]))

func _dog(dt: float) -> void:
	var goal := dog_pos
	match dog_state:
		"heel":
			# Between drives the dog waits at the next peg and barks to guide you.
			goal = spot() if phase == "walk" else pos + Vector3(1.0, 0, 0.6)
			if phase == "walk" and not _at_peg:
				_next_bark -= dt
				if _next_bark <= 0.0 and dog_pos.distance_to(goal) < 1.0:
					_next_bark = randf_range(2.2, 3.4)
					Sfx.at("bark", dog_pos + Vector3(0, 0.5, 0), 2.0, 14.0)
		"out":
			goal = dog_bird["pos"]
			if dog_pos.distance_to(goal) < 0.6:
				dog_state = "back"
				Sfx.at("feathers", dog_pos, 4.0, 8.0)
		"back":
			goal = pos + Vector3(0.6, 0, 0)
			if dog_pos.distance_to(goal) < 0.9:
				dog_state = "heel"
				picked += 1
				Sfx.at("feathers", dog_pos, 0.0, 8.0)
				var more := ""
				if not downs.is_empty():
					more = " %s more down." % downs.size()
				Speech.queue("Good dog. %s to hand.%s" % [String(dog_bird["label"]).capitalize(), more])
				dog_bird = {}
	var before := dog_pos
	var swimming := _is_water(dog_pos)
	dog_pos = dog_pos.move_toward(goal, (4.0 if swimming else (9.0 if dog_state == "out" else 7.0)) * dt)
	var moving := before.distance_to(dog_pos) > 0.03 and dog_pos.distance_to(pos) > 1.6
	if _dog_run and swimming != _dog_swims:
		Sfx.release(_dog_run)
		_dog_run = null
	if moving and _dog_run == null:
		_dog_swims = swimming
		_dog_run = Sfx.loop_at("dog_swim" if swimming else "dog_run", dog_pos, -2.0, 6.0, 1.0 if swimming else 1.25)
	elif not moving and _dog_run:
		Sfx.release(_dog_run)
		_dog_run = null
	if _dog_run:
		_dog_run.pos = dog_pos
	if _dog_pant == null:
		_dog_pant = Sfx.loop_at("dog_pant", dog_pos, -14.0, 3.5)
	if _dog_pant:
		_dog_pant.pos = dog_pos + Vector3(0, 0.5, 0)
		_dog_pant.gain = -8.0 if dog_state != "heel" else -20.0

# ---------------------------------------------------------------- surroundings

func _countryside(dt: float) -> void:
	for i in range(_horns.size() - 1, -1, -1):
		_horns[i] -= dt
		if _horns[i] <= 0.0:
			_horns.remove_at(i)
			Sfx.at("horn", Vector3(pos.x * 0.5, 2, -50), 0.0, 45.0)
	_wildlife(dt, Vector3(pos.x, 0, -10), 30.0, 100.0, Vector2(5.0, 16.0))
	if phase == "drive":
		_beat -= dt
		if _beat <= 0.0:
			_beat = randf_range(0.7, 2.6)
			# The beating line works its way through the wood towards the guns.
			var z := lerpf(-62.0, -135.0, clampf(time_left / drive_seconds, 0.0, 1.0))
			var p := Vector3(pos.x + randf_range(-70, 70), 1, z)
			Sfx.at("beater_shout" if randf() < 0.12 else "beater_stick", p, 0.0, 26.0)

# ---------------------------------------------------------------- spoken help

static func _count(n: int, word: String) -> String:
	return "%d %s%s" % [n, word, "" if n == 1 else "s"]

func _once(key: String, gap: float, text: String) -> void:
	if _clock - _said.get(key, -999.0) > gap:
		_said[key] = _clock
		Speech.queue(text)

func _direction(p: Vector3) -> String:
	var d := p - pos
	var a := wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)
	return "%d metres %s" % [roundi(Vector2(d.x, d.z).length()), side_name(a)]

static func side_name(a: float) -> String:
	var names := ["ahead", "ahead to the right", "to the right", "behind to the right", "behind you", "behind to the left", "to the left", "ahead to the left"]
	return names[posmod(roundi(a / 45.0), 8)]

func where_is_peg() -> void:
	if pos.distance_to(peg_pos(peg)) < 3.0:
		Speech.now("You are at your peg, number %d." % peg)
	else:
		Speech.now("Your peg, number %d, is %s." % [peg, _direction(peg_pos(peg))])

func where_am_i() -> void:
	var facing := "the wood" if absf(yaw) < 45 else ("the stream" if absf(yaw) > 135 else ("the right end of the line" if yaw > 0 else "the left end of the line"))
	var on: String = {"grass": "grass", "dirt": "earth", "straw": "stubble", "mud": "wet ground", "leaves": "dead leaves", "gravel": "the track", "water": "the stream"}[surface_at(pos)]
	Speech.now("On %s, facing %s. Gun raised %d degrees. Your peg is %s." % [on, facing, roundi(pitch), _direction(peg_pos(peg)) if pos.distance_to(peg_pos(peg)) > 3.0 else "here"])

func call_bird() -> void:
	var near: Bird = null
	for b in birds:
		if near == null or b.pos.distance_to(pos) < near.pos.distance_to(pos):
			near = b
	if near == null:
		Speech.now("No birds in the air.")
		return
	var d := near.pos - muzzle()
	var a := wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)
	Speech.now("%s, %s, %d up, %d metres." % [near.label.capitalize(), side_name(a), roundi(elevation(near)), roundi(d.length())])

func status() -> void:
	if online:
		var clock := "%d minutes %d seconds left. " % [int(maxf(time_left, 0)) / 60, int(maxf(time_left, 0)) % 60] if phase == "drive" else ""
		Speech.now("%s%s %d down to pick up." % [clock, _standing(), downs.size()])
		return
	if phase == "drive":
		Speech.now("%d minutes %d seconds left. %s, %s. %s loaded. %d down to pick up." % [int(time_left) / 60, int(time_left) % 60, _count(drive_hits, "bird"), _count(drive_shots, "shot"), _count(loaded(), "cartridge"), downs.size()])
	else:
		Speech.now("Before drive %d of 6. Today: %s with %s, %d picked up." % [drive + 1, _count(hits, "bird"), _count(shots, "shot"), picked])

# ---------------------------------------------------------- with a friend

## True for a game alone, or for whoever created the online game.
func in_charge() -> bool:
	return not online or Net.host

func _side() -> float:
	return -1.0 if Net.host else 1.0

## Where you stand at the peg. Two players stand side by side.
func _stand() -> Vector3:
	return spot() + (Vector3(1.4 * _side(), 0, 0) if online else Vector3.ZERO)

func _standing() -> String:
	if hits == friend_hits:
		return "You are level on %d each." % hits
	return "Overall %s, %d to %d." % ["you are winning" if hits > friend_hits else Net.friend + " is winning", maxi(hits, friend_hits), mini(hits, friend_hits)]

func _ready_up() -> void:
	if _me_ready:
		Speech.now("Waiting for %s to be ready." % Net.friend)
		return
	_me_ready = true
	Net.send("ready_up")
	if not _friend_is_ready:
		Speech.now("Ready. Waiting for %s." % Net.friend)
	_try_start()

func _on_friend_ready() -> void:
	if phase != "walk":
		return
	_friend_is_ready = true
	if not _me_ready:
		Speech.queue("%s is ready." % Net.friend)
	_try_start()

func _try_start() -> void:
	if Net.host and _me_ready and _friend_is_ready and phase == "walk":
		Net.send("start_drive")
		_start_drive()

func _on_flushed(data: Dictionary) -> void:
	if not SPECIES.has(data.get("kind", "")):
		return
	var b := Bird.new()
	for k in SHARED:
		b.set(k, data[k])
	_release_bird(b, data["noise"])

func _bird(id: int) -> Bird:
	for b in birds:
		if b.id == id:
			return b
	return null

## Host only: the first claim on a bird gets it. who is 1 for the host, 2 for the guest.
func _settle(id: int, who: int) -> void:
	if not Net.host:
		return
	var b := _bird(id)
	if b == null or phase != "drive":
		if who == 2:
			Net.send("refuse")
		return
	Net.send("kill", [id, who, b.pos, b.vel])
	_award(b, who)

func _on_killed(id: int, who: int, at: Vector3, vel: Vector3) -> void:
	var b := _bird(id)
	if b == null:
		return
	b.pos = at
	b.vel = vel
	_award(b, who)

func _award(b: Bird, who: int) -> void:
	killed_log[b.id] = who
	if who == 0:
		_drop(b, false)
	elif (who == 1) == Net.host:
		_kill(b)
	else:
		friend_hits += 1
		friend_drive_hits += 1
		_drop(b, false)
		Speech.queue("%s got %s." % [Net.friend, _prize(b)])
		_log_kill(b.id, "%s got %s." % [Net.friend, _prize(b)])

func _prize(b: Bird) -> String:
	return _a(b.label)

static func _a(name_: String) -> String:
	return ("an " if name_.left(1).to_lower() in "aeio" else "a ") + name_

## Remembers a kill, so it can be heard again. The next comma always starts from the newest.
func _log_kill(id: int, text: String) -> void:
	kill_log.append([id, text])
	_log_at = kill_log.size()

## Says how a shot went, and keeps it with the kills. at is what you shot at.
func _shot_note(text: String, at: Bird = null) -> void:
	Speech.queue(text)
	if at:
		text += " %s, %d metres." % [at.label.left(1).to_upper() + at.label.substr(1), roundi(at.pos.distance_to(muzzle()))]
	_log_kill(JUST_A_SHOT, text)

## Comma goes back through the kills and shots, and full stop goes forward again.
func look_back(by: int) -> void:
	if kill_log.is_empty():
		Speech.now("No kills or shots yet.")
		return
	_log_at = clampi(_log_at + by, 0, kill_log.size() - 1)
	Speech.now("%s %d of %d." % [kill_log[_log_at][1], _log_at + 1, kill_log.size()])

func _on_friend_shot(which: int, with_load: String) -> void:
	if phase != "drive":
		return
	friend_shots += 1
	friend_drive_shots += 1
	_friend_bang(which, with_load)

## Your friend's own gun and cartridge, heard from where they are standing.
func _friend_bang(which: int, with_load: String) -> void:
	var g: Dictionary = Guns.LIST[clampi(which, 0, Guns.LIST.size() - 1)]
	var weight: float = Guns.LOADS[with_load]["grams"] / 30.0 if Guns.LOADS.has(with_load) else 1.0
	Sfx.at(g["sound"], friend_pos + Vector3(0, 1.5, 0), _bang_gain(weight), 5.0, _bang_pitch(g, weight), true)

func _say_friend_gun() -> void:
	if online and Net.friend_gun != "":
		Speech.queue("%s has the %s." % [Net.friend, Net.friend_gun])

## How you are holding yourself, and how much noise you make. Only rabbits care.
func _posture() -> int:
	return 0

func _my_noise() -> float:
	return 0.0

func _on_told(_what: String, _args: Array) -> void:
	pass

func _on_asked(what: String, _args: Array) -> void:
	if what == "pack_up" and Net.host and phase == "drive":
		_packer = Net.friend
		_end_drive()

## Finish early, for both players.
func pack_up_both() -> void:
	if phase != "drive":
		return
	if in_charge():
		if online:
			Net.send("tell", ["packed_up", []])
		_end_drive()
	else:
		Net.send("ask", ["pack_up", []])

func _on_friend_moved(to: Vector3, their_time: float, posture: int, noise: float) -> void:
	friend_posture = clampi(posture, 0, 5)
	friend_noise = noise
	_friend_step += to.distance_to(friend_pos)
	friend_pos = to
	if _friend_step > 0.85:
		_friend_step = 0.0
		Sfx.at("step_" + surface_at(to), to, -6.0 - 5.0 * minf(friend_posture, 3), 5.0)
	# Keep the guest's birds exactly in time with the host's.
	var drift := their_time - run_time
	if phase == "drive" and not Net.host and absf(drift) > 0.15 and their_time > 0.0 and run_time > 1.0:
		run_time = their_time
		time_left -= drift
		for b in birds:
			_retime(b, drift)

func _retime(b: Bird, drift: float) -> void:
	b.gone = maxf(0.0, b.gone + b.speed * drift)
	b.pos = _path(b, b.gone)

func _on_drive_ended(hh: int, hs: int, gh: int, gs: int) -> void:
	# The host's count is final, in case a shot went off as the horn blew.
	hits += gh - drive_hits
	shots += gs - drive_shots
	friend_hits += hh - friend_drive_hits
	friend_shots += hs - friend_drive_shots
	drive_hits = gh
	drive_shots = gs
	friend_drive_hits = hh
	friend_drive_shots = hs
	_end_drive()

func _on_friend_left() -> void:
	online = false
	if phase == "final" or phase == "over":
		return
	_next_id = 100000
	Speech.now("%s has left the game. You can carry on by yourself, or press Escape to leave." % Net.friend)
	_take_over()

## The friend has gone, so this computer now looks after the birds.
func _take_over() -> void:
	_spawn = randf_range(5.0, 15.0)
	_spawn_other = randf_range(8.0, 20.0)
