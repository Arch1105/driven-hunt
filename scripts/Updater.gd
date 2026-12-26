extends Node
## Updates from GitHub releases, the same way as Echo Padel. A running game
## cannot replace its own file, so a small batch file waits for the game to
## close, copies the new files in, and opens the game again.

signal checked(available: bool, version: String)
signal check_failed
signal progress(percent: int)
signal update_failed(reason: String)
signal installing

const REPO := "Arch1105/driven-hunt"
const ASSET := "DrivenHunt-Windows.zip"
const EXE := "Driven Hunt.exe"

var version: String = ProjectSettings.get_setting("application/config/version")
var latest := ""
var busy := false
var _url := ""
var _sha := ""
var _check: HTTPRequest
var _get: HTTPRequest
var _said := 0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	_check = HTTPRequest.new()
	_check.timeout = 15.0
	add_child(_check)
	_check.request_completed.connect(_on_checked)
	_get = HTTPRequest.new()
	_get.use_threads = true
	_get.download_chunk_size = 262144
	add_child(_get)
	_get.request_completed.connect(_on_downloaded)

func check() -> void:
	_check.cancel_request()
	if _check.request("https://api.github.com/repos/%s/releases/latest" % REPO, ["User-Agent: DrivenHunt-Updater", "Accept: application/vnd.github+json"]) != OK:
		check_failed.emit()

func _on_checked(result: int, code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	var data = JSON.parse_string(body.get_string_from_utf8()) if result == HTTPRequest.RESULT_SUCCESS and code == 200 else null
	if not data is Dictionary:
		check_failed.emit()
		return
	latest = str(data.get("tag_name", "")).trim_prefix("v")
	_url = ""
	for a in data.get("assets", []):
		if a.get("name", "") == ASSET:
			_url = str(a.get("browser_download_url", ""))
			_sha = str(a.get("digest", "")).trim_prefix("sha256:") if a.get("digest") != null else ""
	checked.emit(_url != "" and newer(latest, version), latest)

static func newer(a: String, b: String) -> bool:
	var x := a.split(".")
	var y := b.split(".")
	for i in maxi(x.size(), y.size()):
		var p := int(x[i]) if i < x.size() else 0
		var q := int(y[i]) if i < y.size() else 0
		if p != q:
			return p > q
	return false

func _work_dir() -> String:
	return OS.get_user_data_dir().path_join("update")

func start() -> void:
	if busy:
		return
	if OS.has_feature("editor"):
		update_failed.emit("Updates only work in the finished game.")
		return
	# Find out now, not after the download, whether the game folder can be changed.
	var probe := OS.get_executable_path().get_base_dir().path_join("update_check.tmp")
	var f := FileAccess.open(probe, FileAccess.WRITE)
	if f == null:
		update_failed.emit("Windows will not let the game change its own folder. Move the Driven Hunt folder into your Downloads and try again.")
		return
	f.close()
	DirAccess.remove_absolute(probe)
	_clear(_work_dir())
	DirAccess.make_dir_recursive_absolute(_work_dir().path_join("new"))
	_get.download_file = _work_dir().path_join("update.zip")
	if _get.request(_url, ["User-Agent: DrivenHunt-Updater"]) != OK:
		update_failed.emit("The download could not start.")
		return
	busy = true
	_said = 0

func cancel() -> void:
	_get.cancel_request()
	busy = false

func _process(_delta: float) -> void:
	if busy and _get.get_body_size() > 1000000:
		var p := int(100.0 * _get.get_downloaded_bytes() / _get.get_body_size())
		if p >= _said + 25 and p < 100:
			_said = p - p % 25
			progress.emit(_said)

func _on_downloaded(result: int, code: int, _headers: PackedStringArray, _body: PackedByteArray) -> void:
	busy = false
	var zip := _work_dir().path_join("update.zip")
	if result != HTTPRequest.RESULT_SUCCESS or code != 200:
		update_failed.emit("The download did not finish. Check your internet and try again.")
	elif _sha != "" and FileAccess.get_sha256(zip) != _sha:
		update_failed.emit("The download was damaged. Please try again.")
	elif not _unpack(zip, _work_dir().path_join("new")) or not FileAccess.file_exists(_work_dir().path_join("new/" + EXE)):
		update_failed.emit("The update could not be unpacked.")
	elif not _hand_over():
		update_failed.emit("The update could not be installed.")
	else:
		installing.emit()

func _unpack(zip: String, to: String) -> bool:
	var z := ZIPReader.new()
	if z.open(zip) != OK:
		return false
	for entry in z.get_files():
		var path := entry.replace("\\", "/")
		if path.ends_with("/"):
			continue
		if path.contains("..") or path.contains(":"):
			return false
		var out := to.path_join(path)
		DirAccess.make_dir_recursive_absolute(out.get_base_dir())
		var f := FileAccess.open(out, FileAccess.WRITE)
		var data := z.read_file(entry)
		if f == null or data.is_empty() or not f.store_buffer(data):
			return false
		f.close()
	z.close()
	return true

func _clear(dir: String) -> void:
	var d := DirAccess.open(dir)
	if d == null:
		return
	for s in d.get_directories():
		_clear(dir.path_join(s))
	for f in d.get_files():
		d.remove(f)
	DirAccess.remove_absolute(dir)

func _hand_over() -> bool:
	var bat := _work_dir().path_join("install.bat")
	var win := func(p: String) -> String: return p.replace("/", "\\").replace("%", "%%")
	# ping is used as a one second wait, because timeout fails without a console.
	var lines := [
		"@echo off",
		"chcp 65001 >nul",
		"set \"SRC=%s\"" % win.call(_work_dir().path_join("new")),
		"set \"DEST=%s\"" % win.call(OS.get_executable_path().get_base_dir()),
		"set N=0",
		":wait",
		"tasklist /FI \"PID eq %d\" /NH 2>nul | find \" %d \" >nul" % [OS.get_process_id(), OS.get_process_id()],
		"if errorlevel 1 goto copy",
		"set /a N+=1",
		"if %N% GEQ 60 exit /b 1",
		"ping -n 2 127.0.0.1 >nul",
		"goto wait",
		":copy",
		"set N=0",
		":again",
		"xcopy \"%SRC%\\*\" \"%DEST%\\\" /E /Y /I /Q >nul 2>&1",
		"if not errorlevel 1 goto open",
		"set /a N+=1",
		"if %N% GEQ 15 goto open",
		"ping -n 2 127.0.0.1 >nul",
		"goto again",
		":open",
		"start \"\" \"%%DEST%%\\%s\"" % EXE,
		"exit /b 0",
		""]
	var f := FileAccess.open(bat, FileAccess.WRITE)
	if f == null:
		return false
	f.store_string("\r\n".join(lines))
	f.close()
	return OS.create_process("cmd.exe", ["/c", bat.replace("/", "\\")], false) > 0
