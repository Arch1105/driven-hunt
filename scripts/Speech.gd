extends Node
## Everything the game says goes to NVDA itself, through a small helper program
## (NvdaBridge.exe) that stays open for the whole game. No Windows voices.

const FILES := ["NvdaBridge.exe", "nvdaControllerClient64.dll"]

var last := ""
var log_lines: Array[String] = []
var connected := false
var _pipe: FileAccess
var _pid := -1
var _held: Array[String] = []
var _held_time := 0.0
var _look_in := 5.0

signal spoken(text: String)

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if DisplayServer.get_name() == "headless":
		return
	if not _open():
		return
	# The only answer the helper ever gives. Everything else is one way, so nothing can pile up unread.
	_send("P")
	connected = _pipe.get_line().strip_edges() == "1"
	print("NVDA connected: ", connected)

func _open() -> bool:
	var dir := OS.get_executable_path().get_base_dir().path_join("bin")
	if OS.has_feature("editor") or not FileAccess.file_exists(dir.path_join(FILES[0])):
		dir = ProjectSettings.globalize_path("res://bin")
	var r := OS.execute_with_pipe(dir.path_join(FILES[0]), [])
	if r.is_empty():
		push_warning("NVDA helper did not start")
		return false
	_pipe = r["stdio"]
	_pid = r["pid"]
	return true

## If the helper has stopped for any reason, start it again and say the last thing.
func _check_helper(delta: float) -> void:
	_look_in -= delta
	if _pipe == null or _look_in > 0.0:
		return
	_look_in = 2.0
	if OS.is_process_running(_pid):
		return
	push_warning("NVDA helper stopped, starting it again")
	_pipe = null
	if _open() and last != "":
		_send("S" + last.replace("\n", " "))

func _send(line: String) -> void:
	if _pipe == null:
		return
	_pipe.store_line(line)
	_pipe.flush()

## Speak straight away, cutting off whatever NVDA was saying.
func now(text: String) -> void:
	_held.clear()
	_record(text)
	_send("S" + text.replace("\n", " "))

## Speak after whatever is being said. NVDA goes quiet whenever a key repeats,
## so while the gun is being swung this waits briefly for the keys to be let go.
func queue(text: String) -> void:
	_record(text)
	_held.append(text)
	_held_time = 0.0

func repeat_last() -> void:
	_send("S" + (last.replace("\n", " ") if last != "" else "Nothing to repeat."))

func stop() -> void:
	_held.clear()
	_send("X")

func _record(text: String) -> void:
	last = text
	log_lines.append(text)
	if log_lines.size() > 400:
		log_lines.pop_front()
	spoken.emit(text)

func _process(delta: float) -> void:
	_check_helper(delta)
	if _held.is_empty():
		return
	_held_time += delta
	var busy := false
	for k in [KEY_LEFT, KEY_RIGHT, KEY_UP, KEY_DOWN, KEY_W, KEY_A, KEY_S, KEY_D]:
		busy = busy or Input.is_physical_key_pressed(k)
	if busy and _held_time < 2.5:
		return
	for t in _held:
		_send("Q" + t.replace("\n", " "))
	_held.clear()

func _exit_tree() -> void:
	if _pipe:
		_pipe.close()
