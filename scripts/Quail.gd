class_name Quail
extends Match
## Quail over a pointing dog. The dog ranges ahead of you until it winds birds, then stands
## still and its collar beeps. You walk up, send it in, and the covey bursts up in front of you.
## What you miss comes down further on in ones and twos, and the dog can find those again.
## Online both guns hunt over the same dog, which the host's game looks after.

const PLACES := [
	{"name": "Georgia pine woods", "about": "Tall open pines with grass and brambles underneath. Bobwhite quail, which sit tight for the dog.", "ground": "needles", "patch": "grass", "brush": "leaves",
		"sound": ["amb_q_pines"], "life": [["chickadee", 4], ["bluejay", 3], ["nuthatch", 2], ["woodpecker", 2], ["squirrel", 2]], "birds": {"bobwhite": 1}},
	{"name": "Oklahoma prairie", "about": "Tall grass and wind as far as you can hear. Big coveys of bobwhite, with some scaled quail that like to run.", "ground": "grass", "patch": "straw", "brush": "heather",
		"sound": ["amb_q_prairie"], "life": [["raven", 2], ["bluejay", 2], ["sparrows", 2], ["eagle", 1]], "birds": {"bobwhite": 4, "scaled": 1}},
	{"name": "New Mexico desert", "about": "Sand, cactus and thorn bushes. Scaled and Gambel's quail, and both would sooner run than fly, so do not hang about.", "ground": "sand", "patch": "gravel", "brush": "straw",
		"sound": ["amb_q_desert"], "life": [["raven", 4], ["woodpecker", 1], ["sparrows", 2]], "birds": {"scaled": 3, "gambel": 3}},
	{"name": "Arizona oak canyon", "about": "Dry oak hills above a creek. Small coveys of Montezuma quail that sit until the dog is on top of them, and Gambel's quail lower down.", "ground": "gravel", "patch": "leaves", "brush": "leaves",
		"sound": ["amb_q_canyon"], "life": [["steller", 3], ["raven", 2], ["woodpecker", 2]], "birds": {"montezuma": 3, "gambel": 1}},
	{"name": "California hills", "about": "Grassy hills and thick scrub. Large coveys of California quail, and fast mountain quail.", "ground": "straw", "patch": "grass", "brush": "heather",
		"sound": ["amb_q_hills"], "life": [["steller", 3], ["raven", 2], ["sparrows", 3], ["woodpecker", 1]], "birds": {"california": 4, "mountain": 2}},
]

## covey: how many live together. hold: about how long they sit for the dog, in seconds.
## runs: how likely they are to run on along the ground instead of sitting.
const KINDS := {
	"bobwhite": {"label": "bobwhite quail", "covey": [8, 14], "speed": 13.0, "low": 6.5, "high": 11.0, "wave": 0.5, "hold": 100.0, "runs": 0.08, "tough": 0.75, "small": 0.8, "call": 0.0, "wings": "quail"},
	"scaled": {"label": "scaled quail", "covey": [9, 16], "speed": 13.5, "low": 6.0, "high": 10.0, "wave": 0.4, "hold": 55.0, "runs": 0.7, "tough": 0.8, "small": 0.8, "call": 0.0, "wings": "quail"},
	"gambel": {"label": "Gambel's quail", "covey": [8, 15], "speed": 13.5, "low": 6.5, "high": 11.0, "wave": 0.6, "hold": 65.0, "runs": 0.5, "tough": 0.75, "small": 0.8, "call": 0.0, "wings": "quail"},
	"montezuma": {"label": "Montezuma quail", "covey": [4, 8], "speed": 12.5, "low": 7.5, "high": 12.0, "wave": 0.9, "hold": 160.0, "runs": 0.0, "tough": 0.75, "small": 0.8, "call": 0.0, "wings": "quail"},
	"california": {"label": "California quail", "covey": [10, 18], "speed": 13.0, "low": 6.5, "high": 11.0, "wave": 0.6, "hold": 75.0, "runs": 0.35, "tough": 0.75, "small": 0.8, "call": 0.0, "wings": "quail"},
	"mountain": {"label": "mountain quail", "covey": [5, 10], "speed": 14.5, "low": 7.0, "high": 12.0, "wave": 0.4, "hold": 70.0, "runs": 0.45, "tough": 0.9, "small": 0.7, "call": 0.0, "wings": "quail"},
}

const HALF := 230.0            # to the fence
const RAMP := 8.0              # how far a quail takes to get up to speed
const NOSE := 6.0              # how close the dog gets before it points
const COVEYS := 8

var place := 0
var covers: Array[Vector3] = []         # thick brush
var coveys: Array[Dictionary] = []      # host only: birds on the ground
var friend_downs: Array[Dictionary] = []
var dog_face := Vector3(0, 0, -1)
var following := false
var found := 0                          # how many times the dog has pointed
var flushed := 0
var furthest := 0

