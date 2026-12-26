extends Node
## One half of a real two-player game: run twice, "host" and "join". Uses the real menus' network code.
var g: Match
var who := ""
var secs := 100.0
var quit_at := -1
var done := {}
var seen := []
var all_ids := {}
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	who = a[0]; quit_at = int(a[1]) if a.size() > 1 else -1
	Net.port = int(a[2]) if a.size() > 2 else 58280
	if a.size() > 3: secs = float(a[3])
	seed(3 if who == "host" else 99)
	Config.player_name = "Harry" if who == "host" else "Gina"
	Config.gun = 0 if who == "host" else 1
	Config.difficulty = 1 if who == "host" else 2
	Net.day_started.connect(func(p, d): go(p, d))
	Net.joined.connect(func(f):
		print(who, " connected to ", f)
		if Net.host:
			Net.send("day", [8, 1]); go(8, 1))
	if who == "host": print("host code ", Net.my_code(), " ok=", Net.create())
	else:
		print("join resolves ", Net.join(Net.my_code()))
	Net.bird_flushed.connect(func(d): all_ids[d["id"]] = true)
	get_tree().create_timer(80.0, true, false, true).timeout.connect(func(): print(who, " TIMEOUT phase=", g.phase if g else "none"); get_tree().quit(1))
func go(p: int, d: int) -> void:
	g = Match.new(); g.online = true; g.level = Match.LEVELS[d]; g.drive_seconds = secs
	add_child(g)
	g.day_over.connect(func(s): done = s)
	g.begin(p)
	Engine.time_scale = 10.0; Engine.max_fps = 120
func _process(_d: float) -> void:
	if g == null: return
	if not done.is_empty():
		var ids := g.killed_log
		var mine := 0; var theirs := 0
		for i in ids:
			if ids[i] == (1 if who == "host" else 2): mine += 1
			elif ids[i] != 0: theirs += 1
		print("PAIR %s hits=%d shots=%d friend=%d/%d log=%d,%d killed=%d hash=%d hist=%s" % [who, done["hits"], done["shots"], done["friend_hits"], done["friend_shots"], mine, theirs, ids.size(), hash(str(sorted(ids))), done["history"]])
		for l in Speech.log_lines.filter(func(x): return "End of drive 1" in x or "got it first" in x or " got a " in x or "left the game" in x).slice(-4): print("  SAY ", l)
		get_tree().create_timer(1.0).timeout.connect(func(): get_tree().quit())
		g = null
		return
	if quit_at == g.drive and g.phase == "drive" and g.time_left < 50:
		print(who, " leaves on purpose"); Net.close(); get_tree().quit(); return
	g.aim_in = Vector2.ZERO
	if g.phase == "walk":
		if not g._at_peg: g.go_to_peg()
		elif not g._me_ready: g.start_or_continue()
	elif g.phase == "final": g.start_or_continue()
	elif g.phase == "drive":
		var b = g.best_target()
		if b:
			# Test only: point straight at the bird so both players race for the same ones.
			var d2 = g.lead_point(b) - g.muzzle()
			g.yaw = rad_to_deg(atan2(d2.x, -d2.z)); g.pitch = rad_to_deg(atan2(d2.y, Vector2(d2.x, d2.z).length()))
			if g.elevation(b) > 25 and randf() < 0.3: g.fire(0 if g.chamber[0] or Config.gun == 0 else 1)
		if not g.chamber[0] and not g.chamber[1]: g.start_reload()
func sorted(d: Dictionary) -> Array:
	var k := d.keys(); k.sort()
	return k.map(func(x): return [x, d[x]])
