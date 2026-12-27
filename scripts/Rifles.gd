class_name Rifles
## Real rabbit rifles and what they fire.
## tol: how steady it is to hold on the mark. swing: how quickly it handles. wait: time to work the action.
## load speeds are metres a second at the muzzle. reach: how far it can be trusted on a rabbit, in metres.
## noise: how far away, in metres, the shot badly upsets other rabbits.

const LIST := [
	{"name": "CZ 457, .22 long rifle", "bore": "22lr", "type": "bolt", "shots": 5, "about": "Bolt action with a sound moderator, five shots. The classic quiet rabbit rifle.",
		"tol": 1.0, "swing": 1.0, "kick": 0.15, "wait": 1.0, "reload": 3.0, "action": "rifle_bolt", "load": "22-sub"},
	{"name": "Ruger 10/22, .22 long rifle", "bore": "22lr", "type": "semi", "shots": 10, "about": "Semi-automatic with a sound moderator, ten shots. Quick follow-up shots at running rabbits, but a little less accurate.",
		"tol": 0.88, "swing": 1.1, "kick": 0.15, "wait": 0.22, "reload": 3.0, "action": "auto_cycle", "load": "22-sub"},
	{"name": "Browning BL-22, .22 long rifle", "bore": "22lr", "type": "lever", "shots": 15, "about": "Lever action, fifteen shots in a tube under the barrel, loaded one at a time. No moderator, so it is louder.",
		"tol": 0.92, "swing": 1.15, "kick": 0.2, "wait": 0.6, "action": "rifle_lever", "loud": true, "load": "22-hv"},
	{"name": "CZ 457, .17 HMR", "bore": "17hmr", "type": "bolt", "shots": 5, "about": "Bolt action, five shots. Very fast and flat, for longer shots. A sharp crack that rabbits notice.",
		"tol": 1.05, "swing": 0.95, "kick": 0.2, "wait": 1.0, "reload": 3.0, "action": "rifle_bolt", "load": "17-17"},
	{"name": "Ruger American Rimfire, .22 magnum", "bore": "22wmr", "type": "bolt", "shots": 9, "about": "Bolt action, nine shots. Hits harder than an ordinary .22, and is louder.",
		"tol": 0.96, "swing": 0.97, "kick": 0.35, "wait": 1.05, "reload": 3.2, "action": "rifle_bolt", "load": "22m-40"},
	{"name": "CZ 527, .22 Hornet", "bore": "hornet", "type": "bolt", "shots": 5, "about": "Bolt action, five shots. The longest reach, and by far the loudest. One shot can clear the field.",
		"tol": 1.05, "swing": 0.88, "kick": 0.7, "wait": 1.2, "reload": 3.4, "action": "rifle_bolt", "load": "h-35"},
	{"name": "Air Arms S510, .22 air rifle", "bore": "22air", "type": "bolt", "shots": 10, "about": "Pre-charged air rifle, ten shots. Almost silent, but only for close rabbits, so you must stalk in.",
		"tol": 1.0, "swing": 1.05, "kick": 0.05, "wait": 0.9, "reload": 3.2, "action": "rifle_side", "load": "p-16"},
]

const LOADS := {
	"22-sub": {"name": "40 grain subsonic hollow point", "bore": "22lr", "speed": 320.0, "reach": 60.0, "noise": 24.0, "sound": "rifle_quiet", "for": "Slower than sound, so there is no crack. The quiet choice, best inside 60 metres."},
	"22-hv": {"name": "36 grain high velocity hollow point", "bore": "22lr", "speed": 384.0, "reach": 75.0, "noise": 55.0, "sound": "rifle_22", "for": "Faster and flatter, but it cracks. Good to 75 metres."},
	"22-hyper": {"name": "32 grain hyper velocity", "bore": "22lr", "speed": 500.0, "reach": 82.0, "noise": 60.0, "tol": 0.9, "sound": "rifle_22", "for": "The fastest .22. Less lead needed on a running rabbit, but not as accurate."},
	"17-17": {"name": "17 grain V-Max", "bore": "17hmr", "speed": 777.0, "reach": 125.0, "noise": 70.0, "sound": "rifle_hmr", "for": "Very fast. Needs hardly any lead. Good to 125 metres."},
	"17-20": {"name": "20 grain hollow point", "bore": "17hmr", "speed": 724.0, "reach": 115.0, "noise": 70.0, "tol": 1.05, "sound": "rifle_hmr", "for": "A heavier bullet that is steadier in the wind and spoils less meat."},
	"22m-40": {"name": "40 grain hollow point", "bore": "22wmr", "speed": 572.0, "reach": 110.0, "noise": 80.0, "sound": "rifle_mag", "for": "The standard .22 magnum load."},
	"22m-30": {"name": "30 grain V-Max", "bore": "22wmr", "speed": 671.0, "reach": 118.0, "noise": 84.0, "tol": 0.96, "sound": "rifle_mag", "for": "Lighter and faster."},
	"h-35": {"name": "35 grain V-Max", "bore": "hornet", "speed": 945.0, "reach": 170.0, "noise": 130.0, "sound": "rifle_hornet", "for": "Extremely fast. Good to 170 metres."},
	"h-45": {"name": "45 grain soft point", "bore": "hornet", "speed": 820.0, "reach": 160.0, "noise": 135.0, "tol": 1.04, "sound": "rifle_hornet", "for": "Heavier, with a bigger thump."},
	"p-16": {"name": "16 grain round nose pellet", "bore": "22air", "speed": 174.0, "reach": 38.0, "noise": 12.0, "sound": "rifle_air", "for": "The accurate all-round pellet. Inside 38 metres."},
	"p-18": {"name": "18 grain heavy pellet", "bore": "22air", "speed": 164.0, "reach": 42.0, "noise": 12.0, "tol": 0.94, "sound": "rifle_air", "for": "Slower, but keeps its punch a little further."},
}

static func fits(rifle: int, id: String) -> bool:
	return LOADS.has(id) and LOADS[id]["bore"] == LIST[rifle]["bore"]

static func loads_for(rifle: int) -> Array:
	return LOADS.keys().filter(func(id): return fits(rifle, id))