var _ahead := Vector3.ZERO              # where the dog is working towards
var _dog_want := Vector3.ZERO           # guest only: where the host says it is
var _quarter := 0.0
var _target := -1
var _pointed := -1
var _held := 0.0
var _patience := 60.0
var _run_in := INF
var _rest := 0.0
var _walk_up := false
var _friend_follows := false
var _lead_was := Vector3.ZERO
var _lead_way := Vector3.ZERO
var _lead_in := 0.0
var _feel_in := 0.0
var _up := false                        # a covey is in the air
var _up_at := Vector3.ZERO
var _came_down: Array[Vector3] = []
var _next_covey := 1
var _tell_in := 0.0
var _beep_in := 0.0
var _bell = null
var _asked_at := {}                     # so the same key twice means yes, do it

func set_up(where: int, how_long: int) -> void:
	place = clampi(where, 0, PLACES.size() - 1)
	set_minutes(how_long)

func _place() -> Dictionary:
	return PLACES[place]

func _info(kind: String) -> Dictionary:
	return KINDS[kind]

func _add_water() -> void:
	_scene()

func spot() -> Vector3:
	return pos

func _peg_near() -> int:
	return 0

func _arrive() -> void:
	pass

func _lowest() -> float:
	return 4.0

# ---------------------------------------------------------------- setting off

func begin(_start := 0) -> void:
	pos = Vector3(3.0 * _side() if online else 0.0, 0, HALF - 30.0)
	friend_pos = Vector3(-pos.x, 0, pos.z)
	dog_pos = Vector3(0, 0, pos.z - 4.0)
	dog_state = "wait"
	_dog_want = dog_pos
	_ahead = dog_pos
	_lead_was = pos
	yaw = 0.0
	pitch = 10.0
	if in_charge():
		_lay_out()
	if not online:
		_start_drive()
		return
	Speech.now("%s. Waiting for %s to get there." % [_place()["name"], Net.friend])
	if not Net.host:
		Net.send("ready_up")

func _on_friend_ready() -> void:
	if phase != "walk" or not Net.host:
		return
	Net.send("tell", ["land", [PackedVector3Array(covers)]])
	Net.send("start_drive")
	_start_drive()

func _lay_out() -> void:
	covers.clear()
	for i in 34:
		covers.append(Vector3(randf_range(-1, 1), 0, randf_range(-1, 1)) * (HALF - 14.0))
	coveys.clear()
	for i in roundi(COVEYS * randf_range(0.75, 1.25)):
		_add_covey(70.0)

## A covey in some brush, well away from the guns and from each other.
func _add_covey(clear: float) -> void:
	for i in 60:
		var p: Vector3 = covers.pick_random() + Vector3(randf_range(-4, 4), 0, randf_range(-4, 4))
		if _nearest_gun(p) < clear or coveys.any(func(c): return c["pos"].distance_to(p) < 60.0):
			continue
		var kind := _choose_kind()
		var size: Array = KINDS[kind]["covey"]
		_settle_at(kind, p, randi_range(size[0], size[1]), false, 0.0)
		return

func _settle_at(kind: String, p: Vector3, n: int, few: bool, wait: float) -> void:
	coveys.append({"id": _next_covey, "kind": kind, "pos": p, "n": n, "few": few, "ready": run_time + wait, "ran": 0, "call": randf_range(5.0, 40.0)})
	_next_covey += 1

func _choose_kind() -> String:
	var table: Dictionary = _place()["birds"]
	var total := 0
	for k in table:
		total += table[k]
	var r := randi() % total
	for k in table:
		r -= table[k]
		if r < 0:
			return k
	return "bobwhite"

func _start_drive() -> void:
	phase = "drive"
	run_time = 0.0
	time_left = drive_seconds
	chamber = _full()
	_rest = 9.0
	var left := "Stay as long as you like, and press Escape to pack up." if endless() else "You have %d minutes before dark." % roundi(drive_seconds / 60.0)
	var hello := "You and %s hunt over the same dog, and either of you can send it in. Most quail wins. " % Net.friend if online else ""
	Speech.now(hello + "%s. %s You have the %s, loaded. %s Press N to follow your dog, and G to hear where it is. When it finds quail it stops and its collar beeps. Get close, then press Q to send it in, and be ready." % [
		_place()["name"], _place()["about"], gun_text(), left])
	_say_friend_gun()

# ---------------------------------------------------------------- walking

func surface_at(p: Vector3) -> String:
	for c in covers:
		if c.distance_to(p) < 7.0:
			return _place()["brush"]
	return _place()["patch"] if sin(p.x * 0.045 + 1.0) + cos(p.z * 0.06) > 1.1 else _place()["ground"]

func _surface_name(s: String) -> String:
	return "Brush." if s == _place()["brush"] else ""

func _may_go(to: Vector3) -> bool:
	if maxf(absf(to.x), absf(to.z)) > HALF:
		_blocked("Fence. Turn back.", "hedge")
		return false
	return true

