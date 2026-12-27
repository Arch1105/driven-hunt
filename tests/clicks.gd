extends Node
## Are the aim clicks heard over a big skein of geese? Measures the clicks and everything else separately,
## and checks that the distance setting brings in birds that are still too far to shoot.
func loud(cap: AudioEffectCapture) -> Array:
	var f := cap.get_buffer(cap.get_frames_available())
	var peak := 0.0; var hi := 0.0; var last := 0.0; var sum := 0.0
	for x in f:
		var m := (x.x + x.y) * 0.5
		peak = maxf(peak, maxf(absf(x.x), absf(x.y))); hi = maxf(hi, absf(m - last)); last = m; sum += x.x * x.x + x.y * x.y
	return [snappedf(linear_to_db(peak + 1e-6), 0.1), snappedf(10.0 * log(sum / maxf(1, f.size() * 2) + 1e-9) / log(10), 0.1)]
func _ready() -> void:
	seed(5)
	var keep := [Config.click_volume, Config.click_range, Config.effects]
	Config.effects = 10; Config.click_range = 0
	var caps := []
	for b in ["World", "Clicks"]:
		var c := AudioEffectCapture.new(); c.buffer_length = 3.0
		AudioServer.add_bus_effect(AudioServer.get_bus_index(b), c); caps.append(c)
	Config.click_range = 10
	for vol in [5, 6, 10]:
		Config.click_volume = vol; Sfx.apply_volumes()
		for v in 1:
			var g := Flight.new(); g.set_up(2, 5); add_child(g); g.set_process(false); g.begin(); g._start_drive(); g._next_flock = 999.0
			g._send_flock("pinkfoot"); for b in g.birds: b.gone = 175.0; b.pos = g._path(b, 175.0)
			var t := 0.0
			for c in caps: c.clear_buffer()
			while t < 2.5:
				await get_tree().process_frame
				var dt := get_process_delta_time(); t += dt; g.step(minf(dt, 0.05))
			print("CLICKS volume %d: geese peak/average %s dB, clicks peak/average %s dB (on the clicks' own channel, before its volume)" % [vol, loud(caps[0]), loud(caps[1])], " channel volume ", AudioServer.get_bus_volume_db(AudioServer.get_bus_index("Clicks")))
			g.free()
	for r in [0, 4, 10]:
		Config.click_range = r
		var g := Flight.new(); g.set_up(2, 5); add_child(g); g.set_process(false); g.begin(); g._start_drive(); g._next_flock = 999.0
		g._send_flock("mallard"); var first := 0.0; var shootable := 0.0
		for i in 4000:
			g._fly(0.05)
			if g.birds.is_empty(): break
			var b = g.guide_target()
			if b and first == 0.0: first = b.pos.distance_to(g.muzzle())
			if g.best_target() and shootable == 0.0: shootable = g.best_target().pos.distance_to(g.muzzle())
		print("CLICKS distance setting %d: clicks start at %.0f metres, in range at %.0f" % [r, first, shootable]); g.free()
	Config.click_volume = keep[0]; Config.click_range = keep[1]; Config.effects = keep[2]
	get_tree().quit()
