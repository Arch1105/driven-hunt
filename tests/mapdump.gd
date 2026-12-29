extends Node
## Writes the safari's fixed map to a file, so two versions can be compared. Args: outfile
func _ready() -> void:
	Safari._map()
	var v := func(l): return l.map(func(p): return [snappedf(p.x, 0.01), snappedf(p.z, 0.01)])
	var land := []
	for j in 97:
		for i in 97: land.append(Safari._land_at(Vector3(i * 40.0 - 1920.0, 0, j * 40.0 - 1920.0)))
	var f := FileAccess.open(OS.get_cmdline_user_args()[0], FileAccess.WRITE)
	f.store_string(JSON.stringify({"waters": v.call(Array(Safari._map_waters)), "licks": v.call(Array(Safari._map_licks)), "seats": v.call(Array(Safari._map_seats)), "camps": v.call(Array(Safari._map_camps)), "land": land}))
	f.close()
	var area := {}
	for c in Safari._where: area[c] = area.get(c, 0) + 1
	for i in Safari.LANDS.size(): print(Safari.LANDS[i]["name"], " km2 %.2f" % (area.get(i, 0) * 0.0004))
	get_tree().quit()