func _gait() -> float:
	return 3.0 if following or _walk_up else (5.5 if running else 2.4)

func _walk(dt: float) -> void:
	if move_in.length() > 0.15:
		_stop_walking()
	var to = null
	if following and dog_state == "hunt":
		to = _ahead
	elif _walk_up:
		to = _behind_dog()
	if to == null:
		super(dt)
		return
	var d: Vector3 = to - pos
	d.y = 0.0
	if _walk_up and d.length() < 0.6:
		_walk_up = false
		_face(dog_pos + dog_face * NOSE)
		pitch = 10.0
		Speech.now("You are just behind your dog, facing the birds. Press Q to send it in.")
		return
	if d.length() < 2.0 and following:
		super(dt)
		return
	if absf(aim_in.x) < 0.1:
		var turn := wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)
		yaw = wrapf(yaw + clampf(turn, -110.0 * dt, 110.0 * dt), -180.0, 180.0)
	# Walk where you are going, even while you swing round to face it.
	var way := d.normalized()
	var a := deg_to_rad(yaw)
	move_in = Vector2(way.dot(Vector3(cos(a), 0, sin(a))), way.dot(Vector3(sin(a), 0, -cos(a))))
	super(dt)
	move_in = Vector2.ZERO

func _stop_walking() -> void:
	_walk_up = false
	if following:
		following = false
		_say_following()

func _say_following() -> void:
	if online and not Net.host:
		Net.send("ask", ["follow", [following]])

## A good place to stand: a few steps behind the dog, with the birds beyond it.
func _behind_dog() -> Vector3:
	var side := Vector3(-dog_face.z, 0, dog_face.x) * (2.5 * _side() if online else 0.0)
	var p := dog_pos - dog_face * 3.5 + side
	return Vector3(clampf(p.x, -HALF + 1, HALF - 1), 0, clampf(p.z, -HALF + 1, HALF - 1))

func _face(p: Vector3) -> void:
	yaw = rad_to_deg(atan2(p.x - pos.x, -(p.z - pos.z)))
	_yaw_v = 0.0

## N: follow the dog, or walk up behind it when it is on point.
func go_to_peg() -> void:
	if phase != "drive":
		return
	if following or _walk_up:
		_stop_walking()
		Speech.now("Stopped.")
		return
	match dog_state:
		"point":
			_walk_up = true
			Speech.now("Walking up behind your dog.")
		"rush":
			Speech.now("Your dog has gone in. Be ready.")
		"fetch", "carry":
			Speech.now("Your dog is still picking up. Wait for it, then press N.")
		_:
			if dog_state == "wait" and _up:
				Speech.now("Wait. There are still birds getting up.")
				return
			if dog_state == "wait" and _lying() > 0 and not _twice("leave"):
				Speech.now("%s still down. Press Q to send your dog, or N again to leave %s." % [_tally(_lying()), "it" if _lying() == 1 else "them"])
				return
			following = true
			_say_following()
			if dog_state == "wait":
				Sfx.flat("whistle", -12.0)
				_order("hunt")
			Speech.now("Following your dog.")

## True the second time the same thing is asked within a few seconds.
func _twice(what: String) -> bool:
	var again: bool = _clock - _asked_at.get(what, -99.0) < 6.0
	_asked_at[what] = -99.0 if again else _clock
	return again

# ---------------------------------------------------------------- the dog, for the player

func _doing() -> String:
	return {"hunt": "hunting", "point": "on point", "rush": "going in", "fetch": "going for a bird", "carry": "bringing a bird back"}.get(dog_state, "waiting")

## G says where the dog is. A second press turns you to face it.
func see_dog() -> void:
	if _twice("dog"):
		where_is_peg()
		return
	Speech.now("Your dog is %s, %s." % [_doing(), _direction(dog_pos)])

## F turns to face it straight away.
func where_is_peg() -> void:
	_face(dog_pos)
	Speech.now("Facing your dog, %d metres. It is %s." % [roundi(dog_pos.distance_to(pos)), _doing()])

## Q sends the dog in to put the birds up, and afterwards to fetch what you shot.
func send_dog() -> void:
	if phase != "drive":
		Speech.now("You have finished shooting." if phase == "final" else "Not started yet.")
		return
	match dog_state:
		"point":
			var far := dog_pos.distance_to(pos)
			var asked := _twice("release")
			if far > 15.0 and not asked:
				Speech.now("You are %d metres from your dog, too far for a good shot. N walks you up. Press Q again to send it in anyway." % roundi(far))
				return
			if online and dog_pos.distance_to(friend_pos) > 25.0 and not asked:
				Speech.now("%s is still %d metres from the dog. Press Q again to send it in anyway." % [Net.friend, roundi(dog_pos.distance_to(friend_pos))])
				return
			_walk_up = false
			Sfx.flat("whistle", -9.0)
			_order("release")
		"hunt", "wait":
			if _up:
				Speech.now("Wait. There are still birds getting up.")
			elif _lying() == 0:
				Speech.now("Your dog has not found anything yet. Press N to follow it." if dog_state == "hunt" else "Nothing down to fetch. Press N to hunt on.")
			else:
				Sfx.flat("whistle", -9.0)
				_order("fetch")
		_: Speech.now("Your dog is already working.")

