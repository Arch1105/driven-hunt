extends Node
## Times real update checks against GitHub.
func _ready() -> void:
	Updater.version = "1.0.0"
	Updater._check.request_completed.connect(func(r, c, _h, b): print("CHECK raw result=%d code=%d bytes=%d" % [r, c, b.size()]))
	for i in 3:
		var t := Time.get_ticks_msec()
		var got := []
		var f := func(a, v): got.append([a, v])
		var g := func(): got.append("failed")
		Updater.checked.connect(f, CONNECT_ONE_SHOT); Updater.check_failed.connect(g, CONNECT_ONE_SHOT)
		Updater.check()
		while got.is_empty() and Time.get_ticks_msec() - t < 16000: await get_tree().process_frame
		print("CHECK %d took %d ms: %s" % [i, Time.get_ticks_msec() - t, got])
		for c in [[Updater.checked, f], [Updater.check_failed, g]]:
			if c[0].is_connected(c[1]): c[0].disconnect(c[1])
	get_tree().quit()
