extends Node
## Two players on the same network, joined by a short code, the same way as
## Echo Padel: one creates a game, the other types the code (the last part of
## the first computer's network address). The creator's game decides when birds
## fly and who hit them first, so both players always share the same birds.

signal joined(friend: String)
signal failed(reason: String)
signal left
signal day_started(setup: Dictionary, difficulty: int)
signal friend_ready
signal drive_started
signal bird_flushed(data: Dictionary)
signal bird_claimed(id: int)
signal claim_refused
signal bird_killed(id: int, who: int, at: Vector3, vel: Vector3)
signal friend_shot(gun: int, load_id: String)
signal friend_moved(pos: Vector3, time: float, posture: int, noise: float)
signal neighbour_shot(at: Vector3, sound: String, tone: float)
signal told(what: String, args: Array)       # news from whoever created the game
signal asked(what: String, args: Array)      # a request from either player
signal drive_ended(host_hits: int, host_shots: int, guest_hits: int, guest_shots: int)

const PORT := 58273
const VERSION := 13
const GIVE_UP := 120.0

var port := PORT
var active := false
var host := false
var connected := false
var friend := "Your friend"
var friend_gun := ""
var _address := ""
var _trying := 0.0
var _retry := 0.0

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	multiplayer.peer_connected.connect(_peer_in)
	multiplayer.peer_disconnected.connect(func(_id): _lost())
	multiplayer.server_disconnected.connect(_lost)

# ----------------------------------------------------------------- joining

func create() -> bool:
	close()
	var peer := ENetMultiplayerPeer.new()
	if peer.create_server(port, 1) != OK:
		return false
	multiplayer.multiplayer_peer = peer
	active = true
	host = true
	return true

func join(code: String) -> bool:
	close()
	_address = address_for(code)
	if _address == "":
		return false
	active = true
	host = false
	_trying = 0.0
	_dial()
	return true

func _dial() -> void:
	_retry = 0.0
	var peer := ENetMultiplayerPeer.new()
	if peer.create_client(_address, port) == OK:
		multiplayer.multiplayer_peer = peer

func _process(delta: float) -> void:
	if not active or host or connected:
		return
	_trying += delta
	_retry += delta
	if _trying > GIVE_UP:
		close()
		failed.emit("nobody")
	elif _retry > 6.0:
		# The other player may still be answering a Windows question, so keep trying.
		_dial()

func close() -> void:
	active = false
	connected = false
	host = false
	if multiplayer.multiplayer_peer is ENetMultiplayerPeer:
		multiplayer.multiplayer_peer.close()
	multiplayer.multiplayer_peer = null

func _peer_in(_id: int) -> void:
	_hello.rpc(Config.player_name, VERSION)

@rpc("any_peer", "reliable")
func _hello(their_name: String, version: int) -> void:
	if connected or not active:
		return
	if version != VERSION:
		close.call_deferred()
		failed.emit("version")
		return
	friend = their_name.strip_edges().left(20)
	if friend == "":
		friend = "Your friend"
	friend_gun = ""
	connected = true
	if host:
		multiplayer.multiplayer_peer.refuse_new_connections = true
	joined.emit(friend)

func _lost() -> void:
	if connected:
		close.call_deferred()
		connected = false
		left.emit()

# ------------------------------------------------------------------- codes

static func my_code() -> String:
	var ip := my_address()
	return "" if ip == "" else ip.split(".")[3]

static func address_for(code: String) -> String:
	code = code.strip_edges()
	if code.contains("."):
		return code if code.is_valid_ip_address() else ""
	var mine := my_address()
	if not code.is_valid_int() or int(code) < 1 or int(code) > 254 or mine == "":
		return ""
	var p := mine.split(".")
	return "%s.%s.%s.%d" % [p[0], p[1], p[2], int(code)]

## This computer's address on the home network, avoiding VPNs and virtual adapters.
static func my_address() -> String:
	var second_best := ""
	for iface in IP.get_local_interfaces():
		var label := ("%s %s" % [iface.get("name", ""), iface.get("friendly", "")]).to_lower()
		var odd := false
		for w in ["virtual", "vmware", "vbox", "hyper-v", "vethernet", "loopback", "tunnel", "tap", "vpn", "wireguard", "tailscale", "docker", "wsl", "bluetooth"]:
			odd = odd or label.contains(w)
		for a in iface.get("addresses", []):
			var ip := str(a)
			var p := ip.split(".")
			if p.size() != 4:
				continue
			if not (ip.begins_with("192.168.") or ip.begins_with("10.") or (p[0] == "172" and int(p[1]) >= 16 and int(p[1]) <= 31)):
				continue
			if not odd:
				return ip
			second_best = ip
	return second_best

# ---------------------------------------------------------------- the shoot

func send(what: StringName, args := []) -> void:
	if connected:
		callv("rpc", [what] + args)

@rpc("authority", "reliable") func day(setup: Dictionary, difficulty: int) -> void: day_started.emit(setup, clampi(difficulty, 0, 2))
@rpc("any_peer", "reliable") func armed(text: String) -> void: friend_gun = text.left(120)
@rpc("authority", "reliable") func tell(what: String, args: Array) -> void: told.emit(what, args)
@rpc("any_peer", "reliable") func ask(what: String, args: Array) -> void: asked.emit(what, args)
@rpc("any_peer", "reliable") func ready_up() -> void: friend_ready.emit()
@rpc("authority", "reliable") func start_drive() -> void: drive_started.emit()
@rpc("authority", "reliable") func flush(data: Dictionary) -> void: bird_flushed.emit(data)
@rpc("any_peer", "reliable") func claim(id: int) -> void: bird_claimed.emit(id)
@rpc("authority", "reliable") func refuse() -> void: claim_refused.emit()
@rpc("authority", "reliable") func kill(id: int, who: int, at: Vector3, vel: Vector3) -> void: bird_killed.emit(id, who, at, vel)
@rpc("any_peer", "reliable") func shot(gun: int, load_id: String) -> void: friend_shot.emit(gun, load_id)
@rpc("any_peer", "unreliable_ordered") func moved(pos: Vector3, time: float, posture: int, noise: float) -> void: friend_moved.emit(pos, time, posture, noise)
@rpc("authority", "reliable") func neighbour(at: Vector3, sound: String, tone: float) -> void: neighbour_shot.emit(at, sound, tone)
@rpc("authority", "reliable") func end_drive(hh: int, hs: int, gh: int, gs: int) -> void: drive_ended.emit(hh, hs, gh, gs)