func _order(what: String) -> void:
	if in_charge():
		_obey(what)
	else:
		Net.send("ask", ["dog", [what]])

func _obey(what: String) -> void:
	if phase != "drive":
		return
	match what:
		"release":
			if dog_state == "point":
				_set_dog("rush")
		"fetch":
			if dog_state in ["hunt", "wait"] and not _up:
				_next_bird()
		"hunt":
			if dog_state == "wait" and not _up:
				_set_dog("hunt")

## Birds on the ground, or about to be, whoever shot them.
func _lying() -> int:
	return downs.size() + friend_downs.size() + falling.size()

# ---------------------------------------------------------------- the dog at work

## Host only. Both computers then hear about it through _dog_news.
func _set_dog(state: String) -> void:
	if online:
		Net.send("tell", ["dog", [state, dog_pos, dog_face]])
	_dog_news(state)

func _dog_news(state: String) -> void:
	dog_state = state
	match state:
		"point":
			found += 1
			var was := following
			_stop_walking()
			_beep_in = 0.0
			Speech.now("Point! Your dog has found quail, %s.%s" % [_direction(dog_pos), " You stop." if was else ""])
		"hunt": _walk_up = false
		"rush":
			_walk_up = false
			Sfx.at("quail_brush", dog_pos, 5.0, 12.0, randf_range(0.95, 1.05))

func _dog(dt: float) -> void:
	var before := dog_pos
	if in_charge():
		if phase == "drive":
			_work(dt)
	else:
		# Keep up with where the host says it is.
		dog_pos = dog_pos.move_toward(_dog_want, maxf(9.0, dog_pos.distance_to(_dog_want) * 6.0) * dt)
	_dog_sounds(dt, before.distance_to(dog_pos) / maxf(dt, 0.001) > 0.6)
	if online and Net.host and phase == "drive":
		_tell_in -= dt
		if _tell_in <= 0.0:
			_tell_in = 0.12
			Net.send("tell", ["at", [dog_pos, _ahead]])

func _go(to: Vector3, speed: float, dt: float) -> void:
	to = Vector3(clampf(to.x, -HALF + 2, HALF - 2), 0, clampf(to.z, -HALF + 2, HALF - 2))
	dog_pos = dog_pos.move_toward(to, speed * dt)

func _work(dt: float) -> void:
	_feel_in -= dt
	if _feel_in <= 0.0:
		_feel_in = 0.2
		_feet()
	match dog_state:
		"wait":
			_rest -= dt
			if _rest <= 0.0 and not _up and _lying() == 0:
				_set_dog("hunt")
		"hunt": _hunt(dt)
		"point": _hold(dt)
		"rush":
			var c := _covey(_pointed)
			if c.is_empty():
				_dog_waits()
				return
			_go(c["pos"], 5.5, dt)
			if dog_pos.distance_to(c["pos"]) < 0.8:
				_burst(c)
		"fetch":
			if dog_bird.is_empty() or not (dog_bird in downs or dog_bird in friend_downs):
				_next_bird()          # somebody picked it up first
				return
			_go(dog_bird["pos"], 8.0, dt)
			if dog_pos.distance_to(dog_bird["pos"]) < 0.6:
				_forget(dog_bird["id"])
				if online:
					Net.send("tell", ["taken", [dog_bird["id"]]])
				Sfx.at("feathers", dog_pos, 4.0, 8.0)
				_set_dog("carry")
		"carry":
			var owner_at := pos if dog_bird["mine"] else friend_pos
			_go(owner_at, 7.0, dt)
			if dog_pos.distance_to(owner_at) < 1.0:
				if dog_bird["mine"]:
					_to_hand(dog_bird["label"])
				elif online:
					Net.send("tell", ["to_hand", [dog_bird["label"]]])
				_next_bird()

func _dog_waits(secs := 3.0) -> void:
	dog_bird = {}
	_pointed = -1
	_rest = secs
	_set_dog("wait")

func _next_bird() -> void:
	var list := downs + friend_downs
	if list.is_empty():
		_dog_waits(2.0 if falling.is_empty() else 5.0)
		return
	list.sort_custom(func(a, b): return a["pos"].distance_to(dog_pos) < b["pos"].distance_to(dog_pos))
	dog_bird = list[0]
	_set_dog("fetch")

func _forget(id: int) -> void:
	downs = downs.filter(func(d): return d["id"] != id)
	friend_downs = friend_downs.filter(func(d): return d["id"] != id)

