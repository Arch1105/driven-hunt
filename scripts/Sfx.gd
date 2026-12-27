extends Node
## Stereo sound field. Each voice has its own bus with a left/right panner and a
## filter, worked out from where the sound is compared with where you are facing.
##  - left/right: true stereo placement
##  - behind you: duller and slightly quieter
##  - distance: quieter and softer, and loud far-off sounds arrive late
##  - moving birds: slight Doppler shift

const VOICES := 30
const SOUND_SPEED := 343.0

class Voice:
	var player: AudioStreamPlayer
	var pan: AudioEffectPanner
	var lpf: AudioEffectLowPassFilter
	var pos := Vector3.ZERO
	var vel := Vector3.ZERO
	var ref := 8.0          # distance at which it plays at its own volume
	var gain := 0.0
	var pitch := 1.0
	var delay := -1.0
	var owned := false      # a loop belonging to a bird, dog and so on
	var flat := false       # not placed in the world (menus, your own gun)
	var flat_pan := 0.0
	var started := 0

var listener := Vector3.ZERO
var yaw := 0.0
var voices: Array[Voice] = []
var bank := {}
var _amb: Array[AudioStreamPlayer] = []
var _amb_now: Array = []
var _clicks: Array[AudioStreamPlayer] = []
var _click_pan: AudioEffectPanner
var _counter := 0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	AudioServer.add_bus()
	AudioServer.set_bus_name(1, "World")
	AudioServer.add_bus()
	AudioServer.set_bus_name(2, "Ambience")
	var lim := AudioEffectHardLimiter.new()
	lim.ceiling_db = -0.5
	AudioServer.add_bus_effect(0, lim)
	for i in VOICES:
		var b := AudioServer.bus_count
		AudioServer.add_bus()
		AudioServer.set_bus_name(b, "V%d" % i)
		AudioServer.set_bus_send(b, "World")
		var v := Voice.new()
		v.lpf = AudioEffectLowPassFilter.new()
		v.lpf.resonance = 0.5
		v.pan = AudioEffectPanner.new()
		AudioServer.add_bus_effect(b, v.lpf)
		AudioServer.add_bus_effect(b, v.pan)
		v.player = AudioStreamPlayer.new()
		v.player.bus = "V%d" % i
		add_child(v.player)
		voices.append(v)
	for i in 4:
		var p := AudioStreamPlayer.new()
		p.bus = "Ambience"
		add_child(p)
		_amb.append(p)
	# The aim clicks have a channel to themselves, so a big flock can never crowd them out.
	var cb := AudioServer.bus_count
	AudioServer.add_bus()
	AudioServer.set_bus_name(cb, "Clicks")
	_click_pan = AudioEffectPanner.new()
	AudioServer.add_bus_effect(cb, _click_pan)
	for i in 3:
		var p := AudioStreamPlayer.new()
		p.bus = "Clicks"
		add_child(p)
		_clicks.append(p)
	_load_bank()
	apply_volumes()

## Files are named kind_1.ogg, kind_2.ogg... and grouped by kind.
func _load_bank() -> void:
	for f in ResourceLoader.list_directory("res://audio"):
		if not f.ends_with(".ogg"):
			continue
		var kind := f.get_basename()
		var cut := kind.rfind("_")
		if cut > 0 and kind.substr(cut + 1).is_valid_int():
			kind = kind.substr(0, cut)
		if not bank.has(kind):
			bank[kind] = []
		bank[kind].append(load("res://audio/" + f))

func apply_volumes() -> void:
	AudioServer.set_bus_volume_db(1, linear_to_db(Config.effects / 10.0))
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Clicks"), (Config.click_volume - 5) * 3.0)
	AudioServer.set_bus_mute(2, Config.ambience == 0)
	AudioServer.set_bus_volume_db(2, linear_to_db(maxf(Config.ambience, 0.1) / 10.0))

func _pick(kind: String) -> AudioStream:
	if not bank.has(kind):
		push_warning("missing sound: " + kind)
		return null
	return bank[kind].pick_random()

func _free_voice() -> Voice:
	var oldest: Voice = null
	for v in voices:
		if v.owned:
			continue
		if not v.player.playing and v.delay < 0.0:
			return v
		if oldest == null or v.started < oldest.started:
			oldest = v
	if oldest:
		oldest.player.stop()
		oldest.delay = -1.0
	return oldest

func _begin(kind: String, loop: bool) -> Voice:
	var s := _pick(kind)
	if s == null:
		return null
	var v := _free_voice()
	if v == null:
		return null
	if s is AudioStreamOggVorbis and s.loop != loop:
		s = s.duplicate()
		s.loop = loop
	v.player.stream = s
	v.owned = loop
	v.flat = false
	v.vel = Vector3.ZERO
	v.delay = -1.0
	_counter += 1
	v.started = _counter
	return v

