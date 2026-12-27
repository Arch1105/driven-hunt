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
		"barrels": ["barrel"], "tol": [1.0], "reach": [50.0], "swing": 1.05, "accel": 250.0, "kick": 2.4, "wait": 0.2, "sound": "sg_benelli", "tone": 1.0, "load": "32-4s"},
	{"name": "Remington 870", "bore": 12, "type": "pump", "chamber": 3.0, "shots": 3,
		"about": "12 bore pump action, three shots. Slower between shots, because you work the pump each time.",
		"barrels": ["barrel"], "tol": [1.05], "reach": [48.0], "swing": 1.0, "accel": 235.0, "kick": 3.4, "wait": 0.75, "sound": "sg_pump", "tone": 1.0, "load": "32-4s"},
	{"name": "Beretta Silver Pigeon 20 bore", "bore": 20, "type": "ou", "chamber": 3.0, "shots": 2,
		"about": "20 bore over and under, two shots. Light and fast to swing, but you must be more accurate, and it will not reach as far as a 12 bore.",
		"barrels": ["bottom barrel", "top barrel"], "tol": [1.04, 0.88], "reach": [39.0, 46.0], "swing": 1.2, "accel": 320.0, "kick": 2.2, "reload": 2.5, "sound": "sg_twenty", "tone": 1.0, "load": "28-6-20"},
	{"name": "Browning Gold 10", "bore": 10, "type": "auto", "chamber": 3.5, "shots": 3,
		"about": "10 bore semi-automatic, three shots. A big, slow goose gun with the longest reach.",
		"barrels": ["barrel"], "tol": [1.08], "reach": [53.0], "swing": 0.82, "accel": 165.0, "kick": 2.4, "wait": 0.3, "sound": "tenbore", "tone": 1.0, "load": "42-bb-10"},
	{"name": "Browning B725 Sporter", "bore": 12, "type": "ou", "chamber": 3.0, "shots": 2,
		"about": "12 bore over and under, two shots. Long, heavy barrels with a tight pattern. The best two barrel gun for very high birds, but slow to start swinging.",
		"barrels": ["bottom barrel", "top barrel"], "tol": [0.96, 0.87], "reach": [48.0, 57.0], "swing": 0.88, "accel": 190.0, "kick": 2.0, "reload": 2.7, "sound": "sg_browning", "tone": 1.0, "load": "32-5"},
	{"name": "Purdey side by side", "bore": 12, "type": "sxs", "chamber": 2.75, "shots": 2,
		"about": "12 bore, two shots, two triggers. The finest London game gun. Very quick to swing and quick to reload, but light, so it kicks hard with big cartridges.",
		"barrels": ["right barrel", "left barrel"], "tol": [1.26, 0.96], "reach": [40.0, 49.0], "swing": 1.2, "accel": 325.0, "kick": 5.0, "reload": 2.3, "sound": "sg_purdey", "tone": 1.0, "load": "28-6"},
	{"name": "AYA number 2, 16 bore", "bore": 16, "type": "sxs", "chamber": 2.75, "shots": 2,
		"about": "16 bore side by side, two shots, two triggers. Between a 12 and a 20. Quick, with a fair pattern and medium kick.",
		"barrels": ["right barrel", "left barrel"], "tol": [1.16, 0.87], "reach": [39.0, 47.0], "swing": 1.17, "accel": 300.0, "kick": 3.5, "reload": 2.8, "sound": "sg_sixteen", "tone": 1.0, "load": "26-6-16"},
	{"name": "Beretta Silver Pigeon 28 bore", "bore": 28, "type": "ou", "chamber": 2.75, "shots": 2,
		"about": "28 bore over and under, two shots. Tiny kick and very fast. You must be accurate, and leave the high birds.",
		"barrels": ["bottom barrel", "top barrel"], "tol": [0.96, 0.83], "reach": [35.0, 41.0], "swing": 1.29, "accel": 370.0, "kick": 1.4, "reload": 2.4, "sound": "sg_28", "tone": 1.0, "load": "25-6-28"},
	{"name": "Yildiz 410", "bore": 410, "type": "ou", "chamber": 3.0, "shots": 2,
		"about": "410 over and under, two shots. The smallest and fastest gun, with hardly any kick. Only for close birds, and the hardest to hit with. A real challenge, and too small for most duck.",
		"barrels": ["bottom barrel", "top barrel"], "tol": [0.95, 0.83], "reach": [30.0, 35.0], "swing": 1.4, "accel": 430.0, "kick": 1.0, "reload": 2.3, "sound": "sg_410", "tone": 1.0, "load": "19-6-410"},
	{"name": "Benelli M2 20 bore", "bore": 20, "type": "auto", "chamber": 3.0, "shots": 3,
		"about": "20 bore semi-automatic, three shots. Fast to swing and the quickest to fire, with a smaller pattern and less reach.",
		"barrels": ["barrel"], "tol": [0.92], "reach": [43.0], "swing": 1.22, "accel": 320.0, "kick": 1.8, "wait": 0.17, "sound": "sg_m2", "tone": 1.0, "load": "28-6-20"},
	{"name": "Mossberg 835 Ulti-Mag", "bore": 12, "type": "pump", "chamber": 3.5, "shots": 3,
		"about": "12 bore pump action, three shots. Takes the biggest goose cartridges and hits very hard. Slow, with a heavy kick.",
		"barrels": ["barrel"], "tol": [1.12], "reach": [53.0], "swing": 0.88, "accel": 185.0, "kick": 4.6, "wait": 0.8, "sound": "sg_mossberg", "tone": 1.0, "load": "36-1s"},
	{"name": "Winchester 1887 lever action", "bore": 12, "type": "lever", "chamber": 2.75, "shots": 5,
		"about": "12 bore lever action from the old West, five shots. The most shots of any shotgun, but slow to work the lever, and it does not reach far.",
		"barrels": ["barrel"], "tol": [1.04], "reach": [41.0], "swing": 0.92, "accel": 200.0, "kick": 3.2, "wait": 0.95, "sound": "sg_1887", "tone": 1.0, "load": "30-6"},
	{"name": "Baikal single barrel", "bore": 12, "type": "single", "chamber": 3.0, "shots": 1,
		"about": "12 bore, only one shot. A cheap farm gun with a very tight barrel. It is light and reaches a long way, but kicks hard, and you get no second chance.",
		"barrels": ["barrel"], "tol": [0.94], "reach": [57.0], "swing": 1.14, "accel": 290.0, "kick": 5.4, "reload": 1.9, "sound": "sg_single", "tone": 1.0, "load": "32-5"},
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
	"26-6-16": {"name": "26 gram number 6, lead", "bore": 16, "length": 2.75, "grams": 26, "power": 0.98, "count": 247, "for": "Pheasant and partridge."},
	"28-5-16": {"name": "28 gram number 5, lead", "bore": 16, "length": 2.75, "grams": 28, "power": 1.08, "count": 217, "for": "Higher pheasants."},
	"24-4s-16": {"name": "24 gram number 4, steel", "bore": 16, "length": 2.75, "grams": 24, "power": 1.0, "count": 196, "for": "Teal and close duck."},
	"21-7-28": {"name": "21 gram number 7 and a half, lead", "bore": 28, "length": 2.75, "grams": 21, "power": 0.85, "count": 297, "for": "Partridge and pigeon. The fullest pattern."},
	"25-6-28": {"name": "25 gram number 6, lead", "bore": 28, "length": 2.75, "grams": 25, "power": 0.98, "count": 238, "for": "Pheasant."},
	"21-6s-28": {"name": "21 gram number 6, steel", "bore": 28, "length": 2.75, "grams": 21, "power": 0.88, "count": 233, "for": "Teal, close in."},
	"14-7-410": {"name": "14 gram number 7 and a half, lead", "bore": 410, "length": 2.5, "grams": 14, "power": 0.85, "count": 198, "for": "Close partridge and pigeon."},
	"19-6-410": {"name": "19 gram number 6, lead, three inch", "bore": 410, "length": 3.0, "grams": 19, "power": 0.98, "count": 181, "for": "The best 410 load for pheasant."},
	"11-6s-410": {"name": "11 gram number 6, steel, three inch", "bore": 410, "length": 3.0, "grams": 11, "power": 0.88, "count": 122, "for": "Very close teal only."},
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
