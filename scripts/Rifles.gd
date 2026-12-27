class_name Rifles
## Real rabbit rifles and what they fire.
## tol: how steady it is to hold on the mark. swing: how quickly it handles. wait: time to work the action.
## load speeds are metres a second at the muzzle. reach: how far it can be trusted on a rabbit, in metres.
## sounds: the shot with quiet ammunition, and with loud.
## noise: how far away, in metres, the shot badly upsets other rabbits.

const LIST := [
	{"name": "CZ 457, .22 long rifle", "bore": "22lr", "type": "bolt", "shots": 5, "about": "Bolt action with a sound moderator, five shots. The classic quiet rabbit rifle.",
		"tol": 1.0, "swing": 1.0, "kick": 0.15, "wait": 1.0, "reload": 3.0, "action": "rifle_bolt", "load": "22-sub", "sounds": ["rifle_quiet", "rifle_22"]},
	{"name": "Ruger 10/22, .22 long rifle", "bore": "22lr", "type": "semi", "shots": 10, "about": "Semi-automatic with a sound moderator, ten shots. Quick follow-up shots at running rabbits, but a little less accurate.",
		"tol": 0.88, "swing": 1.1, "kick": 0.15, "wait": 0.22, "reload": 3.0, "action": "auto_cycle", "load": "22-sub", "sounds": ["rq_1022", "rl_1022"]},
	{"name": "Browning BL-22, .22 long rifle", "bore": "22lr", "type": "lever", "shots": 15, "about": "Lever action, fifteen shots in a tube under the barrel, loaded one at a time. No moderator, so it is louder.",
		"tol": 0.92, "swing": 1.15, "kick": 0.2, "wait": 0.6, "action": "rifle_lever", "loud": true, "load": "22-hv", "sounds": ["rq_bl22", "rl_bl22"]},
	{"name": "CZ 457, .17 HMR", "bore": "17hmr", "type": "bolt", "shots": 5, "about": "Bolt action, five shots. Very fast and flat, for longer shots. A sharp crack that rabbits notice.",
		"tol": 1.05, "swing": 0.95, "kick": 0.2, "wait": 1.0, "reload": 3.0, "action": "rifle_bolt", "load": "17-17", "sounds": ["rifle_hmr", "rifle_hmr"]},
	{"name": "Ruger American Rimfire, .22 magnum", "bore": "22wmr", "type": "bolt", "shots": 9, "about": "Bolt action, nine shots. Hits harder than an ordinary .22, and is louder.",
		"tol": 0.96, "swing": 0.97, "kick": 0.35, "wait": 1.05, "reload": 3.2, "action": "rifle_bolt", "load": "22m-40", "sounds": ["rifle_mag", "rifle_mag"]},
	{"name": "CZ 527, .22 Hornet", "bore": "hornet", "type": "bolt", "shots": 5, "about": "Bolt action, five shots. The longest reach, and by far the loudest. One shot can clear the field.",
		"tol": 1.05, "swing": 0.88, "kick": 0.7, "wait": 1.2, "reload": 3.4, "action": "rifle_bolt", "load": "h-35", "sounds": ["rifle_hornet", "rifle_hornet"]},
	{"name": "Air Arms S510, .22 air rifle", "bore": "22air", "type": "bolt", "shots": 10, "about": "Pre-charged air rifle, ten shots. Almost silent, but only for close rabbits, so you must stalk in.",
		"tol": 1.0, "swing": 1.05, "kick": 0.05, "wait": 0.9, "reload": 3.2, "action": "rifle_side", "load": "p-16", "sounds": ["rifle_air", "rifle_air"]},
	{"name": "Anschutz 1710, .22 long rifle", "bore": "22lr", "type": "bolt", "shots": 5, "about": "Bolt action with a sound moderator, five shots. A heavy match rifle, the most accurate of all, but slow to move. For rabbits sitting still.",
		"tol": 1.25, "swing": 0.8, "kick": 0.1, "wait": 1.1, "reload": 3.0, "action": "bolt_match", "load": "22-sub", "sounds": ["rq_anschutz", "rl_anschutz"]},
	{"name": "Rossi Gallery pump, .22 long rifle", "bore": "22lr", "type": "pump", "shots": 13, "about": "Pump action fairground rifle, thirteen shots, loaded one at a time. Very light and quick on running rabbits, but not very accurate, and loud.",
		"tol": 0.93, "swing": 1.28, "kick": 0.2, "wait": 0.42, "action": "pump_small", "loud": true, "load": "22-hv", "sounds": ["rq_gallery", "rl_gallery"]},
	{"name": "Savage A17, .17 HMR", "bore": "17hmr", "type": "semi", "shots": 10, "about": "Semi-automatic, ten shots. Fast bullets and fast follow-up shots together. A little less accurate than a bolt action, and every shot is noisy.",
		"tol": 0.93, "swing": 0.95, "kick": 0.25, "wait": 0.25, "reload": 3.1, "action": "auto_cycle", "load": "17-17", "sounds": ["rl_a17", "rl_a17"]},
	{"name": "Tikka T1x, .17 HMR", "bore": "17hmr", "type": "bolt", "shots": 10, "about": "Bolt action, ten shots. Very accurate at long range with a smooth, quick bolt. Heavier to swing.",
		"tol": 1.14, "swing": 0.88, "kick": 0.18, "wait": 0.85, "reload": 3.0, "action": "bolt_tikka", "load": "17-17", "sounds": ["rl_t1x", "rl_t1x"]},
	{"name": "Henry Golden Boy, .22 magnum", "bore": "22wmr", "type": "lever", "shots": 12, "about": "Lever action with a brass receiver, twelve shots, loaded one at a time. Lots of powerful shots, but loud and less accurate.",
		"tol": 0.93, "swing": 1.0, "kick": 0.35, "wait": 0.62, "action": "rifle_lever", "loud": true, "load": "22m-40", "sounds": ["rl_henry", "rl_henry"]},
	{"name": "Tikka T3x, .223", "bore": "223", "type": "bolt", "shots": 4, "about": "Bolt action, four shots. A fox rifle. It reaches right across the ground and the bullet arrives almost at once, but it kicks, and the noise keeps everything underground for a long time.",
		"tol": 1.12, "swing": 0.8, "kick": 1.1, "wait": 1.2, "reload": 3.3, "action": "bolt_tikka", "load": "223-55", "sounds": ["rl_223", "rl_223"]},
	{"name": "Weihrauch HW100, .177 air rifle", "bore": "177air", "type": "bolt", "shots": 14, "about": "Pre-charged air rifle, fourteen shots. Flatter and faster than a .22 air rifle and very accurate. Almost silent, but only for close rabbits.",
		"tol": 1.12, "swing": 1.0, "kick": 0.03, "wait": 0.85, "reload": 3.2, "action": "rifle_side", "load": "p-8", "sounds": ["ra_hw100", "ra_hw100"]},
	{"name": "BSA R10, .25 high power air rifle", "bore": "25air", "type": "bolt", "shots": 8, "about": "High power air rifle, eight shots. Reaches as far as a quiet .22 and is still very quiet, but the big pellet is slow, so running rabbits need more lead.",
		"tol": 0.98, "swing": 0.92, "kick": 0.1, "wait": 1.0, "reload": 3.4, "action": "rifle_side", "load": "p-25", "sounds": ["ra_r10", "ra_r10"]},
]

