extends Node
## Args: difficulty rifle load. Charges one of each dangerous animal many times, with a player who shoots back, one who
## does nothing, and one up in a lookout. Then checks petrol, camps, and animals going to sleep and waking.
var said := []
func new_game() -> Safari:
	var g := Safari.new(); g.set_up(0, 0); add_child(g); g.set_process(false); g.begin()
	g.herds.clear(); g.birds.clear(); g.asleep.clear(); g._newcomers.clear()
	return g
func _ready() -> void:
	var a := OS.get_cmdline_user_args()
	Config.difficulty = int(a[0]); Config.deer_rifle = int(a[1]); Config.deer_load = a[2]; seed(5)
	Speech.spoken.connect(func(s): said.append(s))
	var dt := 1.0 / 30
	for kind in ["lion", "leopard", "buffalo", "elephant", "rhino", "hippo", "crocodile"]:
		for how in ["shoot", "wait", "seat"]:
			var knocked := 0; var killed := 0; var charged := 0; var times := []; var shots := 0
			for i in (14 if how == "shoot" else 4):
				var g := new_game(); g._land = 0
				var far: float = g.GAME[kind]["near"] * 0.85
				g._new_herd(kind, g.pos + Vector3(0, 0, -far), false)
				if how == "seat": g.stance = Rabbits.SIT
				var h: Dictionary = g.herds.values()[0]; g.yaw = 90.0
				var tried := 0
				while h["plan"] != "charge" and tried < 60: tried += 1; g._mercy = {1: -99.0, 2: -99.0}; h["plan"] = "browse"; h["at"] = g.pos + Vector3(0, 0, -far); g._flee(h, g.pos)
				if h["plan"] != "charge":
					g.free(); continue
				charged += 1
				var t := 0.0; var react := 0.8
				while t < 20.0 and g.knocks == 0 and h["plan"] == "charge" and g.birds.any(func(b): return b.state == "charge" or t < 0.5):
					t += dt; react -= dt; g.aim_in = Vector2.ZERO
					var lead = null
					for b in g.birds: if b.state == "charge": lead = b
					if how == "shoot" and lead and react <= 0.0:
						if absf(g._angle_to(lead.pos)) > 25.0: g.call_bird(); react = 0.4
						else:
							var d = g.lead_point(lead) - g.muzzle()
							g.aim_in = Vector2(clampf(wrapf(rad_to_deg(atan2(d.x, -d.z)) - g.yaw, -180, 180) / 6.0, -1, 1), clampf((rad_to_deg(atan2(d.y, Vector2(d.x, d.z).length())) - g.pitch) / 4.0, -1, 1))
							if g.error_to(lead) < g._tol(lead) * 0.75: g.fire()
							if g.loaded() == 0: g.start_reload()
					g.step(dt)
				times.append(snappedf(t, 0.1)); knocked += g.knocks; shots += g.shots
				killed += int(g.hits > 0)
				if g.knocks > 0:
					for k in 240: g.step(dt)
					if g.stance != Rabbits.STAND or g._down_for > 0.0: print("BAD did not get up")
				g.free()
			print("%s %s: charged %d knocked %d killed %d shots %d, seconds %s" % [kind, how, charged, knocked, killed, shots, times.slice(0, 5)])
	print(said.filter(func(s): return s.contains("harge") or s.contains("knock") or s.contains("turned")).slice(0, 5))
	said.clear()
	# Petrol: drive until it is empty, pour a can, drive to a camp, fill up.
	Config.atv = true; Config.petrol = 1.0; Config.cans = 1
	var g := new_game(); g.atv()
	if g.stance != Rabbits.RIDE:
		g._ask("ATV", g.atv_pos); g.go_to_peg()
		for i in 200: g.step(dt)
		g.atv()
	g.move_in = Vector2(0, 1)
	for i in 1800: g.step(dt); g.move_in = Vector2(0, 1); g.aim_in = Vector2.ZERO
	print("dry: petrol %.2f speed %.2f driven %d stance %d engine %d" % [Config.petrol, g._speed, g.driven, g.stance, g._engine.size()])
	g.move_in = Vector2.ZERO; g.fire(); g.refuel()
	for i in 240: g.step(dt)
	print("after can: %.1f cans %d engine %d" % [Config.petrol, Config.cans, g._engine.size()])
	g.refuel(); g.find_camp(); g.go_to_peg()
	var t := 0.0
	while g._walk_to != null and t < 400.0: t += dt; g.step(dt)
	print("camp after %.0f s, %d metres off, petrol %.1f" % [t, g._flat(g._nearest_to(g._map_camps, g.pos), g.pos), Config.petrol]); g.refuel()
	for i in 240: g.step(dt)
	print("filled %.1f, noise %.1f" % [Config.petrol, g._noise]); g.atv(); g.refuel(); g.pos += Vector3(0, 0, 0)
	g.atv_pos += Vector3(100, 0, 0); g.refuel(); g.atv(); g.status(); g.where_am_i()
	for i in 10: g.find_camp()
	# Sleep and wake keeps the same animals.
	g._new_herd("elephant", g.pos + Vector3(300, 0, 0), true)
	var ids = g.birds.map(func(b): return [b.id, b.kg, b.points]); var home := g.pos
	g.pos = g._map_camps[1]; g._send_far_to_sleep(); print("asleep: birds %d resting %d" % [g.birds.size(), g.asleep.size()])
	g.pos = home; g._wake_near(9); print("woken the same: ", ids == g.birds.map(func(b): return [b.id, b.kg, b.points]))
	for h in g.herds.values(): h["at"] = g.pos
	var seen := {}
	for i in 60: g._walk_in()
	for s in g.asleep: seen[s["kind"]] = true
	print("newcomers %d kinds %d nearest %d" % [g.asleep.size(), seen.size(), g.asleep.map(func(s): return g._flat(s["at"], g.pos)).min()])
	g._end_drive(); g.free()
	for s in said: print("  ", s)
	# The map
	var count := {}
	for c in Safari._where: count[Safari.LANDS[c]["name"]] = count.get(Safari.LANDS[c]["name"], 0) + 1
	for k in count: count[k] = "%.1f%%" % (100.0 * count[k] / Safari._where.size())
	print(count, " waters in ", Safari._map_waters.map(func(w): return Safari._land_at(w)), " camps in ", Safari._map_camps.map(func(w): return Safari._land_at(w)), " sum %.3f" % Safari._map_covers.reduce(func(s, p): return s + p.x * 0.37 + p.z, 0.0))
	get_tree().quit()