func _to_hand(label: String) -> void:
	picked += 1
	Sfx.at("feathers", pos + Vector3(0.6, 0, 0), 0.0, 8.0)
	Speech.queue("Good dog. %s to hand.%s" % [label.left(1).to_upper() + label.substr(1), " %d more down." % downs.size() if not downs.is_empty() else ""])

func _covey(id: int) -> Dictionary:
	for c in coveys:
		if c["id"] == id:
			return c
	return {}

## Whoever is following leads the hunt. Otherwise the dog keeps in front of the nearest gun.
func _leader() -> Vector3:
	if not online or following:
		return pos
	if _friend_follows:
		return friend_pos
	return pos if dog_pos.distance_to(pos) <= dog_pos.distance_to(friend_pos) else friend_pos

func _hunt(dt: float) -> void:
	var lead := _leader()
	_lead_in -= dt
	if _lead_in <= 0.0:
		_lead_in = 3.0
		var moved := lead - _lead_was
		_lead_was = lead
		_lead_way = moved.normalized() if moved.length() > 2.5 and moved.length() < 25.0 else Vector3.ZERO
		if not (following or _friend_follows) and _lead_way != Vector3.ZERO:
			_target = -1              # you are choosing the way, so it looks where you go
	var c := _covey(_target)
	if c.is_empty():
		c = _choose_covey(lead)
		_target = c.get("id", -1)
	var goal: Vector3 = c["pos"] if not c.is_empty() else lead + (Vector3(0, 0, -30) if _lead_way == Vector3.ZERO else _lead_way * 30.0)
	var d := goal - lead
	var far := d.length()
	var way := d.normalized() if far > 0.5 else Vector3.FORWARD
	_ahead = lead + way * minf(26.0, far)
	_quarter += dt * 0.5
	var wide := clampf(far * 0.4, 0.0, 17.0)
	if far < 28.0:
		wide = clampf(dog_pos.distance_to(goal) * 0.25, 0.0, 6.0)
	_go(_ahead + Vector3(-way.z, 0, way.x) * sin(_quarter) * wide, 6.5, dt)
	for o in coveys:
		if o["ready"] <= run_time and o["pos"].distance_to(dog_pos) < NOSE + (0.0 if o["few"] else 1.5):
			_find(o)
			return

## Usually one of the nearer ones, not always the nearest, and roughly the way you are walking.
func _choose_covey(lead: Vector3) -> Dictionary:
	var best := {}
	var score := INF
	for c in coveys:
		if c["ready"] > run_time + 8.0:
			continue
		var d: Vector3 = c["pos"] - lead
		var s := d.length() * randf_range(0.7, 1.4) + 10.0
		if not (following or _friend_follows) and _lead_way != Vector3.ZERO:
			s *= 2.2 - 1.8 * d.normalized().dot(_lead_way)
		if s < score:
			score = s
			best = c
	return best

func _find(c: Dictionary) -> void:
	_pointed = c["id"]
	_target = -1
	var d: Vector3 = c["pos"] - dog_pos
	dog_face = d.normalized() if d.length() > 0.5 else (dog_pos - _leader()).normalized()
	if dog_face.length() < 0.5:
		dog_face = Vector3.FORWARD
	_held = 0.0
	var k: Dictionary = KINDS[c["kind"]]
	_patience = k["hold"] * randf_range(0.7, 1.3)
	_run_in = randf_range(6.0, 14.0) if not c["few"] and c["ran"] < 2 and randf() < k["runs"] else INF
	_set_dog("point")

## Steady on point, until you send it in or the birds lose their nerve.
func _hold(dt: float) -> void:
	var c := _covey(_pointed)
	if c.is_empty():
		_dog_waits()
		return
	_held += dt
	if _held > _run_in:
		_run_in = INF
		if _nearest_gun(c["pos"]) > 14.0:
			var away := (c["pos"] as Vector3 - _leader()).normalized().rotated(Vector3.UP, randf_range(-0.7, 0.7))
			c["pos"] = _inside(c["pos"] + away * randf_range(22.0, 38.0))
			c["ran"] += 1
			_target = c["id"]
			if online:
				Net.send("tell", ["running", []])
			_running()
			_set_dog("hunt")
			return
	if _held > _patience:
		if online:
			Net.send("tell", ["nervous", []])
		_nervous()
		_burst(c)

func _running() -> void:
	Speech.now("The birds are running. Your dog is moving up after them. Press N to follow.")

func _nervous() -> void:
	Speech.queue("They would not wait.")

func _inside(p: Vector3) -> Vector3:
	return Vector3(clampf(p.x, -HALF + 12, HALF - 12), 0, clampf(p.z, -HALF + 12, HALF - 12))

func _nearest_gun(p: Vector3) -> float:
	return minf(p.distance_to(pos), p.distance_to(friend_pos)) if online else p.distance_to(pos)

## Birds you walk right on to go up by themselves.
func _feet() -> void:
	for c in coveys.duplicate():
		if c["ready"] <= run_time and _nearest_gun(c["pos"]) < 2.5:
			_burst(c)

