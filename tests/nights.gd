extends Node
## How do evenings differ? Nobody shoots; the birds of many evenings are counted at each water.
func _ready() -> void:
	seed(int(OS.get_cmdline_user_args()[1]))
	var site := int(OS.get_cmdline_user_args()[0])
	var came := []; var mine := []; var gaps := []; var kinds := {}; var landed := 0; var over := 0
	for d in 8:
		var g := Flight.new(); g.set_up(site, 3 + d % 8); add_child(g); g.set_process(false)
		g.begin(); g._start_drive()
		var near := {}; var t := 0.0; var last := 0.0; var next := 0
		while g.phase == "drive":
			g._fly(0.1); g._run_drive(0.1); g._fall(0.1); t += 0.1
			if g._next_id != next:
				if next > 0: gaps.append(t - last)
				last = t; next = g._next_id
			for b in g.birds:
				if g.in_reach(b) and not near.has(b.id):
					near[b.id] = true; kinds[b.kind] = kinds.get(b.kind, 0) + 1
				if b.state == "water": landed += 1
		came.append(g.seen); mine.append(near.size()); g.free()
		await get_tree().process_frame
	gaps.sort(); came.sort(); mine.sort()
	print("NIGHTS %s | came %s | in reach %s | gap between flocks: middle %.0fs, 90%% %.0fs, longest %.0fs | on water %d | %s" % [Flight.SITES[site]["name"], came, mine, gaps[gaps.size() / 2], gaps[gaps.size() * 9 / 10], gaps[-1], landed, kinds])
	get_tree().quit()
