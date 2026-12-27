extends Node
## How do birds come out? Nobody shoots; every break from cover over many drives is timed.
func _ready() -> void:
	seed(7)
	var gaps := []; var sizes := {}; var per := []; var air := 0.0; var ticks := 0; var most := 0; var busy := 0
	for d in 60:
		var g := Match.new(); add_child(g); g.set_process(false)
		g.drive = d % 6; g._start_drive()
		var seen := {}; var last := 0.0; var t := 0.0; var run := 0; var total := 0
		while g.phase == "drive":
			g._fly(0.1); g._run_drive(0.1); t += 0.1; ticks += 1
			var up := 0
			for b in g.birds:
				if b.mine: up += 1
				if b.mine and not seen.has(b.id):
					seen[b.id] = true; total += 1
					if t - last > 2.5 or run == 0:
						if run > 0: sizes[run] = sizes.get(run, 0) + 1
						gaps.append(t - last); run = 0
					run += 1; last = t
			air += up; most = maxi(most, up); busy += int(up == 0)
		per.append(total); g.free()
	gaps.sort(); per.sort()
	var keys := sizes.keys(); keys.sort()
	var txt := ""
	for k in keys: txt += "%d birds x%d, " % [k, sizes[k]]
	print("FLUSH gaps: 10%% %.0fs  middle %.0fs  90%% %.0fs  longest %.0fs | share over 30s: %.0f%%" % [gaps[gaps.size() / 10], gaps[gaps.size() / 2], gaps[gaps.size() * 9 / 10], gaps[-1], 100.0 * gaps.filter(func(x): return x > 30).size() / gaps.size()])
	print("FLUSH group sizes: ", txt)
	print("FLUSH birds per drive: least %d middle %d most %d | sky empty %.0f%% of the time, most at once %d" % [per[0], per[30], per[-1], 100.0 * busy / ticks, most])
	get_tree().quit()