## A shot close by can put up birds that were sitting tight.
func _bang(at: Vector3) -> void:
	for c in coveys.duplicate():
		if c["ready"] <= run_time and c["pos"].distance_to(at) < 32.0 and randf() < (0.8 if c["id"] == _pointed else 0.3):
			_burst(c)

func _dog_sounds(dt: float, moving: bool) -> void:
	if moving and dog_pos.distance_to(pos) > 1.2:
		if _dog_run == null:
			_dog_run = Sfx.loop_at("dog_run", dog_pos, 1.0, 7.0, 1.2)
		if _bell == null:
			_bell = Sfx.loop_at("quail_bell", dog_pos, -3.0, 9.0)
	else:
		Sfx.release(_dog_run)
		Sfx.release(_bell)
		_dog_run = null
		_bell = null
	if _dog_pant == null:
		_dog_pant = Sfx.loop_at("dog_pant", dog_pos, -12.0, 4.0)
	for v in [_dog_run, _bell, _dog_pant]:
		if v:
			v.pos = dog_pos + Vector3(0, 0.5, 0)
	if dog_state == "point" and phase == "drive":
		_beep_in -= dt
		if _beep_in <= 0.0:
			_beep_in = 1.7
			Sfx.at("quail_beeper", dog_pos + Vector3(0, 0.6, 0), 0.0, 14.0)

# ---------------------------------------------------------------- birds up

## Host only. Most go up in one roar. One or two may sit until you think it is all over.
func _burst(c: Dictionary) -> void:
	coveys.erase(c)
	flushed += 1
	var at: Vector3 = c["pos"]
	var from := pos
	if online:
		var both := pos.distance_to(at) < 45.0 and friend_pos.distance_to(at) < 45.0
		from = (pos + friend_pos) / 2.0 if both else (pos if pos.distance_to(at) <= friend_pos.distance_to(at) else friend_pos)
	var out := at - from
	out.y = 0.0
	out = out.normalized() if out.length() > 0.5 else dog_face
	var n: int = c["n"]
	var late = 0 if n < 5 else [0, 0, 1, 1, 2, 3].pick_random()
	var wait := randf_range(0.1, 0.5)
	for i in n:
		var when := wait
		if i >= n - late:
			when = wait + randf_range(1.5, 5.5)
		else:
			wait += randf_range(0.03, 0.22) if n > 4 else randf_range(0.2, 1.3)
		var turn := randfn(0.0, 0.42)
		if randf() < 0.04:
			turn += PI                # straight back over your head
		_waiting.append({"in": when, "kind": c["kind"], "start": at + Vector3(randf_range(-2.5, 2.5), 0, randf_range(-2.5, 2.5)), "dir": out.rotated(Vector3.UP, clampf(turn, -1.1, 1.1) if absf(turn) < 2.0 else turn), "roar": i == 0 and n > 4})
	if not _up:
		_came_down.clear()
	_up = true
	_up_at = at
	if online:
		Net.send("tell", ["up", [at]])
	if dog_state in ["point", "rush"] and _pointed == c["id"]:
		_dog_waits()

func _rise(w: Dictionary) -> void:
	var k: Dictionary = KINDS[w["kind"]]
	var b := Bird.new()
	b.kind = w["kind"]
	b.label = k["label"]
	b.start = w["start"]
	b.dir = w["dir"]
	b.side = Vector3(-b.dir.z, 0, b.dir.x)
	b.height = randf_range(k["low"], k["high"])
	b.speed = k["speed"] * level["speed"] * randf_range(0.92, 1.08)
	b.phase = randf() * TAU
	b.wave = k["wave"]
	b.length = randf_range(115.0, 190.0)
	b.id = _next_id
	_next_id += 1
	_release_bird(b, w["roar"])
	if online:
		var data := {"noise": w["roar"], "length": b.length}
		for key in SHARED:
			data[key] = b.get(key)
		Net.send("flush", [data])

func _on_flushed(data: Dictionary) -> void:
	if not KINDS.has(data.get("kind", "")) or phase != "drive":
		return
	var b := Bird.new()
	for k in SHARED + ["length"]:
		b.set(k, data[k])
	_release_bird(b, data["noise"])

func _release_bird(b: Bird, noise: bool) -> void:
	b.pos = _path(b, 0.0)
	b.vel = b.dir * b.speed * 0.5
	birds.append(b)
	if noise:
		Sfx.at("quail_covey", b.pos, 5.0, 14.0, randf_range(0.96, 1.04))
	else:
		Sfx.at("takeoff_quail", b.pos, 0.0, 10.0, randf_range(0.92, 1.1))

