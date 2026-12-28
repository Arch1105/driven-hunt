extends Node
## Follows many wounded and dying deer by the scanner alone, on every ground. Args: seed
func _ready() -> void:
	seed(int(OS.get_cmdline_user_args()[0])); Config.difficulty = 1; Config.deer_rifle = 0; Config.deer_load = "308-150"
	var dt := 1.0 / 30; var sums := {}; var bad := 0; var shown := 0
	for round in 24:
		Config.deer_records = {}
		var g := Deer.new(); g.set_up(round % 8, 0); add_child(g); g.set_process(false); g.begin()
		var what: String = ["leg", "gut", "lung"][round % 3]
		var b = g.birds.pick_random()
		g.pos = g._down(g._inside(b.ground + Vector3(60, 0, 40))); var id: int = b.id; var first: Vector3 = b.ground
		if what == "lung": g._resolve(id, "kill", 90.0, 1)
		else: g._resolve(id, what, 0.0, 1)
		var from: int = Speech.log_lines.size(); var t := 0.0; var state := "lost"; var goes := 0; var n := 0
		if what == "gut" and round % 2 == 0:       # leave it alone for a while, as the help says
			while t < 215.0: g.step(dt); t += dt
		while t < 700.0:
			g.step(dt); t += dt; n += 1
			var alive = g._bird(id)
			if alive and alive.wound == "": state = "healed"
			if alive == null and g.downs.any(func(d): return d["id"] == id and d["known"]): state = "found"; break
			if alive and alive.seen and alive.pos.distance_to(g.muzzle()) < 60.0: g._resolve(id, "kill", 0.0, 1); state = "finished"; g._walk_to = null; continue
			if state == "healed" and not g._asked.has("blood"): break
			if n % 30 == 0 and g._walk_to == null:
				goes += 1
				if g.stance != Rabbits.STAND: g.set_stance(Rabbits.STAND)
				if g._asked.has("blood"): g._scan_wait = 0.0; g.scan()
				g.go_to_peg()
			if n % 6000 == 0: await get_tree().process_frame
		var line := "%s %s: %s after %ds, %d scans, %dm from where it was hit" % [g._place()["name"], what, state, roundi(t), goes, roundi(g._flat(g.pos, first))]
		print("BLOOD ", line); sums[what + " " + state] = sums.get(what + " " + state, 0) + 1
		if state == "lost": bad += 1
		if shown < 4 and round in [0, 1, 2, 4]:
			shown += 1
			for l in Speech.log_lines.slice(maxi(0, Speech.log_lines.size() - 16)): print("    SAY ", l)
		g.free()
		for v in Sfx.voices: bad += int(v.owned)
	print("BLOOD total ", sums, " bad=", bad); get_tree().quit(bad)