## One sound at a place in the world.
func at(kind: String, pos: Vector3, gain := 0.0, ref := 8.0, pitch := 1.0, late := false) -> Voice:
	var v := _begin(kind, false)
	if v == null:
		return null
	v.pos = pos
	v.gain = gain
	v.ref = ref
	v.pitch = pitch
	_place(v)
	if late:
		v.delay = pos.distance_to(listener) / SOUND_SPEED
	else:
		v.player.play()
	return v

## A continuing sound. Keep the voice, move it with .pos and .vel, then release it.
func loop_at(kind: String, pos: Vector3, gain := 0.0, ref := 8.0, pitch := 1.0) -> Voice:
	var v := _begin(kind, true)
	if v == null:
		return null
	v.pos = pos
	v.gain = gain
	v.ref = ref
	v.pitch = pitch
	_place(v)
	v.player.play(randf() * v.player.stream.get_length() * 0.8)
	return v

func release(v: Voice) -> void:
	if v == null:
		return
	v.player.stop()
	v.owned = false

## A sound at the player: menus, gun handling. pan is -1 left to 1 right.
func flat(kind: String, gain := 0.0, pan := 0.0, pitch := 1.0) -> Voice:
	var v := _begin(kind, false)
	if v == null:
		return null
	v.flat = true
	v.flat_pan = pan
	v.gain = gain
	v.pitch = pitch
	_place(v)
	v.player.play()
	return v

## An aim click, on its own channel with its own volume.
func click(kind: String, gain := 0.0, pan := 0.0, pitch := 1.0) -> void:
	_counter += 1
	var p := _clicks[_counter % _clicks.size()]
	p.stream = _pick(kind)
	p.volume_db = gain
	p.pitch_scale = pitch
	_click_pan.pan = clampf(pan, -1.0, 1.0)
	p.play()

## The background of a place, up to two recordings at once. It fades from one place to the next.
func ambience(kinds: Array, seconds := 3.0) -> void:
	if kinds == _amb_now:
		return
	_amb_now = kinds.duplicate()
	for p in _amb:
		if p.playing and not p.has_meta("leaving"):
			p.set_meta("leaving", true)
			var out := create_tween()
			out.tween_property(p, "volume_db", -50.0, seconds)
			out.tween_callback(func():
				p.stop()
				p.remove_meta("leaving"))
	for kind in kinds:
		var free: AudioStreamPlayer = null
		for p in _amb:
			if not p.playing:
				free = p
				break
		if free == null or not bank.has(kind):
			continue
		var s: AudioStream = bank[kind][0].duplicate()
		s.loop = true
		free.stream = s
		free.volume_db = -30.0
		free.play(randf() * s.get_length() * 0.5)
		create_tween().tween_property(free, "volume_db", 0.0, seconds * 0.6)

func stop_world() -> void:
	for v in voices:
		v.player.stop()
		v.owned = false
		v.delay = -1.0

## Bearing of a point compared with where you face: 0 ahead, positive right.
func bearing(pos: Vector3) -> float:
	var d := pos - listener
	return wrapf(atan2(d.x, -d.z) - yaw, -PI, PI)

func _place(v: Voice) -> void:
	if v.flat:
		v.pan.pan = clampf(v.flat_pan, -1.0, 1.0)
		v.lpf.cutoff_hz = 20000.0
		v.player.volume_db = v.gain
		v.player.pitch_scale = v.pitch
		return
	var d := v.pos - listener
	var dist := maxf(d.length(), 0.5)
	var flat_dist := Vector2(d.x, d.z).length()
	var b := bearing(v.pos)
	# Something right at your feet has no side to it.
	var side := sin(b) * clampf(flat_dist / 1.5, 0.0, 1.0)
	# Widened near the middle so small aiming errors can be heard.
	v.pan.pan = clampf(signf(side) * pow(absf(side), 0.7), -0.96, 0.96)
	var rear := clampf(-cos(b), 0.0, 1.0) * clampf(flat_dist / 3.0, 0.0, 1.0)
	var cut := 20000.0 / (1.0 + dist / 60.0)
	v.lpf.cutoff_hz = lerpf(cut, minf(cut, 2600.0), rear)
	v.player.volume_db = v.gain - 20.0 * log(maxf(dist / v.ref, 0.7)) / log(10.0) - 3.0 * rear
	var closing := -v.vel.dot(d / dist)
	v.player.pitch_scale = maxf(0.2, v.pitch * SOUND_SPEED / (SOUND_SPEED - clampf(closing, -60.0, 60.0)))

func _process(delta: float) -> void:
	for v in voices:
		if v.delay >= 0.0:
			v.delay -= delta
			if v.delay < 0.0:
				_place(v)
				v.player.play()
		elif v.player.playing:
			_place(v)
