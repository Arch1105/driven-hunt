extends Node
## Where bullets go: many shots at animals standing each way, aimed at different parts. Then what they score.
class G extends Safari:
	var got := {}
	func _resolve(_id: int, what: String, run: float, _who: int, place_ := "") -> void:
		var k := place_ + (" wounded" if what != "kill" else (" ran" if run > 0.0 else " dropped")); got[k] = got.get(k, 0) + 1
func _ready() -> void:
	seed(3); Config.difficulty = 1; Config.deer_rifle = 12; Config.deer_load = "375-300"
	var bad := 0
	var g := G.new(); g.set_up(0, 0); add_child(g); g.set_process(false); g.begin(); g.birds.clear(); g.herds.clear()
	g._new_herd("kudu", g.pos + Vector3(0, 0, -100), false); var b: Deer.Beast = g.birds[0]; b.ground = g.pos + Vector3(0, 0, -100)
	print("rifle ", g.gun["name"], " ", g.shell)
	for way in [["side on right", PI / 2], ["side on left", -PI / 2], ["facing you", PI], ["facing away", 0.0], ["quartering", PI * 0.75]]:
		b.face = way[1]; print(way[0], ":", g._stands(b))
		for aim in [["middle", Vector2.ZERO], ["low forward", Vector2(0.18, -0.35)], ["head", Vector2(0.72, 0.5)], ["behind", Vector2(-0.6, 0.0)], ["low", Vector2(0, -0.9)]]:
			g.got = {}; var v := g._view(b); g._off_mark = Vector2(aim[1].x * v.x, aim[1].y)
			for i in 1000: g._connect(b, 0.5, g._off_mark.length(), false)
			var keys: Array = g.got.keys(); keys.sort_custom(func(x, y): return g.got[x] > g.got[y])
			print("   aimed %s: %s" % [aim[0], ", ".join(keys.map(func(k): return "%s %d%%" % [k, g.got[k] / 10.0]))])
			if aim[0] == "head" and absf(v.x) > 0.8 and g.got.get("head dropped", 0) < 400: bad += 1; print("BAD head")
	# The whole way through the barrel, at a kudu standing side on.
	for aim in [["middle", Vector2.ZERO], ["heart", Vector2(0.16, -0.27)], ["head", Vector2(0.72, 0.5)]]:
		g.got = {}; b.face = PI / 2
		for i in 400:
			var tol: float = g._tol(b); var to: Vector3 = b.pos - g.muzzle()
			var yaw_: float = atan2(to.x, -to.z) + deg_to_rad(aim[1].x * tol); var up: float = asin(to.normalized().y) + deg_to_rad(aim[1].y * tol)
			g._strike({"b": b, "from": g.muzzle(), "dir": Vector3(sin(yaw_) * cos(up), sin(up), -cos(yaw_) * cos(up)), "far": to.length(), "flying": false})
		var n := 0; for k in g.got: n += g.got[k]
		print("shot at the %s: hit %d of 400, %s" % [aim[0], n, g.got])
		if n < 330 or (aim[0] == "head" and g.got.get("head dropped", 0) < 200): bad += 1; print("BAD aim")
	print("POINTS")
	for k in Safari.GAME:
		if not Safari.WORTH.has(k): bad += 1; print("BAD no value for ", k)
		var gk: Dictionary = Safari.GAME[k]; var p: Array = gk["points"]
		var lo := Safari._worth(k, gk["her_kg"][0], gk.get("her_points", [0, 0])[0], [[1, "stomach"], [1, "back leg"]])
		var mid := Safari._worth(k, roundi(lerpf(gk["kg"][0], gk["kg"][1], 0.33)), roundi(lerpf(p[0], p[1], 0.33)), [[1, "lungs"]])
		var hi := Safari._worth(k, gk["kg"][1], maxi(p[1], gk.get("her_points", [0, 0])[1]), [[1, "head"]])
		print("  %s: least %d, usual male %d, most %d" % [k, lo["all"], mid["all"], hi["all"]])
		for w in [lo, mid, hi]: if w["all"] != w["base"] + w["weight"] + w["rack"] + w["shot"] or w["all"] % 5 != 0: bad += 1; print("BAD sum ", w)
	g.was_online = true; Net.friend = "Gina"
	print(g._tag_text({"kind": "leopard", "kg": 78, "points": 0, "marks": [[2, "stomach"], [1, "heart"]], "id": 1}))
	print(g._tag_text({"kind": "crocodile", "kg": 700, "points": 500, "marks": [[1, "lung"]], "id": 1}), " | ", Safari.points_help())
	var f := Safari.new(); f.set_up(0, 0); add_child(f); f.set_process(false); f.begin(); f.was_online = true
	f._new_herd("zebra", f.pos + Vector3(0, 0, -60), false); var z: Deer.Beast = f.birds[-1]; var due: int = Safari._worth("zebra", z.kg, z.points, [[1, "heart"]])["all"]
	f._resolve(z.id, "kill", 0.0, 1, "heart")
	if f.points != 0: bad += 1; print("BAD points before tagging")
	f._fall(0.1); f.pos = f.downs[0]["pos"]; f.pick_up(); f.status(); print("after the friend left: ", f.points, " of ", due, " ", Speech.last, f.top)
	if f.points != due or f.top[0] != due: bad += 1; print("BAD score alone")
	# What your friend shoots only counts when they say they have tagged it, once, and not what they leave lying.
	for i in 2: f._new_herd("topi", f.pos + Vector3(0, 0, -60), false)
	var one: Deer.Beast = f.birds[-1]; var two: Deer.Beast = f.birds[-2]; var worth: int = Safari._worth("topi", one.kg, one.points, [[2, "heart"]])["all"]
	for q in [one, two]: q.marks = [[2, "heart"]]; Net.host = true; f._award(q, 2)
	if f.friend_points != 0 or f._friend_waiting.size() != 2: bad += 1; print("BAD friend scored before tagging")
	f._on_told("tagged", [one.id]); f._on_told("tagged", [one.id]); f._on_told("tagged", [99999])
	if f.friend_points != worth or f._friend_waiting.size() != 1: bad += 1; print("BAD friend score ", f.friend_points, " ", worth)
	print(Speech.last, " | ", f.kill_log.slice(-2))
	f._new_herd("okapi", f.pos + Vector3(0, 0, -60), false); f._resolve(f.birds[-1].id, "kill", 0.0, 1, "heart"); var had: int = f.points
	f._end_drive(); print(Speech.last)
	if f.points != had or f.untagged != 1 or f.friend_untagged != 1 or not "no points" in Speech.last or not "Not tagged" in f.kill_log[-1][1]: bad += 1; print("BAD left lying ", f.untagged, f.friend_untagged, f.kill_log[-1])
	# Packing up while the other still has animals to tag.
	for way in [[1, true], [2, false], [1, false]]:
		var p := Deer.new(); p.set_up(1, 10); add_child(p); p.set_process(false); p.begin(); p.online = true; p.was_online = true; Net.host = true; p.birds.clear(); p.herds.clear()
		for i in 2: p._new_herd("red", p.pos + Vector3(0, 0, -60), false)
		var q: Deer.Beast = p.birds[-1]; q.marks = [[2, "heart"]]
		if way[0] == 1: p._award(q, 2); p.pack_up_both()
		else: p._resolve(q.id, "kill", 0.0, 1, "heart"); p._on_asked("pack_up", [])
		print("   ", Speech.last)
		if p.closing != way[0] or p.phase != "drive" or p.time_left > 120.0: bad += 1; print("BAD closing ", p.closing, " ", p.phase, " ", p.time_left)
		var fired: int = p.shots; p.fire(0); if p.shots != fired: bad += 1; print("BAD shot while closing")
		p._run_drive(1.0); if p.phase != "drive": bad += 1; print("BAD ended before tagging")
		if way[1]: p._on_asked("tagged", [q.id])
		elif way[0] == 2: for i in 600: p._fall(0.05)
		if way[0] == 2: p.pos = p.downs[0]["pos"]; p.pick_up()
		if way[0] == 1 and not way[1]:
			for i in 125: p._run_drive(1.0)
			if p.friend_untagged != 1 or p.friend_points != 0: bad += 1; print("BAD after two minutes")
		else: p._run_drive(0.1)
		if p.phase != "final": bad += 1; print("BAD still going")
		print("   ", Speech.last.left(200)); p.online = false; p.free()
	print("MARKS bad=", bad); get_tree().quit(bad)
