extends Node
## Measures the real mixed output: a bird left, ahead, right, behind, far.
func _ready() -> void:
	Sfx.ambience([])
	var cap := AudioEffectCapture.new()
	cap.buffer_length = 3.0
	AudioServer.add_bus_effect(0, cap)
	Sfx.listener = Vector3.ZERO
	print("mix rate ", AudioServer.get_mix_rate(), " kinds ", Sfx.bank.size())
	for k in ["wings_pheasant", "call_woodcock"]:
		for t in [["left", Vector3(-20, 10, 0)], ["5deg left", Vector3(-1.74, 10, -20)], ["ahead", Vector3(0, 10, -20)], ["5deg right", Vector3(1.74, 10, -20)], ["right", Vector3(20, 10, 0)], ["behind", Vector3(0, 10, 20)], ["far ahead", Vector3(0, 20, -80)]]:
			var v = Sfx.loop_at(k, t[1], 6.0, 11.0)
			await get_tree().create_timer(0.25).timeout
			cap.clear_buffer()
			await get_tree().create_timer(1.6).timeout
			var f := cap.get_buffer(cap.get_frames_available())
			Sfx.release(v)
			var l := 0.0; var r := 0.0; var hf := 0.0; var last := 0.0
			for x in f:
				l += x.x * x.x; r += x.y * x.y
				hf += pow(x.x + x.y - last, 2); last = x.x + x.y
			var n := maxf(f.size(), 1)
			print("%-15s %-11s L %6.1f dB  R %6.1f dB  brightness %.3f" % [k, t[0], 10 * log(l / n + 1e-10) / log(10), 10 * log(r / n + 1e-10) / log(10), sqrt(hf / (l + r + 1e-9))])
			await get_tree().create_timer(0.15).timeout
	get_tree().quit()