## Up steeply from a standing start, then away level, and down into cover a long way off.
func _path(b: Bird, along: float) -> Vector3:
	var gone := along * along / (2.0 * RAMP) if along < RAMP else along - RAMP / 2.0
	var p := b.start + b.dir * gone
	p += b.side * (sin(b.phase + gone * 0.13) - sin(b.phase)) * b.wave
	p.y = 0.3 + (b.height - 0.3) * smoothstep(0.0, 12.0, gone) * (1.0 - 0.9 * smoothstep(b.length - 35.0, b.length, along))
	return p

func _advance(b: Bird, dt: float) -> bool:
	if super(b, dt):
		return true
	if in_charge():
		_comes_down(b)
	return false

func _hears_wings(b: Bird, far: float) -> bool:
	return far < 65.0 and birds.filter(func(o): return o.wings != null).size() < 8

## Survivors sit in ones and twos where they land.
func _comes_down(b: Bird) -> void:
	var p := _inside(b.pos)
	_came_down.append(p)
	for c in coveys:
		if c["few"] and c["kind"] == b.kind and c["n"] < 3 and c["pos"].distance_to(p) < 22.0:
			c["n"] += 1
			return
	_settle_at(b.kind, p, 1, true, randf_range(8.0, 18.0))
	var few := coveys.filter(func(c): return c["few"])
	if few.size() > 9:
		coveys.erase(few[0])          # the oldest have crept off

func _run_drive(dt: float) -> void:
	run_time += dt
	if not endless():
		time_left -= dt
		for mark in [[60.0, "One minute of light left."], [300.0, "Five minutes of light left."]]:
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
			_rise(w)
	if _up and _waiting.is_empty() and falling.is_empty() and birds.all(func(b): return _nearest_gun(b.pos) > 75.0):
		_all_away()
	if coveys.filter(func(c): return not c["few"]).size() < 4:
		_add_covey(110.0)
	for c in coveys:
		c["call"] -= dt
		if c["call"] <= 0.0:
			c["call"] = randf_range(25.0, 80.0)
			if c["ready"] <= run_time and c["id"] != _pointed and _nearest_gun(c["pos"]) < 170.0:
				if online:
					Net.send("tell", ["whistle", [c["kind"], c["pos"]]])
				_whistle(c["kind"], c["pos"])

func _whistle(kind: String, at: Vector3) -> void:
	Sfx.at("quail_" + kind, at + Vector3(0, 0.4, 0), 0.0, 16.0, randf_range(0.97, 1.03))

## They are out of reach. You can already see where the last of them will come down.
func _all_away() -> void:
	_up = false
	for b in birds:
		_came_down.append(_inside(_path(b, b.length)))
	var middle := Vector3.ZERO
	for p in _came_down:
		middle += p
	if not _came_down.is_empty():
		middle /= _came_down.size()
	if dog_state == "wait":
		_rest = 3.0
	if online:
		Net.send("tell", ["away", [_up_at, middle, _came_down.size()]])
	_flush_over(_up_at, middle, _came_down.size())
	_came_down.clear()

func _flush_over(from: Vector3, middle: Vector3, left: int) -> void:
	_up = false
	if pos.distance_to(from) > 90.0:
		return
	var text := ""
	if _lying() > 0:
		text = "%s down. Press Q to send your dog. " % _tally(_lying())
	if left > 0:
		text += "%s came down %s." % ["One" if left == 1 else "%d" % left, _direction(middle)]
	Speech.queue(text if text != "" else "That was all of them.")

# ---------------------------------------------------------------- shooting

func fire(trigger := 0) -> void:
	if phase != "drive":
		Speech.now("You have finished shooting." if phase == "final" else "Not started yet.")
		return
	if _friend_in_the_way():
		_once("friend", 2.0, "%s is in front of you. Do not shoot." % Net.friend)
		return
	var before := shots
	super(trigger)
	if shots > before:
		_walk_up = false
		if in_charge():
			_bang(pos)

func _friend_in_the_way() -> bool:
	if not online or pitch > 25.0:
		return false
	var d := friend_pos - pos
	d.y = 0.0
	return d.length() > 1.0 and d.length() < 80.0 and absf(wrapf(rad_to_deg(atan2(d.x, -d.z)) - yaw, -180.0, 180.0)) < 8.0

func _on_friend_shot(which: int, with_load: String) -> void:
	super(which, with_load)
	if in_charge() and phase == "drive":
		_bang(friend_pos)

func _kill(b: Bird) -> void:
	furthest = maxi(furthest, roundi(b.pos.distance_to(muzzle())))
	super(b)

func _drop(b: Bird, mine: bool) -> void:
	super(b, mine)
	falling[-1]["id"] = b.id

func _others_down(f: Dictionary) -> void:
	friend_downs.append(f)

func _on_ground(p: Vector3) -> Vector3:
	return Vector3(clampf(p.x, -HALF + 3, HALF - 3), 0, clampf(p.z, -HALF + 3, HALF - 3))

func pick_up() -> void:
	var had := downs.duplicate()
	super()
	for d in had:
		if not d in downs:
			if online:
				Net.send("tell" if Net.host else "ask", ["taken", [d["id"]]])

