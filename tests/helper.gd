extends Node
## The NVDA helper: starts it, stops it from outside, and sees that the game brings it back. Says nothing aloud.
func _ready() -> void:
	var ok: bool = Speech._open()
	var first: int = Speech._pid
	Speech._look_in = 0.5
	for i in 5000: Speech._send("Zsilent")
	await get_tree().create_timer(1.0).timeout
	var steady: bool = Speech._pid == first and OS.is_process_running(first)
	OS.kill(first)
	await get_tree().create_timer(5.0).timeout
	Speech._send("P")
	var answer: String = Speech._pipe.get_line().strip_edges()
	print("HELPER opened %s, steady %s, restarted %s, answers %s" % [ok, steady, Speech._pid != first and OS.is_process_running(Speech._pid), answer])
	get_tree().quit()
