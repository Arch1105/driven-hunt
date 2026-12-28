class_name DeerRifles
## Real stalking rifles and what they fire. Laid out like Rifles.
## power: how big a deer it can be trusted on at full range. quiet: fitted with a sound moderator.
## noise: how far away, in metres, the shot sends deer running.

const LIST := [
	{"name": "Sako 85, .308, with a sound moderator", "bore": "308", "type": "bolt", "shots": 5, "quiet": true, "about": "Bolt action, five shots. The all-round stalking rifle. Enough for any deer, and the moderator keeps it quieter, but it makes the rifle longer and slower to move.",
		"tol": 1.0, "swing": 0.95, "kick": 1.3, "wait": 1.2, "reload": 3.3, "action": "rifle_bolt", "load": "308-150", "sounds": "dq_308"},
	{"name": "Tikka T3x Lite, .243, with a sound moderator", "bore": "243", "type": "bolt", "shots": 3, "quiet": true, "about": "Bolt action, only three shots. Light, quick and gentle, with the least noise of any. Perfect for roe and muntjac, but you must be close for a red stag.",
		"tol": 1.06, "swing": 1.15, "kick": 0.7, "wait": 1.05, "reload": 2.9, "action": "bolt_tikka", "load": "243-100", "sounds": "dq_243"},
	{"name": "Bergara B14, 6.5 Creedmoor, with a sound moderator", "bore": "65", "type": "bolt", "shots": 4, "quiet": true, "about": "Bolt action, four shots. A heavy barrel and very accurate at long range. Slow to swing, so it is for deer standing still.",
		"tol": 1.2, "swing": 0.78, "kick": 0.9, "wait": 1.25, "reload": 3.4, "action": "bolt_match", "load": "65-140", "sounds": "dq_creed"},
	{"name": "Blaser R8, .270 Winchester", "bore": "270", "type": "bolt", "shots": 4, "quiet": false, "about": "Straight pull bolt, four shots. The quickest second shot of any bolt action, and it shoots very flat. Loud.",
		"tol": 1.05, "swing": 1.0, "kick": 1.6, "wait": 0.7, "reload": 3.0, "action": "bolt_tikka", "load": "270-130", "sounds": "ds_270"},
	{"name": "Rigby Highland Stalker, .275", "bore": "275", "type": "bolt", "shots": 5, "quiet": false, "about": "Bolt action, five shots. A slim classic hill rifle that is lovely to carry and quick to the shoulder, with a mild kick. Not for the longest shots.",
		"tol": 1.0, "swing": 1.18, "kick": 1.1, "wait": 1.15, "reload": 3.2, "action": "rifle_bolt", "load": "275-140", "sounds": "ds_243"},
	{"name": "Winchester Model 70, .30-06", "bore": "3006", "type": "bolt", "shots": 5, "quiet": false, "about": "Bolt action, five shots. Hits hard on the biggest stags, near or far, with a solid kick and a big boom.",
		"tol": 1.0, "swing": 0.92, "kick": 2.0, "wait": 1.2, "reload": 3.4, "action": "rifle_bolt", "load": "3006-165", "sounds": "ds_3006"},
	{"name": "Browning BAR, .308 semi-automatic", "bore": "308", "type": "semi", "shots": 4, "quiet": false, "about": "Semi-automatic, four shots as fast as you can aim. Good for deer on the move. Less accurate and heavy.",
		"tol": 0.88, "swing": 0.95, "kick": 1.2, "wait": 0.35, "reload": 3.4, "action": "auto_cycle", "load": "308-150", "sounds": "ds_semi"},
	{"name": "Winchester 94, .30-30 lever action", "bore": "3030", "type": "lever", "shots": 6, "quiet": false, "about": "Lever action, six shots, loaded one at a time. Short, light and very quick between trees. Only for close deer.",
		"tol": 0.92, "swing": 1.3, "kick": 1.1, "wait": 0.65, "action": "rifle_lever", "load": "3030-150", "sounds": "ds_3030"},
	{"name": "Marlin 1895, .45-70 lever action", "bore": "4570", "type": "lever", "shots": 4, "quiet": false, "about": "Lever action, four shots, loaded one at a time. A huge slow bullet that stops the biggest stag in its tracks, but only close in, with a heavy kick.",
		"tol": 0.92, "swing": 1.1, "kick": 2.8, "wait": 0.8, "action": "lever_big", "load": "4570-300", "sounds": "ds_4570"},
	{"name": "Remington 700, 7mm magnum", "bore": "7mm", "type": "bolt", "shots": 3, "quiet": false, "about": "Bolt action, three shots. Fast, flat and long reaching, for shots right across a glen. Loud, with a sharp kick.",
		"tol": 1.1, "swing": 0.85, "kick": 2.3, "wait": 1.25, "reload": 3.3, "action": "rifle_bolt", "load": "7mm-140", "sounds": "ds_7mm"},
	{"name": "Weatherby Mark 5, .300 magnum", "bore": "300", "type": "bolt", "shots": 3, "quiet": false, "about": "Bolt action, three shots. The longest reach and the most power of all, and by far the loudest. One shot will move every deer for half a mile.",
		"tol": 1.12, "swing": 0.8, "kick": 3.0, "wait": 1.3, "reload": 3.5, "action": "bolt_match", "load": "300-180", "sounds": "ds_magnum"},
	{"name": "CZ 550, .375 Holland and Holland magnum", "bore": "375", "type": "bolt", "shots": 4, "quiet": false, "about": "Bolt action, four shots. A big game rifle. It will drop a bull moose or elk where it stands, and little runs far after being hit. Heavy, slow to move, with a tremendous kick.",
		"tol": 0.98, "swing": 0.75, "kick": 3.4, "wait": 1.3, "reload": 3.6, "action": "rifle_bolt", "load": "375-270", "sounds": "ds_308"},
	{"name": "Rigby Big Game, .416", "bore": "416", "type": "bolt", "shots": 4, "quiet": false, "about": "Bolt action, four shots. A true big game rifle for Africa. Stops a buffalo, and with solid bullets it will take an elephant. Heavy, with a huge kick.",
		"tol": 0.98, "swing": 0.72, "kick": 3.9, "wait": 1.35, "reload": 3.7, "action": "rifle_bolt", "load": "416-400", "sounds": "ds_416"},
	{"name": "Winchester Model 70, .458 magnum", "bore": "458", "type": "bolt", "shots": 3, "quiet": false, "about": "Bolt action, three shots. Made for elephant, rhino and hippo at close range. Not for long shots.",
		"tol": 0.94, "swing": 0.72, "kick": 4.3, "wait": 1.35, "reload": 3.6, "action": "rifle_bolt", "load": "458-500s", "sounds": "ds_458"},
	{"name": "Holland and Holland double rifle, .470 Nitro Express", "bore": "470", "type": "double", "shots": 2, "quiet": false, "about": "Two barrels and two shots, as quick as you can press. The best rifle in the world for stopping a charge, with the most power of all. Close range only, and slow to reload.",
		"tol": 0.95, "swing": 0.95, "kick": 4.6, "wait": 0.32, "reload": 3.4, "action": "", "load": "470-500", "sounds": "ds_470"},
]

