extends "res://tests/deerkeys.gd"
## Tasks: every kind that can be made up, then the menus with key events, then counting animals. Last, shots that are read back.
func animal(kind: String, kg: int, points: int, mark := "lungs", more := {}) -> Dictionary:
	var d := {"kind": kind, "kg": kg, "points": points, "marks": [[1, mark]], "faded": false, "when": 60.0, "far": 90, "moving": false}; d.merge(more, true); return d
func _ready() -> void:
	seed(5); Config.tasks = []; Config.task_log = []; Config.tasks_done = 0; Config.task_board = {}; Tasks.tidy()
	# Every task can be done, and by a sensible number of animals.
	for mode in Tasks.MODES:
		var kinds: Dictionary = Tasks.kinds_of(mode); var empty := 0; var worst := 0; var worst_text := ""; var shown := {}
		for i in 1500:
			var type: String = Tasks.TYPES.pick_random(); var level := i % 3; var t := Tasks.make(mode, level, type)
			if t.is_empty(): empty += 1; continue
			if not Tasks._sound(t): bad += 1; print("BAD made ", t)
			var text := Tasks.describe(t); Tasks.hint(t)
			var k := "%s %d" % [type, level]
			if shown.get(k, 0) < (2 if type in ["count", "kilos", "rack"] else 1): shown[k] = shown.get(k, 0) + 1; print("  ", Tasks.LEVELS[level], ". ", text, " | ", Tasks.hint(t) if shown[k] == 1 else "")
			if t["kilos"] == 0 and t["rack"] == 0: continue
			# Meet random herds of what it asks for until it is done.
			var met := 0; var pool: Array = t["kinds"] if not t["kinds"].is_empty() else kinds.keys().filter(func(q): return maxi(kinds[q]["kg"][1], kinds[q]["her_kg"][1]) > t["kilos"] and maxi(kinds[q]["points"][1], kinds[q].get("her_points", [0, 0])[1]) >= t["rack"])
			while t["done"] < t["need"] and met < 3000:
				var kind: String = pool.pick_random(); var n := randi_range(kinds[kind]["group"][0], kinds[kind]["group"][1])
				for j in n:
					var b := Deer.born(kinds[kind], kind, j, n); met += 1
					if Tasks.fits(t, animal(kind, b[1], b[2])): t["done"] += 1
			if met > worst: worst = met; worst_text = text
			if met >= 3000: bad += 1; print("BAD cannot be done: ", text)
		print(mode, " unsuitable ", empty, ", most animals met: ", worst, " for ", worst_text)
	# The board, through the menus.
	Net.port = 58293; m = load("res://Main.tscn").instantiate(); add_child(m); await get_tree().create_timer(0.9).timeout
	for i in 7: await key(KEY_DOWN)
	expect("tasks item", Speech.last.begins_with("Tasks. 8 of 17")); await key(KEY_ENTER); expect("tasks", m.screen == "tasks" and "New deer tasks" in Speech.last and m.items.size() == 4)
	await key(KEY_DOWN); await key(KEY_DOWN); await hear("none finished", KEY_ENTER, "not finished any"); await key(KEY_HOME)
	await key(KEY_ENTER); expect("deer board", m.screen == "board" and m.items.size() == 11 and "Easy" in Speech.last); for x in m.items: print("     ", x)
	var first: String = m.items[0]; await key(KEY_ENTER); expect("one task", m.screen == "task" and "Accept this task" in Speech.last); await key(KEY_ESCAPE); expect("back to board", m.screen == "board" and m.items[0] == first)
	await key(KEY_ENTER); await key(KEY_ENTER); expect("accepted", "Accepted" in Speech.last and Config.tasks.size() == 1 and "Go hunting" in Speech.last); await key(KEY_ESCAPE); expect("listed", m.screen == "tasks" and "Your deer task" in Speech.last and m.items.size() == 5)
	await key(KEY_ENTER); await key(KEY_DOWN); await key(KEY_ENTER); expect("given up", Config.tasks.is_empty() and "gave up" in Speech.last)
	await key(KEY_HOME); await key(KEY_ENTER); expect("board has a new one", m.items.size() == 11 and m.items[0] != first); var old: Array = m.items.duplicate(); await key(KEY_END); await key(KEY_UP); await key(KEY_ENTER); expect("swapped", "different ones" in Speech.last and m.items != old)
	await key(KEY_END); await key(KEY_ENTER); expect("back item", m.screen == "tasks"); await key(KEY_HOME); await key(KEY_DOWN); await key(KEY_ENTER); expect("safari board", "safari" in Speech.last and m.items.size() == 11); for x in m.items: print("     ", x)
	for i in 3: Tasks.accept("safari", i)
	await key(KEY_ENTER); await hear("only three", KEY_ENTER, "already have 3"); expect("still three", Config.tasks.size() == 3)
	# Kept in the settings file.
	var was: Array = Config.tasks.duplicate(true); Config.save(); Config.tasks = []; Config.task_board = {}; Config._ready(); Tasks.tidy(); expect("saved and loaded", Config.tasks == was and Config.task_board["deer"].size() == 9)
	Config.tasks = [{"mode": "deer"}, 5]; Tasks.tidy(); expect("rubbish thrown away", Config.tasks.is_empty())
	# Counting.
	var make := func(more: Dictionary) -> void: var t: Dictionary = Tasks.BLANK.duplicate(true); t.merge(more, true); Config.tasks.append(t)
	var won := []
	make.call({"mode": "safari", "type": "kilos", "kinds": ["lion"], "need": 2, "kilos": 100})
	expect("light lion", Tasks.count("safari", animal("lion", 100, 0), won) == ""); expect("a zebra", Tasks.count("safari", animal("zebra", 300, 0), won) == "")
	print("   ", Tasks.count("safari", animal("lion", 101, 0), won)); expect("one of two", Config.tasks[0]["done"] == 1)
	var news := Tasks.count("safari", animal("lion", 180, 0), won); print("   ", news); expect("complete", "Task complete" in news and won.size() == 1 and Config.tasks.is_empty() and Config.tasks_done == 1 and Config.task_log.size() == 1)
	for c in [[{"rack": 8}, animal("red", 150, 9), animal("red", 150, 8)], [{"part": "heart"}, animal("roe", 20, 0, "heart"), animal("roe", 20, 0, "heart", {"faded": true})], [{"far": 89}, animal("roe", 20, 0), animal("roe", 20, 0, "lungs", {"far": 89})],
			[{"moving": true}, animal("roe", 20, 0, "lungs", {"moving": true}), animal("roe", 20, 0)], [{"single": true}, animal("roe", 20, 0), animal("roe", 20, 0, "lungs", {"marks": [[1, "stomach"], [1, "heart"]]})],
			[{"each": true, "need": 2, "got": ["roe"], "done": 1}, animal("red", 20, 0), animal("roe", 20, 0)], [{"trip": true, "within": 10}, animal("roe", 20, 0), animal("roe", 20, 0, "lungs", {"when": 601.0})]]:
		Config.tasks = []; make.call(c[0]); var no := Tasks.count("deer", c[2], []); var yes := Tasks.count("deer", c[1], []); expect("counts %s" % c[0], no == "" and "Task complete" in yes)
	# In a real stalk: set off from the task, shoot one, tag it, and end the trip with another.
	Config.tasks = []; make.call({"type": "count", "kinds": ["moose"], "need": 2, "done": 0}); make.call({"type": "within", "need": 5, "trip": true, "within": 10, "done": 3}); make.call({"mode": "safari", "need": 9})
	m._tasks(); await key(KEY_ENTER); print("   ", Speech.last); await key(KEY_ENTER); expect("go hunting", m.screen == "grounds" and "Northern lake forest" in Speech.last); await key(KEY_ENTER); await key(KEY_END); await key(KEY_ENTER)
	var g = m.game; expect("told of tasks", "You have 2 tasks here" in Speech.last); expect("one trip starts again", Config.tasks[1]["done"] == 0)
	g.set_process(false); g._new_herd("moose", g.pos + Vector3(0, 0, -30), false)
	for n in 2:
		var b = g.birds.filter(func(x): return x.kind == "moose")[-1]; g._claims[b.id] = [33, true]; g._resolve(b.id, "kill", 0.0, 1, "heart"); g._fall(0.1)
		if n == 0: g.pos = g.downs[0]["pos"]; await hear("tagged with news", KEY_E, "1 of 2 for your task"); print("   ", Speech.last)
	await hear("I reads them", KEY_I, "1 of 2 done"); print("   ", Speech.last)
	g._shot_note("Missed, too high.", g.birds[0]); await hear("read back", KEY_COMMA, "Missed, too high. "); print("   ", Speech.last)
	await key(KEY_COMMA); expect("then the kill", "You shot a" in Speech.last)
	var hurt = g.birds[0]; g._resolve(hurt.id, "leg", 0.0, 1, "back leg"); await hear("a wound is read back", KEY_COMMA, "stumbles"); print("   ", Speech.last)
	g._end_drive(); print("   ", Speech.last); expect("finished at the end", "Task complete" in Speech.last and g.tasks_won.size() == 1); await key(KEY_ENTER); await get_tree().create_timer(0.3).timeout
	expect("in the results", m.screen == "results" and m.items[3].begins_with("Task complete: Shoot 2 moose") and m.items[4].begins_with("Task: Shoot 5 deer")); print("   ", m.items)
	await key(KEY_ENTER); m._tasks(); await key(KEY_END); await key(KEY_UP); await key(KEY_ENTER); expect("finished list", m.screen == "finished" and "moose" in Speech.last); await key(KEY_ESCAPE); expect("back from it", "Finished tasks" in Speech.last)
	# A real miss with the rifle, to every side, in each mode with a rifle, and online ones do not count.
	for f in [Rabbits.new(), Deer.new(), Safari.new()]:
		f.set_up(0, 0); add_child(f); f.set_process(false); f.begin()
		var b
		if f is Deer: f.birds.clear(); f.herds.clear(); f._new_herd("red" if not f is Safari else "zebra", f.pos + Vector3(0, 0, -60), false); b = f.birds[0]
		else: f._come_up(f.warrens[0], false); b = f.birds[0]; b.pos = f.pos + Vector3(0, 0, -30); b.vel = Vector3.ZERO
		if "vel" in b: b.vel = Vector3.ZERO
		for way in [[4.0, 0.0, "right"], [-4.0, 0.0, "left"], [0.0, 5.0, "high"], [0.0, -5.0, "low"]]:
			var to: Vector3 = b.pos - f.muzzle(); var y: float = atan2(to.x, -to.z) + deg_to_rad(way[0]); var up: float = asin(to.normalized().y) + deg_to_rad(way[1])
			f._strike({"b": b, "from": f.muzzle(), "dir": Vector3(sin(y) * cos(up), sin(up), -cos(y) * cos(up)), "far": to.length(), "flying": false})
			f.look_back(-1); expect("missed " + way[2], way[2] in Speech.last and "metres" in Speech.last)
		if f is Deer:
			f.was_online = true; Net.friend = "Gina"; Config.tasks = [Tasks.BLANK.merged({"mode": f._mode(), "need": 1}, true)]
			var due: int = f._score_of(b.kind, b.kg, b.points, [[1, "heart"]])["all"]; f._resolve(b.id, "kill", 0.0, 1, "heart"); f._fall(0.1)
			expect("no points yet", f.points == 0 and f.top[0] == 0 and "to tag, or you get no points" in f._time_note()); f.status(); expect("one to tag", "1 animal to tag" in Speech.last or "one deer to tag" in Speech.last.to_lower() or "1 deer to tag" in Speech.last); f.pos = f.downs[0]["pos"]; f.pick_up(); expect("points", f.points == due and f.top[0] == due and f._time_note() == ""); expect("points told, no task", "It scores %d" % due in Speech.last and not "Task" in Speech.last and Config.tasks.size() == 1); print("   ", Speech.last)
			f.tell_tasks(); expect("not online", "by yourself" in Speech.last)
		f.free()
	print("TASKS bad=", bad); get_tree().quit(bad)
