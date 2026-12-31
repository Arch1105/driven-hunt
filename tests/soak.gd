extends "res://tests/duo.gd"
## A long online session at high speed (same args as duo.gd), watching for anything that builds up:
## speech, memory, objects, and how long the computer needs for each minute of play.
var said := 0
var kinds := {}
var _next := 0.0
var _busy := 0
var _frames := 0
var _worst := 0
var _last_us := 0
func _ready() -> void:
	Speech.spoken.connect(func(t: String):
		said += 1
		var k := t.left(18); kinds[k] = kinds.get(k, 0) + 1)
	super()
func _process(d: float) -> void:
	var now := Time.get_ticks_usec()
	super(d)
	if m == null or m.game == null or not m.game is Deer or m.game.phase != "drive": return
	var g: Deer = m.game
	var us := int(Performance.get_monitor(Performance.TIME_PROCESS) * 1000000.0)
	_busy += us; _frames += 1; _worst = maxi(_worst, us)
	if g.run_time >= _next:
		_next = g.run_time + 180.0
		print("SOAK %s min %4.1f said %d | mem %.1f MB objects %d nodes %d orphans %d | %.1f ms a frame, worst %.0f | birds %d herds %d tracks %d blood %d downs %d noticed %d log %d" % [who, g.run_time / 60.0, said, Performance.get_monitor(Performance.MEMORY_STATIC) / 1048576.0, Performance.get_monitor(Performance.OBJECT_COUNT), Performance.get_monitor(Performance.OBJECT_NODE_COUNT), Performance.get_monitor(Performance.OBJECT_ORPHAN_NODE_COUNT), _busy / 1000.0 / maxi(_frames, 1), _worst / 1000.0, g.birds.size(), g.herds.size(), g.tracks.size(), g.blood.size(), g.downs.size(), g._noticed.size(), g.kill_log.size()])
		_busy = 0; _frames = 0; _worst = 0
func finish() -> void:
	var list := kinds.keys(); list.sort_custom(func(a, b): return kinds[a] > kinds[b])
	print("SOAK %s top speech: %s" % [who, list.slice(0, 14).map(func(k): return "%s=%d" % [k, kinds[k]])])
	super()
