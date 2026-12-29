extends Node
## Many days of wind with no birds. How fast it changes, and how long gales last.
func _ready() -> void:
	seed(5); var bad := 0
	for which in [int(OS.get_cmdline_user_args()[0])]:
		var gales := []; var drop := 0.0; var rise := 0.0; var top := 0.0; var gale_days := 0; var said := 0; var sample := []; var valley := []; var other := []
		for day in 20:
			var g := Driven.new(); var o := range(6); o.shuffle(); g.set_up({"shoot": which, "order": o}); add_child(g); g.set_process(false); g.begin(5)
			var run := 0.0; var any := false; var names := []
			for d in 6:
				g._start_drive(); g._odd_at = []; var start := g._wind_want; var n := Speech.log_lines.size()
				names.append("%s %d" % [g._drive_at(d)["name"], roundi(start)])
				while g.phase == "drive":
					g._spawn = 99.0; var w := g._wind_want; g.step(1.0)
					if absf(g._wind_want - w) > 4.1: bad += 1; print("BAD jump ", w, " to ", g._wind_want)
					if g._wind_want >= Driven.GALE: run += 1.0; any = true
					elif run > 0.0: gales.append(run / 180.0); run = 0.0
					top = maxf(top, g._wind_want)
				said += Speech.log_lines.slice(n).filter(func(l): return l.begins_with("The wind is")).size()
				drop = maxf(drop, start - g._wind_want); rise = maxf(rise, g._wind_want - start)
				(valley if g._drive_at(d).get("gale", false) or "amb_valley" in g._drive_at(d)["sound"] else other).append(g._wind_want)
			gale_days += int(any)
			if day == 0: sample = names
			g.free()
		gales.sort()
		if not gales.is_empty() and gales[0] < 1.9: bad += 1; print("BAD short gale ", gales[0])
		if drop > 5.6: bad += 1; print("BAD drops too fast ", drop)
		var mean := func(l: Array) -> float: return l.reduce(func(a, b): return a + b, 0.0) / maxi(1, l.size())
		print("WIND %s: gale on %d of 20 days, lasting %s drives | most it dropped in a drive %.1f, rose %.1f, top %.0f | valleys and hills %.0f, elsewhere %.0f | told %.1f times a drive | %s" % [Driven.SHOOTS[which]["name"], gale_days, "%.1f to %.1f" % [gales[0], gales[-1]] if not gales.is_empty() else "no", drop, rise, top, mean.call(valley), mean.call(other), said / 120.0, sample])
	for l in Speech.log_lines.filter(func(l): return l.begins_with("The wind is")).slice(-4): print("  SAY ", l)
	print("WIND bad=", bad); get_tree().quit(bad)