const LOADS := {
	"243-100": {"name": "100 grain soft point", "bore": "243", "speed": 900.0, "reach": 200.0, "power": 0.85, "noise": 230.0, "for": "The usual .243 deer bullet."},
	"243-80": {"name": "80 grain copper", "bore": "243", "speed": 1010.0, "reach": 210.0, "power": 0.75, "noise": 230.0, "tol": 1.05, "for": "Lighter, faster and flatter. Best kept for roe and muntjac."},
	"65-140": {"name": "140 grain soft point", "bore": "65", "speed": 825.0, "reach": 280.0, "power": 1.1, "noise": 250.0, "for": "Steady in the wind and good a long way out."},
	"65-120": {"name": "120 grain polymer tip", "bore": "65", "speed": 900.0, "reach": 265.0, "power": 1.0, "noise": 250.0, "tol": 1.03, "for": "Faster, with a little less punch."},
	"270-130": {"name": "130 grain soft point", "bore": "270", "speed": 930.0, "reach": 270.0, "power": 1.2, "noise": 300.0, "for": "Fast and flat. The classic .270 load."},
	"270-150": {"name": "150 grain bonded", "bore": "270", "speed": 870.0, "reach": 255.0, "power": 1.35, "noise": 300.0, "for": "Heavier, for big stags."},
	"275-140": {"name": "140 grain soft point", "bore": "275", "speed": 810.0, "reach": 215.0, "power": 1.15, "noise": 270.0, "for": "The old stalker's favourite."},
	"308-150": {"name": "150 grain soft point", "bore": "308", "speed": 860.0, "reach": 240.0, "power": 1.25, "noise": 285.0, "for": "The all-round choice for any deer."},
	"308-180": {"name": "180 grain soft point", "bore": "308", "speed": 780.0, "reach": 220.0, "power": 1.45, "noise": 285.0, "for": "Heavier and slower, for red stags."},
	"3006-165": {"name": "165 grain soft point", "bore": "3006", "speed": 855.0, "reach": 260.0, "power": 1.45, "noise": 320.0, "for": "Powerful at any sensible range."},
	"3006-220": {"name": "220 grain round nose", "bore": "3006", "speed": 735.0, "reach": 200.0, "power": 1.8, "noise": 320.0, "for": "Very heavy, for big stags at closer range."},
	"3030-150": {"name": "150 grain flat nose", "bore": "3030", "speed": 725.0, "reach": 125.0, "power": 1.0, "noise": 255.0, "for": "Good to 125 metres."},
	"3030-170": {"name": "170 grain flat nose", "bore": "3030", "speed": 670.0, "reach": 112.0, "power": 1.15, "noise": 255.0, "for": "Heavier, for closer work."},
	"4570-300": {"name": "300 grain hollow point", "bore": "4570", "speed": 560.0, "reach": 120.0, "power": 2.0, "noise": 310.0, "for": "Enormous stopping power, inside 120 metres."},
	"4570-405": {"name": "405 grain flat nose", "bore": "4570", "speed": 400.0, "reach": 95.0, "power": 2.4, "noise": 290.0, "for": "The original load. Very slow, so moving deer need plenty of lead."},
	"7mm-140": {"name": "140 grain polymer tip", "bore": "7mm", "speed": 975.0, "reach": 310.0, "power": 1.4, "noise": 350.0, "for": "Very fast and very flat."},
	"7mm-160": {"name": "160 grain bonded", "bore": "7mm", "speed": 900.0, "reach": 295.0, "power": 1.6, "noise": 350.0, "for": "Heavier, for stags at long range."},
	"300-150": {"name": "150 grain copper", "bore": "300", "speed": 1010.0, "reach": 325.0, "power": 1.6, "noise": 400.0, "tol": 0.97, "for": "The flattest shooting deer load of all."},
	"300-180": {"name": "180 grain soft point", "bore": "300", "speed": 915.0, "reach": 320.0, "power": 1.9, "noise": 400.0, "for": "Steady, and with power to spare."},
	"375-270": {"name": "270 grain soft point", "bore": "375", "speed": 820.0, "reach": 245.0, "power": 2.7, "noise": 390.0, "for": "Flatter, for elk and moose across open ground."},
	"375-300": {"name": "300 grain round nose", "bore": "375", "speed": 760.0, "reach": 205.0, "power": 3.1, "noise": 390.0, "for": "Heavy, for the biggest bulls at closer range."},
	"375-300s": {"name": "300 grain solid", "bore": "375", "speed": 760.0, "reach": 195.0, "power": 3.1, "noise": 390.0, "solid": true, "for": "Goes deep. Only for elephant, rhino and hippo. It slips straight through anything smaller."},
	"416-400": {"name": "400 grain soft point", "bore": "416", "speed": 725.0, "reach": 190.0, "power": 3.6, "noise": 410.0, "for": "For buffalo, lion and eland."},
	"416-400s": {"name": "400 grain solid", "bore": "416", "speed": 725.0, "reach": 180.0, "power": 3.6, "noise": 410.0, "solid": true, "for": "Goes deep, for elephant, rhino and hippo."},
	"458-500": {"name": "500 grain soft point", "bore": "458", "speed": 640.0, "reach": 155.0, "power": 4.0, "noise": 420.0, "for": "For buffalo and lion close in."},
	"458-500s": {"name": "500 grain solid", "bore": "458", "speed": 640.0, "reach": 150.0, "power": 4.0, "noise": 420.0, "solid": true, "for": "The elephant load."},
	"470-500": {"name": "500 grain soft point", "bore": "470", "speed": 655.0, "reach": 135.0, "power": 4.2, "noise": 430.0, "for": "Stops a charging lion or buffalo in its tracks."},
	"470-500s": {"name": "500 grain solid", "bore": "470", "speed": 655.0, "reach": 130.0, "power": 4.2, "noise": 430.0, "solid": true, "for": "For elephant, rhino and hippo."},
}

static func fits(rifle: int, id: String) -> bool:
	return LOADS.has(id) and LOADS[id]["bore"] == LIST[rifle]["bore"]

static func loads_for(rifle: int) -> Array:
	return LOADS.keys().filter(func(id): return fits(rifle, id))

static func sound(rifle: int, _id: String) -> String:
	return LIST[rifle]["sounds"]

static func noise(rifle: int, id: String) -> float:
	return LOADS[id]["noise"] * (0.6 if LIST[rifle]["quiet"] else 1.0)