const LOADS := {
	"22-sub": {"name": "40 grain subsonic hollow point", "bore": "22lr", "speed": 320.0, "reach": 60.0, "noise": 24.0, "quiet": true, "for": "Slower than sound, so there is no crack. The quiet choice, best inside 60 metres."},
	"22-hv": {"name": "36 grain high velocity hollow point", "bore": "22lr", "speed": 384.0, "reach": 75.0, "noise": 55.0, "quiet": false, "for": "Faster and flatter, but it cracks. Good to 75 metres."},
	"22-hyper": {"name": "32 grain hyper velocity", "bore": "22lr", "speed": 500.0, "reach": 82.0, "noise": 60.0, "tol": 0.9, "quiet": false, "for": "The fastest .22. Less lead needed on a running rabbit, but not as accurate."},
	"17-17": {"name": "17 grain V-Max", "bore": "17hmr", "speed": 777.0, "reach": 125.0, "noise": 70.0, "quiet": false, "for": "Very fast. Needs hardly any lead. Good to 125 metres."},
	"17-20": {"name": "20 grain hollow point", "bore": "17hmr", "speed": 724.0, "reach": 115.0, "noise": 70.0, "tol": 1.05, "quiet": false, "for": "A heavier bullet that is steadier in the wind and spoils less meat."},
	"22m-40": {"name": "40 grain hollow point", "bore": "22wmr", "speed": 572.0, "reach": 110.0, "noise": 80.0, "quiet": false, "for": "The standard .22 magnum load."},
	"22m-30": {"name": "30 grain V-Max", "bore": "22wmr", "speed": 671.0, "reach": 118.0, "noise": 84.0, "tol": 0.96, "quiet": false, "for": "Lighter and faster."},
	"h-35": {"name": "35 grain V-Max", "bore": "hornet", "speed": 945.0, "reach": 170.0, "noise": 130.0, "quiet": false, "for": "Extremely fast. Good to 170 metres."},
	"h-45": {"name": "45 grain soft point", "bore": "hornet", "speed": 820.0, "reach": 160.0, "noise": 135.0, "tol": 1.04, "quiet": false, "for": "Heavier, with a bigger thump."},
	"223-40": {"name": "40 grain V-Max", "bore": "223", "speed": 1110.0, "reach": 215.0, "noise": 155.0, "tol": 0.97, "quiet": false, "for": "The fastest bullet in the game. Hardly any lead at all."},
	"223-55": {"name": "55 grain soft point", "bore": "223", "speed": 985.0, "reach": 225.0, "noise": 160.0, "quiet": false, "for": "Heavier, steadier and longest reaching."},
	"p-8": {"name": "8 grain pellet", "bore": "177air", "speed": 240.0, "reach": 40.0, "noise": 11.0, "quiet": true, "for": "Fast and flat, inside 40 metres."},
	"p-10": {"name": "10 grain heavy pellet", "bore": "177air", "speed": 217.0, "reach": 44.0, "noise": 11.0, "tol": 0.95, "quiet": true, "for": "A little slower, and carries further."},
	"p-25": {"name": "25 grain pellet", "bore": "25air", "speed": 270.0, "reach": 60.0, "noise": 18.0, "quiet": true, "for": "The accurate all-round choice, inside 60 metres."},
	"p-34": {"name": "34 grain heavy pellet", "bore": "25air", "speed": 235.0, "reach": 68.0, "noise": 19.0, "tol": 0.94, "quiet": true, "for": "Slower and heavier, for the longest air rifle shots."},
	"p-16": {"name": "16 grain round nose pellet", "bore": "22air", "speed": 174.0, "reach": 38.0, "noise": 12.0, "quiet": true, "for": "The accurate all-round pellet. Inside 38 metres."},
	"p-18": {"name": "18 grain heavy pellet", "bore": "22air", "speed": 164.0, "reach": 42.0, "noise": 12.0, "tol": 0.94, "quiet": true, "for": "Slower, but keeps its punch a little further."},
}

static func fits(rifle: int, id: String) -> bool:
	return LOADS.has(id) and LOADS[id]["bore"] == LIST[rifle]["bore"]

static func loads_for(rifle: int) -> Array:
	return LOADS.keys().filter(func(id): return fits(rifle, id))

## What a shot sounds like with this rifle and ammunition.
static func sound(rifle: int, id: String) -> String:
	return LIST[rifle]["sounds"][0 if LOADS[id]["quiet"] else 1]

## How far away the shot upsets rabbits.
static func noise(rifle: int, id: String) -> float:
	return LOADS[id]["noise"] * (1.35 if LIST[rifle].get("loud", false) else 1.0)