# ---------------------------------------------------------------- with a friend

func _on_told(what: String, args: Array) -> void:
	if what == "land":
		covers.assign(Array(args[0]))
		return
	if phase != "drive":
		return
	match what:
		"at":
			_dog_want = args[0]
			_ahead = args[1]
		"dog":
			_dog_want = args[1]
			dog_face = args[2]
			if args[0] == "point":
				dog_pos = args[1]
			_dog_news(args[0])
		"up":
			_up = true
			flushed += 1
			_up_at = args[0]
		"away": _flush_over(args[0], args[1], args[2])
		"running": _running()
		"nervous": _nervous()
		"whistle":
			if KINDS.has(args[0]):
				_whistle(args[0], args[1])
		"taken": _forget(args[0])
		"to_hand": _to_hand(args[0])
		"packed_up": _packer = Net.friend

func _on_asked(what: String, args: Array) -> void:
	match what:
		"dog":
			if Net.host:
				_obey(args[0])
		"follow": _friend_follows = args[0]
		"taken": _forget(args[0])
		_: super(what, args)

func _take_over() -> void:
	_friend_follows = false
	friend_downs.clear()
	falling = falling.filter(func(f): return f["mine"])
	if covers.is_empty():
		_lay_out()
	if phase == "walk":
		_start_drive()
		return
	if coveys.is_empty():
		for i in COVEYS:
			_add_covey(50.0)
	_target = -1
	_up = not birds.is_empty()
	if dog_state != "point" or _covey(_pointed).is_empty():
		_dog_waits()

func _standing() -> String:
	if hits == friend_hits:
		return "You are level on %d each." % hits
	return "%s, %d to %d." % ["You are winning" if hits > friend_hits else Net.friend + " is winning", maxi(hits, friend_hits), mini(hits, friend_hits)]

# ---------------------------------------------------------------- finishing and help

static func _tally(n: int) -> String:
	return "%d quail" % n

func start_or_continue() -> void:
	if phase == "final":
		_finish_day()
	elif phase == "drive" and gun["type"] == "sxs":
		fire(1)
	elif phase == "walk":
		Speech.now("Waiting for %s to get there." % Net.friend)

func _end_drive() -> void:
	if online and in_charge():
		Net.send("end_drive", [drive_hits, drive_shots, friend_drive_hits, friend_drive_shots])
	for b in birds:
		Sfx.release(b.wings)
	birds.clear()
	_waiting.clear()
	_up = false
	following = false
	_walk_up = false
	reload_left = 0.0
	phase = "final"
	var text := ("It is too dark to shoot." if time_left < 1.0 else ("%s has packed up, so it is over." % _packer if _packer != "" else "You unload and pack up.")) + " You shot %s with %s." % [_tally(hits), _count(shots, "shot")]
	if online:
		text += " %s shot %s with %s. %s" % [Net.friend, _tally(friend_hits), _count(friend_shots, "shot"), _standing()]
	if picked < hits:
		text += " Your dog brings in the last %s." % ("one" if hits - picked == 1 else str(hits - picked))
		picked = hits
	downs.clear()
	friend_downs.clear()
	falling.clear()
	dog_state = "wait"
	Speech.now(text + " Press Enter to finish.")

func pack_up() -> void:
	if phase == "drive":
		_end_drive()
	else:
		_finish_day()

func _finish_day() -> void:
	phase = "over"
	var kinds := {}
	for k in by_kind:
		kinds[KINDS[k]["label"]] = by_kind[k]
	day_over.emit(_summary({"mode": "quail", "kinds": kinds, "site": _place()["name"], "found": found, "flushed": flushed, "furthest": furthest}))

func _countryside(dt: float) -> void:
	_wildlife(dt, pos, 25.0, 90.0, Vector2(6.0, 18.0))

func where_am_i() -> void:
	var on: String = {"needles": "pine needles", "leaves": "dead leaves", "grass": "grass", "straw": "dry grass", "heather": "thick brush", "sand": "sand", "gravel": "stones"}[surface_at(pos)]
	var facing: String = ["north", "north east", "east", "south east", "south", "south west", "west", "north west"][posmod(roundi(yaw / 45.0), 8)]
	var friend := " %s is %s." % [Net.friend, _direction(friend_pos)] if online else ""
	Speech.now("%s, on %s, facing %s. Gun raised %d degrees. Your dog is %s, %s.%s" % [_place()["name"], on, facing, roundi(pitch), _doing(), _direction(dog_pos), friend])

func call_bird() -> void:
	if birds.is_empty():
		see_dog()
	else:
		super()

func status() -> void:
	var score := "%s, %s. %s loaded.%s" % [_tally(hits), _count(shots, "shot"), _count(loaded(), "cartridge"), " %d of yours down to pick up." % downs.size() if not downs.is_empty() else ""]
	Speech.now((_clock_text("left") if phase == "drive" else "") + score + (" " + _standing() if online else ""))
