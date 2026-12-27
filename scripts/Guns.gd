class_name Guns
## Real shotguns and real cartridge loads.
## tol: how forgiving each barrel's pattern is. reach: metres, with a 30 gram number 6.
## swing and accel: how quickly it handles. kick: how far it climbs.

const LIST := [
	{"name": "Beretta Silver Pigeon over and under", "bore": 12, "type": "ou", "chamber": 3.0, "shots": 2,
		"about": "12 bore, two shots. Steady, and good for everything.",
		"barrels": ["bottom barrel", "top barrel"], "tol": [1.1, 0.92], "reach": [44.0, 52.0], "swing": 1.0, "accel": 230.0, "kick": 2.5, "reload": 2.6, "sound": "shotgun", "tone": 1.0, "load": "30-6"},
	{"name": "AYA number 4 side by side", "bore": 12, "type": "sxs", "chamber": 2.75, "shots": 2,
		"about": "12 bore, two shots, two triggers. Light and quick, but kicks.",
		"barrels": ["right barrel", "left barrel"], "tol": [1.3, 0.9], "reach": [38.0, 48.0], "swing": 1.12, "accel": 280.0, "kick": 4.5, "reload": 3.0, "sound": "sidebyside", "tone": 1.0, "load": "30-6"},
	{"name": "Beretta A400 Xtreme Plus", "bore": 12, "type": "auto", "chamber": 3.5, "shots": 3,
		"about": "12 bore semi-automatic, three shots. Heavy and very soft to shoot. Takes the biggest goose cartridges.",
		"barrels": ["barrel"], "tol": [1.0], "reach": [50.0], "swing": 0.94, "accel": 205.0, "kick": 1.6, "wait": 0.24, "sound": "semi", "tone": 0.98, "load": "32-4s"},
	{"name": "Benelli Super Black Eagle 3", "bore": 12, "type": "auto", "chamber": 3.5, "shots": 3,
		"about": "12 bore semi-automatic, three shots. Almost a pound lighter than the Beretta, so quicker to swing, with more kick.",
		"barrels": ["barrel"], "tol": [1.0], "reach": [50.0], "swing": 1.05, "accel": 250.0, "kick": 2.4, "wait": 0.2, "sound": "semi", "tone": 1.03, "load": "32-4s"},
	{"name": "Remington 870", "bore": 12, "type": "pump", "chamber": 3.0, "shots": 3,
		"about": "12 bore pump action, three shots. Slower between shots, because you work the pump each time.",
		"barrels": ["barrel"], "tol": [1.05], "reach": [48.0], "swing": 1.0, "accel": 235.0, "kick": 3.4, "wait": 0.75, "sound": "semi", "tone": 1.0, "load": "32-4s"},
	{"name": "Beretta Silver Pigeon 20 bore", "bore": 20, "type": "ou", "chamber": 3.0, "shots": 2,
		"about": "20 bore over and under, two shots. Very light and fast to swing, with a smaller cartridge.",
		"barrels": ["bottom barrel", "top barrel"], "tol": [1.05, 0.88], "reach": [42.0, 49.0], "swing": 1.16, "accel": 300.0, "kick": 2.4, "reload": 2.5, "sound": "shotgun", "tone": 1.1, "load": "28-6-20"},
	{"name": "Browning Gold 10", "bore": 10, "type": "auto", "chamber": 3.5, "shots": 3,
		"about": "10 bore semi-automatic, three shots. A big, slow goose gun with the longest reach.",
		"barrels": ["barrel"], "tol": [1.08], "reach": [53.0], "swing": 0.82, "accel": 165.0, "kick": 2.4, "wait": 0.3, "sound": "tenbore", "tone": 1.0, "load": "42-bb-10"},
]

## power: how far the pellets keep enough punch. count: pellets in the load.
const LOADS := {
	"24-7": {"name": "24 gram number 7 and a half, lead", "bore": 12, "length": 2.75, "grams": 24, "power": 0.84, "count": 340, "for": "Pigeon and partridge. Hardly any kick."},
	"28-6": {"name": "28 gram number 6, lead", "bore": 12, "length": 2.75, "grams": 28, "power": 0.98, "count": 266, "for": "Pigeon, partridge and woodcock."},
	"30-6": {"name": "30 gram number 6, lead", "bore": 12, "length": 2.75, "grams": 30, "power": 1.0, "count": 286, "for": "The all-round pheasant cartridge."},
	"32-5": {"name": "32 gram number 5, lead", "bore": 12, "length": 2.75, "grams": 32, "power": 1.1, "count": 248, "for": "High pheasants."},
	"36-4": {"name": "36 gram number 4, lead", "bore": 12, "length": 2.75, "grams": 36, "power": 1.2, "count": 216, "for": "Very high pheasants. Kicks hard."},
	"32-4s": {"name": "32 gram number 4, steel", "bore": 12, "length": 2.75, "grams": 32, "power": 1.02, "count": 262, "for": "Teal, wigeon and other duck."},
	"34-3s": {"name": "34 gram number 3, steel", "bore": 12, "length": 3.0, "grams": 34, "power": 1.14, "count": 226, "for": "Mallard and longer shots at duck."},
	"36-1s": {"name": "36 gram number 1, steel", "bore": 12, "length": 3.0, "grams": 36, "power": 1.32, "count": 186, "for": "Big duck and geese."},
	"42-bbs": {"name": "42 gram BB, steel, three and a half inch", "bore": 12, "length": 3.5, "grams": 42, "power": 1.5, "count": 148, "for": "Geese. Big kick, and few pellets for small duck."},
	"24-7-20": {"name": "24 gram number 7 and a half, lead", "bore": 20, "length": 2.75, "grams": 24, "power": 0.84, "count": 340, "for": "Pigeon and partridge."},
	"28-6-20": {"name": "28 gram number 6, lead", "bore": 20, "length": 2.75, "grams": 28, "power": 0.98, "count": 266, "for": "Pheasant and partridge."},
	"24-4s-20": {"name": "24 gram number 4, steel", "bore": 20, "length": 3.0, "grams": 24, "power": 1.0, "count": 196, "for": "Teal and close duck."},
	"39-2s-10": {"name": "39 gram number 2, steel", "bore": 10, "length": 3.5, "grams": 39, "power": 1.28, "count": 215, "for": "Big duck and geese."},
	"42-bb-10": {"name": "42 gram BB, steel", "bore": 10, "length": 3.5, "grams": 42, "power": 1.52, "count": 148, "for": "Geese at long range."},
}

static func fits(gun: int, id: String) -> bool:
	return LOADS.has(id) and LOADS[id]["bore"] == LIST[gun]["bore"] and LOADS[id]["length"] <= LIST[gun]["chamber"]

static func loads_for(gun: int, steel_only := false) -> Array:
	return LOADS.keys().filter(func(id): return fits(gun, id) and (is_steel(id) or not steel_only))

static func is_steel(id: String) -> bool:
	return "steel" in LOADS[id]["name"]

## Lead is not allowed for duck and geese, so swap to the nearest steel load by weight.
static func steel_for(gun: int, id: String) -> String:
	if is_steel(id):
		return id
	var best := ""
	for s in loads_for(gun, true):
		if best == "" or absi(LOADS[s]["grams"] - LOADS[id]["grams"]) < absi(LOADS[best]["grams"] - LOADS[id]["grams"]):
			best = s
	return best
