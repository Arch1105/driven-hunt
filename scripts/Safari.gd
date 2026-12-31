class_name Safari
extends Deer
## Big game on one huge African map, six kilometres across, with fifteen kinds of country on it. Everything from
## deer stalking works here too: tracks, blood, calls, weights and records. The map is always the same, so it can
## be learned. Only the animals near a player are awake; the rest wait until somebody comes their way.
## Dangerous animals may charge. An ATV from the store makes the distances shorter, and burns petrol.

const LANDS := [
	{"name": "savanna", "about": "Wide golden grass with a few flat topped trees. You can see a very long way.", "ground": "grass", "feet": "soft", "sight": 230.0, "trees": 0.05, "hills": 1.5, "ride": 1.0, "loud": 0.9,
		"cover": "termite mound", "water": "waterhole", "lapping": true, "waters": 4, "licks": 4, "sound": ["amb_af_savanna"], "life": [["guineafowl", 3], ["ringdove", 4], ["korhaan", 2], ["blacksmith", 3], ["groundhornbill", 2], ["spurfowl", 2]],
		"crowd": 13.4, "herds": {"elephant": 3, "lion": 3, "zebra": 4, "wildebeest": 5, "giraffe": 3, "impala": 3, "buffalo": 3, "cheetah": 2, "hartebeest": 2, "eland": 2, "hyena": 2, "ostrich": 2, "warthog": 2, "rhino": 1, "jackal": 2}},
	{"name": "Sahara desert", "about": "High dunes of soft sand and nothing but wind. The dunes hide you, and hide the animals.", "ground": "sand", "feet": "soft", "sight": 250.0, "trees": 0.0, "hills": 8.0, "ride": 0.8, "loud": 0.55,
		"cover": "dune crest", "water": "desert well", "waters": 1, "licks": 2, "sound": ["amb_af_sahara"], "life": [["camel", 3], ["laughdove", 1], ["korhaan", 1]],
		"crowd": 5.4, "herds": {"oryx": 5, "springbok": 3, "ostrich": 3, "hyena": 2, "lion": 1, "cheetah": 1, "addax": 3}},
	{"name": "oasis", "about": "Palm trees and cool water in the middle of the desert. Everything thirsty comes here.", "ground": "sand", "feet": "soft", "sight": 130.0, "trees": 0.2, "hills": 2.0, "ride": 0.8, "loud": 0.6,
		"cover": "date palms", "water": "oasis pool", "lapping": true, "waters": 2, "licks": 0, "sound": ["amb_af_oasis"], "life": [["laughdove", 5], ["hoopoe", 4], ["camel", 3], ["egoose", 2]],
		"crowd": 33.0, "herds": {"oryx": 1, "springbok": 1, "leopard": 1, "lion": 1}},
	{"name": "rocky mountains", "about": "Steep loose stones and cliffs. Noisy walking, slow driving, and ridges to hide behind.", "ground": "gravel", "feet": "stone", "sight": 220.0, "trees": 0.03, "hills": 17.0, "ride": 0.5, "loud": 1.35,
		"cover": "boulders", "water": "mountain spring", "waters": 2, "licks": 2, "sound": ["amb_af_rocks"], "life": [["ringdove", 3], ["robinchat", 2], ["spurfowl", 2], ["hyrax", 1]],
		"crowd": 7.5, "herds": {"kudu": 3, "leopard": 3, "eland": 2, "hyena": 1, "buffalo": 1, "aoudad": 3, "klipspringer": 3, "baboon": 2}},
	{"name": "salt lake", "about": "A shining white lake with thousands of flamingos, and flat open shores with little to hide behind.", "ground": "mud", "feet": "soft", "sight": 250.0, "trees": 0.0, "hills": 0.3, "ride": 0.85, "loud": 0.8,
		"cover": "salt bushes", "water": "lake shore", "lapping": true, "waters": 4, "licks": 0, "sound": ["amb_af_salt"], "life": [["egoose", 4], ["blacksmith", 4], ["fisheagle", 2]],
		"crowd": 8.5, "herds": {"springbok": 3, "wildebeest": 2, "zebra": 2, "hippo": 2, "oryx": 1, "jackal": 1}},
	{"name": "acacia bush", "about": "Thick thorn bushes, where you may meet a rhino at close range.", "ground": "dirt", "feet": "soft", "sight": 115.0, "trees": 0.26, "hills": 3.0, "ride": 0.75, "loud": 0.95,
		"cover": "thorn bush", "water": "waterhole", "lapping": true, "waters": 3, "licks": 3, "sound": ["amb_af_bush"], "life": [["goaway", 4], ["barbet", 3], ["woodpecker", 1], ["spurfowl", 3], ["cuckoo", 3], ["owlet", 1], ["vervet", 1]],
		"crowd": 9.8, "herds": {"rhino": 4, "elephant": 2, "kudu": 3, "impala": 3, "giraffe": 2, "leopard": 2, "warthog": 2, "lion": 2, "buffalo": 1}},
	{"name": "rainforest", "about": "Huge dark trees full of birds and monkeys. You cannot see far, and dead leaves crackle underfoot.", "ground": "leaves", "feet": "wood", "sight": 70.0, "trees": 0.36, "hills": 4.5, "ride": 0.5, "loud": 1.1,
		"cover": "giant ferns", "water": "forest river", "waters": 4, "licks": 2, "sound": ["amb_af_forest"], "life": [["turaco", 4], ["trumpethornbill", 4], ["vervet", 3], ["coucal", 3], ["barbet", 2], ["robinchat", 2]],
		"crowd": 7.9, "herds": {"elephant": 3, "bongo": 4, "bushbuck": 3, "leopard": 2, "buffalo": 2, "okapi": 2, "duiker": 3, "redhog": 3}},
	{"name": "river delta", "about": "Reeds, mud and slow water, full of hippos and crocodiles. Take care near the edge.", "ground": "mud", "feet": "soft", "sight": 120.0, "trees": 0.14, "hills": 0.5, "ride": 0.6, "loud": 1.0,
		"cover": "papyrus reeds", "water": "river bank", "waters": 7, "licks": 0, "sound": ["amb_af_delta"], "life": [["fisheagle", 5], ["egoose", 3], ["hadeda", 4], ["blacksmith", 3], ["coucal", 2]],
		"crowd": 14.2, "herds": {"hippo": 5, "crocodile": 5, "buffalo": 2, "waterbuck": 3, "elephant": 2, "lion": 1, "lechwe": 2}},
	{"name": "green pastures", "about": "Rolling hills of short green grass, quiet to walk on, with big herds grazing.", "ground": "grass", "feet": "soft", "sight": 200.0, "trees": 0.06, "hills": 6.0, "ride": 1.0, "loud": 0.7,
		"cover": "tall grass", "water": "stream", "waters": 3, "licks": 3, "sound": ["amb_af_pasture"], "life": [["hadeda", 3], ["ringdove", 3], ["guineafowl", 3], ["cuckoo", 2], ["robinchat", 2]],
		"crowd": 6.1, "herds": {"eland": 3, "buffalo": 3, "hartebeest": 2, "zebra": 2, "waterbuck": 2, "impala": 2, "lion": 1, "rhino": 1, "warthog": 1, "jackal": 1}},
	{"name": "Ethiopian highlands", "about": "Cold, high moorland of heather and long grass above the cliffs, with mountain nyala. Hyraxes scream from the trees.", "ground": "grass", "feet": "soft", "sight": 170.0, "trees": 0.1, "hills": 13.0, "ride": 0.65, "loud": 0.8,
		"cover": "giant heather", "water": "mountain stream", "waters": 4, "licks": 3, "sound": ["amb_af_highland"], "life": [["hyrax", 3], ["raven", 3], ["robinchat", 2], ["ringdove", 2], ["turaco", 1]],
		"crowd": 7.0, "herds": {"mountainnyala": 5, "klipspringer": 3, "baboon": 3, "bushbuck": 2, "leopard": 2, "jackal": 1, "eland": 1, "warthog": 1}},
	{"name": "dry thornland", "about": "Red earth, grey thorn trees and very little water. Gerenuk stand on their back legs to feed, and tiny dik-dik hide everywhere.", "ground": "dirt", "feet": "soft", "sight": 140.0, "trees": 0.18, "hills": 2.0, "ride": 0.8, "loud": 0.95,
		"cover": "thorn bush", "water": "muddy waterhole", "lapping": true, "waters": 3, "licks": 3, "sound": ["amb_af_thorn"], "life": [["goaway", 3], ["guineafowl", 3], ["hoopoe", 2], ["laughdove", 2], ["spurfowl", 2], ["woodpecker", 1]],
		"crowd": 8.5, "herds": {"gerenuk": 4, "lesserkudu": 4, "dikdik": 5, "wilddog": 1, "caracal": 2, "jackal": 2, "giraffe": 1, "elephant": 1, "oryx": 1, "cheetah": 1, "warthog": 1, "leopard": 1}},
	{"name": "great plains", "about": "Short grass as far as you can see, with gazelles, topi and big herds on the move, and cheetahs and wild dogs behind them.", "ground": "grass", "feet": "soft", "sight": 250.0, "trees": 0.01, "hills": 2.5, "ride": 1.0, "loud": 0.8,
		"cover": "rocky outcrop", "water": "waterhole", "lapping": true, "waters": 6, "licks": 4, "sound": ["amb_af_plains"], "life": [["blacksmith", 3], ["korhaan", 3], ["guineafowl", 2], ["groundhornbill", 2], ["ringdove", 2]],
		"crowd": 11.0, "herds": {"gazelle": 6, "topi": 5, "blackwildebeest": 4, "wildebeest": 3, "zebra": 3, "cheetah": 3, "lion": 2, "hyena": 2, "jackal": 2, "ostrich": 2, "wilddog": 1, "giraffe": 1, "eland": 1}},
	{"name": "miombo woodland", "about": "Open woods with a floor of dry leaves, home of the sable and roan antelope, and packs of wild dogs.", "ground": "leaves", "feet": "wood", "sight": 115.0, "trees": 0.24, "hills": 3.0, "ride": 0.7, "loud": 1.1,
		"cover": "fallen tree", "water": "forest pool", "lapping": true, "waters": 4, "licks": 3, "sound": ["amb_af_miombo"], "life": [["barbet", 3], ["trumpethornbill", 3], ["cuckoo", 2], ["coucal", 2], ["goaway", 2], ["vervet", 1]],
		"crowd": 8.0, "herds": {"sable": 5, "roan": 4, "wilddog": 2, "baboon": 2, "kudu": 2, "hartebeest": 2, "elephant": 2, "warthog": 2, "waterbuck": 1, "buffalo": 1, "leopard": 1, "lion": 1}},
	{"name": "papyrus swamp", "about": "Deep mud, shallow water and tall papyrus. Sitatunga and lechwe live here, and hippos and crocodiles too.", "ground": "mud", "feet": "soft", "sight": 95.0, "trees": 0.2, "hills": 0.3, "ride": 0.5, "loud": 1.1,
		"cover": "papyrus reeds", "water": "swamp channel", "waters": 7, "licks": 0, "sound": ["amb_af_swamp"], "life": [["fisheagle", 4], ["egoose", 3], ["hadeda", 3], ["coucal", 3], ["blacksmith", 2]],
		"crowd": 11.0, "herds": {"sitatunga": 5, "lechwe": 6, "hippo": 3, "crocodile": 3, "buffalo": 2, "waterbuck": 2, "elephant": 1}},
	{"name": "Kalahari", "about": "Long red sand ridges with thin yellow grass between them. Brown hyenas, caracals and jackals hunt here.", "ground": "sand", "feet": "soft", "sight": 220.0, "trees": 0.03, "hills": 4.5, "ride": 0.8, "loud": 0.6,
		"cover": "camel thorn bush", "water": "salt pan pool", "waters": 3, "licks": 4, "sound": ["amb_af_kalahari"], "life": [["korhaan", 4], ["laughdove", 2], ["ringdove", 2], ["owlet", 1]],
		"crowd": 5.5, "herds": {"brownhyena": 4, "springbok": 4, "oryx": 3, "jackal": 3, "caracal": 3, "ostrich": 2, "hartebeest": 2, "lion": 1, "cheetah": 1, "eland": 1}},
]
## Which country is where: [land, east, south, size]. North is minus Z.
const SPOTS := [[0, 0, 100, 1.25], [0, 350, -450, 1.0], [0, -350, -350, 0.9], [1, -100, -1700, 1.3], [1, -1250, -1650, 1.1], [1, 700, -1350, 0.7], [2, -450, -1250, 0.42], [3, 1500, -1350, 1.15],
	[4, -1500, -700, 1.0], [5, 1450, -250, 1.1], [5, 1250, 500, 1.0], [6, -1400, 1500, 1.2], [6, -900, 1250, 0.8], [7, -1550, 450, 0.95], [7, -1050, 350, 0.7], [8, 200, 1450, 1.15], [8, 1200, 1500, 1.1]]
## The country round the outside, which came later. Nothing inside the first four kilometres was moved to make room.
const FAR_SPOTS := [[1, -300, -2650, 1.2], [1, 950, -2550, 0.9], [3, 2550, -1150, 0.7], [5, 2350, 450, 0.45], [6, -2450, 2450, 1.1], [6, -1200, 2650, 0.9], [8, 400, 2150, 0.4],
	[9, 2350, -2350, 1.2], [10, 2600, -150, 1.4], [11, 2450, 2300, 1.3], [11, 2600, 1250, 0.8], [12, 250, 2650, 1.1], [12, 1100, 2700, 0.8], [13, -2550, 450, 1.1], [13, -2500, 1300, 0.8], [14, -2400, -2300, 1.2], [14, -2550, -1000, 1.0]]
const PLACE := {"name": "African safari", "about": "", "seat": "lookout", "hills": 5.0}

## points here are centimetres of horn or tusk. thick: how much it needs a solid bullet. temper: how likely it is
## to charge, from how close, and how fast. meat eats other animals. wet lives in the water.
const GAME := {
	"elephant": {"name": "elephant", "many": "elephants", "male": "bull elephant", "female": "cow elephant", "group": [3, 7], "kg": [4000, 6600], "her_kg": [2400, 3500], "points": [90, 240], "her_points": [50, 140], "rack": "tusks", "tough": 4.0, "thick": 1.0, "chest": 2.2, "keen": 0.8, "temper": 0.45, "near": 65.0, "rush": 9.5, "heavy": 1.0,
		"voice": ["af_elephant", "af_elephant_rumble", "af_elephant_rumble"], "alarm": ["af_elephant", "af_elephant_roar"], "speaks": 0.7, "carry": 65.0, "fast": 0.85},
	"rhino": {"name": "rhinoceros", "many": "rhinos", "male": "bull rhino", "female": "cow rhino", "group": [1, 2], "kg": [1800, 2400], "her_kg": [1400, 1800], "points": [50, 130], "her_points": [45, 150], "rack": "horn", "tough": 3.4, "thick": 1.0, "chest": 1.2, "keen": 0.85, "temper": 0.6, "near": 60.0, "rush": 11.5, "heavy": 1.1,
		"voice": "af_rhino", "alarm": "af_rhino_snort", "speaks": 0.5, "carry": 30.0},
	"hippo": {"name": "hippo", "many": "hippos", "male": "bull hippo", "female": "cow hippo", "group": [2, 6], "kg": [1500, 3200], "her_kg": [1200, 1700], "points": [30, 60], "her_points": [18, 35], "rack": "tusks", "tough": 3.2, "thick": 1.0, "chest": 1.0, "keen": 0.8, "temper": 0.55, "near": 45.0, "rush": 8.5, "heavy": 1.1, "wet": true,
		"voice": "af_hippo", "alarm": "af_hippo_roar", "speaks": 0.8, "carry": 55.0, "fast": 0.75},
	"buffalo": {"name": "Cape buffalo", "male": "buffalo bull", "female": "buffalo cow", "group": [4, 9], "kg": [600, 900], "her_kg": [430, 620], "points": [70, 125], "her_points": [50, 85], "rack": "horns", "across": true, "tough": 2.8, "thick": 0.6, "chest": 1.15, "keen": 1.0, "temper": 0.5, "near": 65.0, "rush": 12.0,
		"voice": "af_buffalo", "alarm": "af_buffalo_snort", "speaks": 0.5, "carry": 36.0},
	"lion": {"name": "lion", "many": "lions", "male": "lion", "female": "lioness", "group": [2, 5], "kg": [150, 250], "her_kg": [110, 180], "points": [0, 0], "tough": 1.5, "chest": 0.8, "keen": 1.0, "temper": 0.55, "near": 60.0, "rush": 13.5, "meat": true, "soft": true,
		"voice": "af_lion", "alarm": "af_lion_growl", "speaks": 0.75, "carry": 70.0, "fast": 1.2},
	"leopard": {"name": "leopard", "many": "leopards", "male": "male leopard", "female": "female leopard", "group": [1, 1], "kg": [50, 90], "her_kg": [28, 60], "points": [0, 0], "tough": 0.85, "chest": 0.55, "keen": 1.3, "temper": 0.35, "near": 40.0, "rush": 14.0, "meat": true, "soft": true,
		"voice": "af_leopard", "alarm": "af_leopard_growl", "speaks": 0.5, "carry": 34.0, "fast": 1.2},
	"cheetah": {"name": "cheetah", "many": "cheetahs", "male": "male cheetah", "female": "female cheetah", "group": [1, 3], "kg": [40, 65], "her_kg": [34, 52], "points": [0, 0], "tough": 0.7, "chest": 0.65, "keen": 1.2, "meat": true, "soft": true,
		"voice": "af_cheetah_growl", "alarm": "af_cheetah_growl", "speaks": 0.25, "carry": 16.0, "fast": 2.0},
	"hyena": {"name": "spotted hyena", "many": "hyenas", "male": "male hyena", "female": "female hyena", "group": [2, 5], "kg": [42, 64], "her_kg": [46, 75], "points": [0, 0], "tough": 0.8, "chest": 0.6, "keen": 1.0, "meat": true, "soft": true,
		"voice": "af_hyena", "alarm": "af_hyena_bark", "speaks": 0.8, "carry": 55.0, "fast": 1.15},
	"crocodile": {"name": "crocodile", "many": "crocodiles", "male": "male crocodile", "female": "female crocodile", "group": [1, 3], "kg": [220, 750], "her_kg": [90, 240], "points": [320, 540], "her_points": [230, 330], "rack": "body", "tough": 1.7, "thick": 0.5, "chest": 0.25, "keen": 0.7, "temper": 0.6, "near": 18.0, "rush": 4.6, "wet": true, "soft": true, "meat": true,
		"voice": "af_croc", "alarm": "af_croc_hiss", "speaks": 0.35, "carry": 24.0, "fast": 0.6},
	"giraffe": {"name": "giraffe", "many": "giraffes", "male": "bull giraffe", "female": "cow giraffe", "group": [2, 5], "kg": [1000, 1650], "her_kg": [700, 1100], "points": [0, 0], "tough": 2.4, "chest": 2.3, "keen": 1.15, "heavy": 1.3,
		"voice": "deer_snort", "alarm": "deer_snort", "pitch": 0.75, "speaks": 0.1, "carry": 18.0, "fast": 1.25},
	"eland": {"name": "eland", "male": "eland bull", "female": "eland cow", "group": [3, 7], "kg": [500, 940], "her_kg": [340, 600], "points": [55, 100], "her_points": [55, 110], "rack": "horns", "tough": 2.0, "chest": 1.2, "keen": 1.1,
		"voice": "af_kudu_bark", "alarm": "af_kudu_bark", "pitch": 0.72, "speaks": 0.3, "carry": 26.0, "fast": 0.95},
	"kudu": {"name": "greater kudu", "male": "kudu bull", "female": "kudu cow", "group": [2, 5], "kg": [190, 315], "her_kg": [120, 215], "points": [95, 180], "rack": "horns", "tough": 1.35, "chest": 1.1, "keen": 1.25,
		"voice": "af_kudu_bark", "alarm": "af_kudu_bark", "pitch": 0.86, "speaks": 0.3, "carry": 32.0, "fast": 1.1},
	"bongo": {"name": "bongo", "male": "bongo bull", "female": "bongo cow", "group": [1, 4], "kg": [240, 405], "her_kg": [210, 255], "points": [60, 98], "her_points": [50, 80], "rack": "horns", "tough": 1.45, "chest": 0.95, "keen": 1.3,
		"voice": "af_kudu_bark", "alarm": "af_kudu_bark", "pitch": 0.78, "speaks": 0.3, "carry": 26.0},
	"oryx": {"name": "oryx", "male": "oryx bull", "female": "oryx cow", "group": [2, 6], "kg": [140, 210], "her_kg": [115, 185], "points": [80, 122], "her_points": [80, 128], "rack": "horns", "tough": 1.3, "chest": 0.9, "keen": 1.2,
		"voice": "deer_snort", "alarm": "deer_snort", "pitch": 0.82, "speaks": 0.25, "carry": 24.0, "fast": 1.2},
	"wildebeest": {"name": "wildebeest", "male": "wildebeest bull", "female": "wildebeest cow", "group": [5, 10], "kg": [165, 290], "her_kg": [140, 215], "points": [48, 85], "her_points": [35, 62], "rack": "horns", "across": true, "tough": 1.4, "chest": 0.95, "keen": 1.0,
		"voice": "af_wildebeest", "alarm": "deer_snort", "speaks": 0.8, "carry": 32.0, "fast": 1.25},
	"hartebeest": {"name": "hartebeest", "male": "hartebeest bull", "female": "hartebeest cow", "group": [3, 7], "kg": [120, 200], "her_kg": [100, 160], "points": [45, 72], "her_points": [38, 60], "rack": "horns", "tough": 1.2, "chest": 0.95, "keen": 1.15,
		"voice": "deer_snort", "alarm": "deer_snort", "pitch": 0.95, "speaks": 0.3, "carry": 22.0, "fast": 1.3},
	"waterbuck": {"name": "waterbuck", "male": "waterbuck bull", "female": "waterbuck cow", "group": [2, 6], "kg": [200, 290], "her_kg": [160, 215], "points": [55, 98], "rack": "horns", "tough": 1.4, "chest": 0.95, "keen": 1.05,
		"voice": "deer_snort", "alarm": "deer_snort", "pitch": 0.88, "speaks": 0.25, "carry": 22.0},
	"impala": {"name": "impala", "male": "impala ram", "female": "impala ewe", "group": [4, 9], "kg": [48, 76], "her_kg": [38, 53], "points": [48, 90], "rack": "horns", "tough": 0.7, "chest": 0.65, "keen": 1.2,
		"voice": "deer_fallow", "alarm": "deer_snort", "pitch": 1.08, "speaks": 0.6, "carry": 30.0, "fast": 1.3},
	"springbok": {"name": "springbok", "male": "springbok ram", "female": "springbok ewe", "group": [4, 9], "kg": [30, 48], "her_kg": [22, 37], "points": [30, 49], "her_points": [16, 30], "rack": "horns", "tough": 0.6, "chest": 0.55, "keen": 1.2,
		"voice": "af_springbok", "alarm": "deer_snort", "speaks": 0.55, "carry": 24.0, "fast": 1.45},
	"bushbuck": {"name": "bushbuck", "male": "bushbuck ram", "female": "bushbuck ewe", "group": [1, 2], "kg": [40, 78], "her_kg": [26, 44], "points": [25, 52], "rack": "horns", "tough": 0.65, "chest": 0.55, "keen": 1.3,
		"voice": "af_kudu_bark", "alarm": "af_kudu_bark", "speaks": 0.4, "carry": 28.0},
	"zebra": {"name": "zebra", "male": "zebra stallion", "female": "zebra mare", "group": [3, 7], "kg": [240, 350], "her_kg": [200, 300], "points": [0, 0], "tough": 1.4, "chest": 0.95, "keen": 1.1,
		"voice": "af_zebra", "alarm": "af_zebra", "speaks": 0.7, "carry": 42.0, "fast": 1.3},
	"warthog": {"name": "warthog", "many": "warthogs", "male": "warthog boar", "female": "warthog sow", "group": [1, 4], "kg": [60, 135], "her_kg": [45, 76], "points": [18, 50], "her_points": [10, 24], "rack": "tusks", "tough": 0.9, "chest": 0.42, "keen": 0.95,
		"voice": "af_warthog", "alarm": "af_warthog_squeal", "speaks": 0.6, "carry": 22.0, "fast": 1.1},
	"ostrich": {"name": "ostrich", "many": "ostriches", "male": "male ostrich", "female": "female ostrich", "group": [2, 5], "kg": [100, 150], "her_kg": [85, 118], "points": [0, 0], "tough": 0.9, "chest": 1.3, "keen": 1.25,
		"voice": "af_ostrich", "alarm": "af_ostrich", "speaks": 0.5, "carry": 40.0, "fast": 1.6},
	"addax": {"name": "addax", "male": "addax bull", "female": "addax cow", "group": [2, 5], "kg": [100, 130], "her_kg": [60, 92], "points": [70, 92], "her_points": [58, 80], "rack": "horns", "tough": 1.1, "chest": 0.85, "keen": 1.25, "voice": "deer_snort", "alarm": "deer_snort", "pitch": 0.79, "speaks": 0.25, "carry": 24.0},
	"aoudad": {"name": "Barbary sheep", "male": "Barbary ram", "female": "Barbary ewe", "group": [2, 6], "kg": [95, 145], "her_kg": [40, 64], "points": [45, 86], "her_points": [25, 42], "rack": "horns", "tough": 1.15, "chest": 0.8, "keen": 1.3, "voice": "af_aoudad", "alarm": "af_aoudad_whistle", "speaks": 0.5, "carry": 28.0, "fast": 1.1},
	"klipspringer": {"name": "klipspringer", "male": "klipspringer ram", "female": "klipspringer ewe", "group": [1, 3], "kg": [9, 13], "her_kg": [10, 15], "points": [7, 15], "rack": "horns", "tough": 0.42, "chest": 0.42, "keen": 1.3, "voice": "af_klip", "alarm": "af_klip", "speaks": 0.45, "carry": 32.0, "fast": 1.15},
	"baboon": {"name": "baboon", "many": "baboons", "male": "male baboon", "female": "female baboon", "group": [5, 9], "kg": [22, 42], "her_kg": [12, 21], "points": [0, 0], "tough": 0.65, "chest": 0.45, "keen": 1.15, "soft": true, "voice": "af_baboon", "alarm": ["af_baboon", "af_baboon_scream"], "speaks": 0.85, "carry": 45.0, "fast": 1.0},
	"okapi": {"name": "okapi", "male": "okapi bull", "female": "okapi cow", "group": [1, 2], "kg": [200, 300], "her_kg": [225, 355], "points": [8, 16], "rack": "horns", "tough": 1.5, "chest": 1.15, "keen": 1.4, "voice": "af_big_snort", "alarm": "af_big_snort", "pitch": 0.85, "speaks": 0.15, "carry": 18.0},
	"duiker": {"name": "yellow-backed duiker", "male": "duiker ram", "female": "duiker ewe", "group": [1, 2], "kg": [45, 75], "her_kg": [50, 80], "points": [9, 21], "her_points": [7, 17], "rack": "horns", "tough": 0.65, "chest": 0.55, "keen": 1.3, "voice": "deer_muntjac", "alarm": "af_klip", "pitch": 0.8, "speaks": 0.3, "carry": 26.0},
	"redhog": {"name": "red river hog", "many": "red river hogs", "male": "red river boar", "female": "red river sow", "group": [3, 7], "kg": [55, 120], "her_kg": [45, 85], "points": [7, 17], "her_points": [4, 10], "rack": "tusks", "tough": 0.85, "chest": 0.45, "keen": 1.0, "voice": "af_rrhog", "alarm": "af_rrhog_squeal", "speaks": 0.7, "carry": 24.0, "fast": 1.05},
	"gerenuk": {"name": "gerenuk", "male": "gerenuk ram", "female": "gerenuk ewe", "group": [1, 4], "kg": [31, 52], "her_kg": [28, 45], "points": [25, 45], "rack": "horns", "tough": 0.65, "chest": 0.85, "keen": 1.35, "voice": "deer_snort", "alarm": "deer_snort", "pitch": 1.12, "speaks": 0.25, "carry": 22.0, "fast": 1.25},
	"lesserkudu": {"name": "lesser kudu", "male": "lesser kudu bull", "female": "lesser kudu cow", "group": [1, 4], "kg": [92, 108], "her_kg": [56, 70], "points": [60, 92], "rack": "horns", "tough": 0.95, "chest": 0.85, "keen": 1.35, "voice": "af_kudu_bark", "alarm": "af_kudu_bark", "pitch": 1.06, "speaks": 0.3, "carry": 28.0, "fast": 1.15},
	"dikdik": {"name": "dik-dik", "male": "dik-dik ram", "female": "dik-dik ewe", "group": [1, 2], "kg": [4, 6], "her_kg": [4, 7], "points": [4, 10], "rack": "horns", "tough": 0.3, "chest": 0.3, "keen": 1.25, "voice": "af_klip", "alarm": "af_klip", "pitch": 1.2, "speaks": 0.5, "carry": 24.0, "fast": 1.05},
	"wilddog": {"name": "African wild dog", "many": "wild dogs", "male": "male wild dog", "female": "female wild dog", "group": [4, 8], "kg": [21, 34], "her_kg": [18, 28], "points": [0, 0], "tough": 0.6, "chest": 0.55, "keen": 1.15, "meat": true, "soft": true, "voice": "af_wilddog", "alarm": "af_wilddog_bark", "speaks": 0.75, "carry": 38.0, "fast": 1.45},
	"caracal": {"name": "caracal", "many": "caracals", "male": "male caracal", "female": "female caracal", "group": [1, 1], "kg": [12, 20], "her_kg": [8, 15], "points": [0, 0], "tough": 0.5, "chest": 0.4, "keen": 1.4, "meat": true, "small": true, "soft": true, "voice": "af_caracal", "alarm": "af_caracal_growl", "speaks": 0.4, "carry": 26.0, "fast": 1.3},
	"gazelle": {"name": "Thomson's gazelle", "many": "Thomson's gazelles", "male": "gazelle ram", "female": "gazelle ewe", "group": [5, 9], "kg": [20, 35], "her_kg": [15, 26], "points": [25, 43], "her_points": [7, 15], "rack": "horns", "tough": 0.5, "chest": 0.5, "keen": 1.2, "voice": "af_springbok", "alarm": "deer_snort", "pitch": 1.2, "speaks": 0.5, "carry": 22.0, "fast": 1.55},
	"topi": {"name": "topi", "male": "topi bull", "female": "topi cow", "group": [4, 8], "kg": [110, 160], "her_kg": [90, 130], "points": [37, 62], "her_points": [30, 50], "rack": "horns", "tough": 1.15, "chest": 0.95, "keen": 1.15, "voice": "deer_snort", "alarm": "deer_snort", "pitch": 0.9, "speaks": 0.35, "carry": 24.0, "fast": 1.4},
	"blackwildebeest": {"name": "black wildebeest", "male": "black wildebeest bull", "female": "black wildebeest cow", "group": [4, 8], "kg": [120, 185], "her_kg": [95, 150], "points": [45, 78], "her_points": [33, 56], "rack": "horns", "tough": 1.25, "chest": 0.9, "keen": 1.05, "voice": "af_wildebeest", "alarm": "af_big_snort", "pitch": 1.18, "speaks": 0.8, "carry": 34.0, "fast": 1.3},
	"sable": {"name": "sable antelope", "male": "sable bull", "female": "sable cow", "group": [3, 7], "kg": [200, 270], "her_kg": [160, 232], "points": [80, 164], "her_points": [50, 102], "rack": "horns", "tough": 1.4, "chest": 1.05, "keen": 1.2, "voice": "af_big_snort", "alarm": "af_big_snort", "speaks": 0.35, "carry": 28.0, "fast": 1.1},
	"roan": {"name": "roan antelope", "male": "roan bull", "female": "roan cow", "group": [3, 6], "kg": [240, 300], "her_kg": [220, 280], "points": [55, 99], "her_points": [45, 80], "rack": "horns", "tough": 1.45, "chest": 1.1, "keen": 1.2, "voice": "af_big_snort", "alarm": "af_big_snort", "pitch": 0.93, "speaks": 0.35, "carry": 28.0, "fast": 1.1},
	"sitatunga": {"name": "sitatunga", "male": "sitatunga bull", "female": "sitatunga cow", "group": [1, 3], "kg": [72, 125], "her_kg": [40, 58], "points": [45, 92], "rack": "horns", "tough": 0.85, "chest": 0.75, "keen": 1.35, "wet": true, "voice": "af_kudu_bark", "alarm": "af_kudu_bark", "pitch": 0.95, "speaks": 0.4, "carry": 28.0, "fast": 0.85},
	"lechwe": {"name": "red lechwe", "male": "lechwe ram", "female": "lechwe ewe", "group": [4, 9], "kg": [95, 130], "her_kg": [60, 96], "points": [50, 92], "rack": "horns", "tough": 1.0, "chest": 0.8, "keen": 1.1, "wet": true, "voice": "deer_fallow", "alarm": "deer_snort", "pitch": 0.94, "speaks": 0.5, "carry": 26.0},
	"brownhyena": {"name": "brown hyena", "many": "brown hyenas", "male": "male brown hyena", "female": "female brown hyena", "group": [1, 2], "kg": [35, 50], "her_kg": [33, 46], "points": [0, 0], "tough": 0.8, "chest": 0.6, "keen": 1.25, "meat": true, "soft": true, "voice": "af_brownhyena", "alarm": "af_brownhyena_snarl", "speaks": 0.35, "carry": 22.0, "fast": 1.1},
	"jackal": {"name": "black-backed jackal", "many": "jackals", "male": "male jackal", "female": "female jackal", "group": [1, 2], "kg": [8, 14], "her_kg": [6, 11], "points": [0, 0], "tough": 0.42, "chest": 0.38, "keen": 1.3, "meat": true, "small": true, "soft": true, "voice": "af_jackal", "alarm": "af_jackal_yap", "speaks": 0.85, "carry": 60.0, "fast": 1.25},
	"mountainnyala": {"name": "mountain nyala", "male": "mountain nyala bull", "female": "mountain nyala cow", "group": [1, 4], "kg": [180, 300], "her_kg": [150, 205], "points": [70, 119], "rack": "horns", "tough": 1.4, "chest": 1.1, "keen": 1.4, "voice": "af_kudu_bark", "alarm": "af_kudu_bark", "pitch": 0.82, "speaks": 0.3, "carry": 30.0},
}
## Points in the online safari, before size and shot: the rarer and harder it is, the more it is worth.
const WORTH := {"leopard": 500, "rhino": 450, "elephant": 400, "cheetah": 400, "bongo": 380, "lion": 350, "crocodile": 300, "hippo": 260, "giraffe": 220, "buffalo": 220, "kudu": 220, "hyena": 180, "eland": 180,
	"oryx": 160, "bushbuck": 160, "waterbuck": 130, "hartebeest": 110, "ostrich": 100, "zebra": 100, "warthog": 90, "wildebeest": 80, "springbok": 80, "impala": 70,
	"okapi": 450, "mountainnyala": 400, "wilddog": 340, "caracal": 330, "addax": 320, "sable": 320, "sitatunga": 320, "brownhyena": 300, "roan": 260, "aoudad": 230, "lesserkudu": 230, "duiker": 210, "klipspringer": 200, "gerenuk": 180,
	"blackwildebeest": 170, "jackal": 130, "lechwe": 130, "redhog": 130, "topi": 110, "dikdik": 110, "gazelle": 75, "baboon": 70}
const LURES := [
	{"kind": "hurt", "name": "Hurt antelope, for all the hunters", "sound": "call_hurt", "carry": 34.0, "for": ["lion", "leopard", "cheetah", "hyena", "crocodile", "wilddog", "caracal", "brownhyena", "jackal"]},
	{"kind": "lion", "name": "Lion roar, for lions", "sound": "af_lion", "for": ["lion"]},
	{"kind": "jackal", "name": "Jackal howl, for jackals", "sound": "af_jackal", "for": ["jackal"]},
	{"kind": "elephant", "name": "Elephant rumble", "sound": "af_elephant_rumble", "for": ["elephant"]},
	{"kind": "buffalo", "name": "Buffalo bellow", "sound": "af_buffalo", "for": ["buffalo"]},
	{"kind": "rhino", "name": "Rhino puffing", "sound": "af_rhino", "for": ["rhino"]},
	{"kind": "hippo", "name": "Hippo grunt", "sound": "af_hippo", "for": ["hippo"]},
	{"kind": "kudu", "name": "Antelope bark, for kudu, eland, bongo, bushbuck, sitatunga, mountain nyala and okapi", "sound": "af_kudu_bark", "for": ["kudu", "eland", "bongo", "bushbuck", "lesserkudu", "sitatunga", "mountainnyala", "okapi"]},
	{"kind": "impala", "name": "Ram grunt, for impala, gazelles, lechwe, oryx, sable and most other antelope", "sound": "deer_fallow", "for": ["impala", "springbok", "hartebeest", "waterbuck", "oryx", "gazelle", "topi", "lechwe", "gerenuk", "addax", "sable", "roan"]},
	{"kind": "klipspringer", "name": "Small antelope whistle, for klipspringer, dik-dik and duiker", "sound": "af_klip", "for": ["klipspringer", "dikdik", "duiker"]},
	{"kind": "wildebeest", "name": "Wildebeest grunt, for wildebeest and zebra", "sound": "af_wildebeest", "for": ["wildebeest", "zebra", "blackwildebeest"]},
	{"kind": "aoudad", "name": "Sheep call, for Barbary sheep", "sound": "af_aoudad", "for": ["aoudad"]},
	{"kind": "warthog", "name": "Pig grunt, for warthogs and red river hogs", "sound": "af_warthog", "for": ["warthog", "redhog"]},
	{"kind": "baboon", "name": "Baboon bark", "sound": "af_baboon", "for": ["baboon"]},
	{"kind": "ostrich", "name": "Ostrich boom", "sound": "af_ostrich", "for": ["ostrich"]},
]
const TRIPS := [["5 minutes", 5], ["10 minutes", 10], ["20 minutes", 20], ["30 minutes", 30], ["No time limit. Stay as long as you like", 0]]
const ONLINE_TRIPS := [["5 minutes", 5], ["10 minutes", 10], ["20 minutes", 20], ["30 minutes", 30], ["60 minutes", 60]]

const HALF := 3000.0
const CORE := 1920.0            # inside this is the map as it first was, and it must stay so
const CELL := 20.0
const SIDE := 301
const HIDE := 118.0            # one place to hide in every square this big
const HIDES := 51
const WAKE := 680.0            # animals nearer than this are awake
const SLEEP := 950.0
const TANK := 20.0             # litres
const CAN := 10.0
const MOST_CANS := 6
const THIRST := 3.3            # litres for each kilometre
const TOP_SPEED := 14.0
const CAMP_REACH := 25.0
const HOP_ON := 6.0             # metres from your friend's ATV

# The map is made once, the same on every computer.
static var _where := PackedByteArray()
static var _rise := PackedFloat32Array()
static var _map_waters: Array[Vector3] = []
static var _map_licks: Array[Vector3] = []
static var _map_seats: Array[Vector3] = []
static var _map_covers: Array[Vector3] = []
static var _map_camps: Array[Vector3] = []

var asleep: Array[Dictionary] = []     # host only: herds with nobody near them
var knocks := 0
var driven := 0.0                      # metres on the ATV
var atv_pos := Vector3.ZERO
var _land := 0
var _land_said := {}
var _land_wait := 0.0
var _second := 0.0
var _down_for := 0.0                   # knocked off your feet
var _shake := 0.0
var _mercy := {1: -99.0, 2: -99.0}     # no charges at this player until then
var _speed := 0.0
var _pouring := 0.0
var _pour_litres := 0.0
var _engine: Array = []                # idling and running
var _friend_engine = null
var _friend_speed := 0.0
var _friend_seen_at := 0.0
var _warned_petrol := false
var _camp_at := 0
var _camp_list: Array = []
var _camp_asked := -99.0

func _init() -> void:
	super()
	half = HALF
	_map()

func set_up(_where_to: int, how_long: int) -> void:
	set_minutes(how_long)
	_new_calls()

func _place() -> Dictionary:
	return PLACE

func _zone(p: Vector3) -> Dictionary:
	return LANDS[_land_at(p)]

func _kinds() -> Dictionary:
	return GAME

func _call_book() -> Array:
	return LURES

func _records() -> Dictionary:
	return Config.safari_records

func _tally(n: int) -> String:
	return "%d animal%s" % [n, "" if n == 1 else "s"]

func _none(more: String) -> String:
	return "No animals " + more

func _feeder() -> String:
	return "salt lick"

func _tracks_kept() -> int:
	return 9000

# ---------------------------------------------------------------- the map

static func _land_at(p: Vector3) -> int:
	return _where[clampi(roundi((p.x + HALF) / CELL), 0, SIDE - 1) + SIDE * clampi(roundi((p.z + HALF) / CELL), 0, SIDE - 1)]

static func _map() -> void:
	if not _where.is_empty():
		return
	_where.resize(SIDE * SIDE)
	var lift := PackedFloat32Array()
	lift.resize(SIDE * SIDE)
	var core := []             # the squares of each country inside the first map, and those outside it
	var far := []
	for i in LANDS.size():
		core.append(PackedInt32Array())
		far.append(PackedInt32Array())
	var outer := SPOTS + FAR_SPOTS
	var east := PackedFloat32Array()
	var south := PackedFloat32Array()
	var pull := PackedFloat32Array()
	for s in outer:
		east.append(s[1])
		south.append(s[2])
		pull.append(1.0 / (s[3] * s[3]))
	var first := SPOTS.size()
	var every := outer.size()
	for j in SIDE:
		for i in SIDE:
			# Borders wander about instead of running straight.
			var x := i * CELL - HALF
			var z := j * CELL - HALF
			var inside := absf(x) < CORE and absf(z) < CORE
			var bx := x + 90.0 * sin(z * 0.006 + 1.0) + 35.0 * sin(z * 0.021)
			var bz := z + 90.0 * sin(x * 0.005) + 35.0 * sin(x * 0.019 + 2.0)
			var best := 0
			var score := INF
			for s in first if inside else every:
				var dx := bx - east[s]
				var dz := bz - south[s]
				var d := (dx * dx + dz * dz) * pull[s]
				if d < score:
					score = d
					best = s
			best = outer[best][0]
			var at := i + j * SIDE
			_where[at] = best
			lift[at] = LANDS[best]["hills"]
			if inside:
				core[best].append(at)
			elif absf(x) < HALF - 80 and absf(z) < HALF - 80:
				far[best].append(at)
	# Hills fade into the next country instead of starting like a wall.
	for turn in 2:
		for step in [1, SIDE]:
			var soft := lift.duplicate()
			for j in range(4, SIDE - 4):
				for i in range(4, SIDE - 4):
					var c := i + j * SIDE
					soft[c] = (lift[c - 4 * step] + lift[c - 2 * step] + lift[c] + lift[c + 2 * step] + lift[c + 4 * step]) / 5.0
			lift = soft
	_rise = lift
	for i in LANDS.size():
		var middle: Array = outer.filter(func(s): return s[0] == i)[0]
		_map_camps.append(Vector3(middle[1], 0, middle[2]))
	var r := RandomNumberGenerator.new()
	r.seed = 20261
	_place_things(r, core, func(i, what): return LANDS[i][what] if not core[i].is_empty() else 0)
	# As much water and salt for its size out there as there is in the middle.
	r.seed = 61120
	_place_things(r, far, func(i, what): return LANDS[i][what] if core[i].is_empty() else roundi(LANDS[i][what] * far[i].size() / float(core[i].size())))
	for j in HIDES:
		for i in HIDES:
			_map_covers.append(Vector3((i + r.randf_range(0.1, 0.9)) * HIDE - HALF, 0, (j + r.randf_range(0.1, 0.9)) * HIDE - HALF))

## Waters, salt licks, and a lookout beside each of them.
static func _place_things(r: RandomNumberGenerator, cells: Array, many: Callable) -> void:
	var wet: Array[Vector3] = []
	var salt: Array[Vector3] = []
	for i in LANDS.size():
		for n in many.call(i, "waters"):
			var p := _pick_spot(r, cells[i], [_map_waters], 260.0 if i != 2 else 120.0, 130.0)
			_map_waters.append(p)
			wet.append(p)
	for i in LANDS.size():
		for n in many.call(i, "licks"):
			var p := _pick_spot(r, cells[i], [_map_licks, _map_waters], 230.0, 150.0)
			_map_licks.append(p)
			salt.append(p)
	for p in wet + salt:
		_map_seats.append(_beside(r, p, 45.0, 75.0))

static func _beside(r: RandomNumberGenerator, p: Vector3, from: float, to: float) -> Vector3:
	var a := r.randf() * TAU
	var far := r.randf_range(from, to)
	return Vector3(clampf(p.x + sin(a) * far, -HALF + 10, HALF - 10), 0, clampf(p.z + cos(a) * far, -HALF + 10, HALF - 10))

static func _pick_spot(r: RandomNumberGenerator, cells: PackedInt32Array, lists: Array, gap: float, camp_gap: float) -> Vector3:
	var p := Vector3.ZERO
	for i in 120:
		var c := cells[r.randi() % cells.size()]
		p = Vector3((c % SIDE) * CELL - HALF, 0, floorf(c / float(SIDE)) * CELL - HALF)
		var fine := not _map_camps.any(func(q): return _flat(q, p) < camp_gap)
		for l in lists:
			fine = fine and not l.any(func(q): return _flat(q, p) < gap)
		if fine:
			return p
		gap *= 0.98
	return p

func _ground_y(p: Vector3) -> float:
	var x := clampf((p.x + HALF) / CELL, 0.0, SIDE - 1.001)
	var z := clampf((p.z + HALF) / CELL, 0.0, SIDE - 1.001)
	var i := int(x) + int(z) * SIDE
	var fx := x - int(x)
	var high := lerpf(lerpf(_rise[i], _rise[i + 1], fx), lerpf(_rise[i + SIDE], _rise[i + SIDE + 1], fx), z - int(z))
	return high * (sin(p.x * 0.021 + 1.0) * cos(p.z * 0.017) + 0.5 * sin((p.x + p.z) * 0.034))

func _safe_top() -> float:
	return 8.0 + _zone(pos)["hills"] * 1.3

## There are more than two thousand places to hide, so only the squares around you are looked at.
func hidden(p: Vector3, low: int) -> bool:
	if low == SIT:
		return true
	if low == STAND or low >= RIDE:
		return false
	var i := int((p.x + HALF) / HIDE)
	var j := int((p.z + HALF) / HIDE)
	for y in range(maxi(j - 1, 0), mini(j + 2, HIDES)):
		for x in range(maxi(i - 1, 0), mini(i + 2, HIDES)):
			if _flat(_map_covers[x + y * HIDES], p) < 3.0:
				return true
	return false

func _use_map() -> void:
	waters.assign(_map_waters)
	feeders.assign(_map_licks)
	seats.assign(_map_seats)
	covers.assign(_map_covers)

# ---------------------------------------------------------------- setting out

func _lay_out() -> void:
	_use_map()
	wind = randf() * TAU
	_wind_goal = wind
	_stock()
	pos = _map_camps[0] + Vector3(-5, 0, 0)
	_friend_start = _map_camps[0] + Vector3(5, 0, 0)
	# There is always something to go after not far from camp.
	asleep.append({"kind": ["impala", "zebra", "wildebeest", "hartebeest"].pick_random(), "at": _around(pos, 250.0, 310.0)})
	_wake_near(99)

## Puts every herd somewhere in the country it belongs to. How many there are goes by how big the country is, so more
## kinds of animal does not mean more animals to the kilometre.
func _stock() -> void:
	var rooms := []
	for i in LANDS.size():
		rooms.append(PackedInt32Array())
	for c in _where.size():
		rooms[_where[c]].append(c)
	for i in LANDS.size():
		var herds_here: Dictionary = LANDS[i]["herds"]
		var shares := 0.0
		for kind in herds_here:
			shares += herds_here[kind]
		var all: float = LANDS[i]["crowd"] * rooms[i].size() * CELL * CELL / 1000000.0
		for kind in herds_here:
			var n: float = all * herds_here[kind] / shares
			for one in maxi(1, int(n) + int(randf() < n - int(n))):
				asleep.append({"kind": kind, "at": _home_for(kind, rooms[i], i)})

## One of the animals of this country, the common ones most often.
static func _a_local(herds_here: Dictionary) -> String:
	var bag := []
	for kind in herds_here:
		for i in herds_here[kind]:
			bag.append(kind)
	return bag.pick_random()

func _home_for(kind: String, room: PackedInt32Array, land: int) -> Vector3:
	var p := Vector3.ZERO
	for i in 30:
		if (GAME[kind].has("wet") or randf() < 0.3) and i < 20:
			var near := waters.filter(func(w): return _land_at(w) == land)
			p = _around(near.pick_random(), 2.0, 12.0) if not near.is_empty() else _somewhere()
		else:
			var c := room[randi() % room.size()]
			p = Vector3((c % SIDE) * CELL - HALF, 0, floorf(c / float(SIDE)) * CELL - HALF)
		if _flat(_nearest_to(_map_camps, p), p) > 190.0 and not asleep.any(func(h): return _flat(h["at"], p) < 85.0):
			break
	return _inside(p)

func _arrive_at(p: Vector3) -> void:
	pos = _down(p)
	yaw = 0.0
	pitch = -1.0
	dog_pos = Vector3(0, -500, 0)
	atv_pos = _down(p + Vector3(0, 0, 4))
	_land = _land_at(pos)
	_scene()
	_new_calls()
	_nearest_waters()

func _scene() -> void:
	Sfx.ambience(LANDS[_land]["sound"], 4.0)

func _on_friend_ready() -> void:
	if phase != "walk" or not Net.host:
		return
	Net.send("tell", ["land", [wind, _friend_start, pos]])
	_send_tracks(0)
	Net.send("start_drive")
	_start_drive()

func _send_tracks(from: int) -> void:
	for i in range(from, tracks.size(), 150):
		Net.send("tell", ["tracks", [tracks.slice(i, mini(i + 150, tracks.size()))]])

func _welcome(_hello: String, left: String) -> String:
	var ride := "Your ATV is behind you. M gets on and off it, and P pours in a petrol can." if Config.atv else "You have no ATV, so you will be walking. You can get one free in the store in the main menu."
	return "%sAfrican safari. You are at the savanna camp, in the middle of a huge map. North is the Sahara desert, east is acacia bush, south is green pasture, south west is rainforest, west is the river delta, and more country lies beyond those. %s You have the %s, with %s, loaded. The wind is blowing %s. %s Y goes through the camps, nearest first, and N takes you to whatever you last asked about. G scans for footprints and blood, U is water, O is a salt lick, H is a lookout, K uses your call. Careful: some animals charge." % [
		"You and %s start from the same camp. Most points wins, and you only get the points once you tag what you shoot. " % Net.friend if online else "", left, gun["name"], shell["name"], _wind_side(), ride]

func _may_go(to: Vector3) -> bool:
	if absf(to.x) > half or absf(to.z) > half:
		_walk_to = null
		_speed = 0.0
		_blocked("This is the edge of the map. Turn back.", "")
		return false
	return true

# ---------------------------------------------------------------- which country you are in

func _new_calls() -> void:
	var had: String = _calls[call_at]["kind"] if call_at < _calls.size() else ""
	var here: Dictionary = LANDS[_land]["herds"]
	_calls = LURES.filter(func(c): return c["for"].any(func(k): return here.has(k)))
	call_at = 0
	for i in _calls.size():
		if _calls[i]["kind"] == had:
			call_at = i

func _notice_land(dt: float) -> void:
	_land_wait -= dt
	var now := _land_at(pos)
	if now == _land or _land_wait > 0.0:
		return
	_land = now
	_land_wait = 5.0
	_scene()
	_new_calls()
	Speech.queue("You are coming into the %s.%s" % [LANDS[now]["name"], "" if _land_said.has(now) else " " + LANDS[now]["about"]])
	_land_said[now] = true

## Only the closest water is loud enough to matter, so only that is played.
func _nearest_waters() -> void:
	var near := waters.duplicate()
	near.sort_custom(func(a, b): return _flat(a, pos) < _flat(b, pos))
	near = near.slice(0, 3).filter(func(w): return _flat(w, pos) < 220.0)
	for s in _water_sounds.duplicate():
		if near.has(s["at"]):
			near.erase(s["at"])
		else:
			Sfx.release(s["voice"])
			_water_sounds.erase(s)
	for w in near:
		_water_sounds.append({"at": w, "voice": Sfx.loop_at("lapping" if _zone(w).has("lapping") else "stream", _down(w), 2.0, 9.0)})

## Y goes through the camps, nearest first.
func find_camp() -> void:
	if phase == "walk":
		return
	if _clock - _camp_asked > 10.0 or _camp_list.is_empty():
		_camp_list = range(LANDS.size())
		_camp_list.sort_custom(func(a, b): return _flat(_map_camps[a], pos) < _flat(_map_camps[b], pos))
		_camp_at = 0
		if _flat(_map_camps[_camp_list[0]], pos) < CAMP_REACH:
			_camp_at = 1
	else:
		_camp_at = (_camp_at + 1) % _camp_list.size()
	_camp_asked = _clock
	var i: int = _camp_list[_camp_at]
	_ask(LANDS[i]["name"] + " camp", _map_camps[i])

func _at_camp() -> bool:
	return _flat(_nearest_to(_map_camps, pos), pos) < CAMP_REACH

# ---------------------------------------------------------------- walking and riding

func _walk(dt: float) -> void:
	_shake = maxf(0.0, _shake - dt)
	if _pouring > 0.0:
		_pour(dt)
	if _down_for > 0.0:
		_down_for -= dt
		_noise = 0.0
		move_in = Vector2.ZERO
		if _down_for <= 0.0:
			stance = STAND
			Speech.queue("You are back on your feet. Your hands are shaking.")
		return
	if stance == BACK:
		_ride_behind(dt)
		_notice_land(dt)
		return
	if _pouring > 0.0:
		_noise = 0.3
		move_in = Vector2.ZERO
		if stance != RIDE:
			return
	if stance == RIDE:
		_ride(dt)
	else:
		super(dt)
	_notice_land(dt)

func _ride(dt: float) -> void:
	_call_wait -= dt
	_scan_wait -= dt
	_puff = maxf(0.0, _puff - dt * 0.12)
	_breath = minf(5.0, _breath + dt)
	_holding = false
	var turn := clampf(aim_in.x + move_in.x, -1.0, 1.0)
	var push := move_in.y
	if _walk_to != null and (absf(turn) > 0.15 or absf(push) > 0.15):
		_walk_to = null
	var there := false
	var top: float = TOP_SPEED * _zone(pos)["ride"]
	if surface_at(pos) == "water":
		top = 3.0
	var want := push * (top if push > 0.0 else 3.0)
	if _walk_to != null:
		var left := _flat(_walk_to, pos)
		var off := _angle_to(_walk_to)
		yaw = wrapf(yaw + clampf(off, -110.0 * dt, 110.0 * dt), -180.0, 180.0)
		want = top * clampf(left / 25.0, 0.15, 1.0) * (0.25 if absf(off) > 35.0 else 1.0)
		there = left < 5.0
	else:
		yaw = wrapf(yaw + turn * 75.0 * dt * clampf(0.35 + absf(_speed) / 8.0, 0.0, 1.0), -180.0, 180.0)
	var runs := Config.petrol > 0.0
	if not runs or _pouring > 0.0 or there or phase == "final":
		want = 0.0
	_speed = move_toward(_speed, want, (4.5 if absf(want) > absf(_speed) else 9.0) * dt)
	if there:
		_speed = 0.0
	if absf(_speed) > 0.01:
		var a := deg_to_rad(yaw)
		var to := pos + Vector3(sin(a), 0, -cos(a)) * _speed * dt
		if _may_go(to):
			var climb := (_ground_y(to) - _ground_y(pos)) / maxf(_flat(to, pos), 0.001)
			to = pos.lerp(to, 1.0 / (1.0 + 1.2 * maxf(climb, 0.0)))
			var gone := _flat(to, pos)
			driven += gone
			_burn(gone * THIRST / 1000.0)
			pos = _down(to)
	if runs:
		_burn(dt * 0.004)
	atv_pos = pos
	_surface = surface_at(pos)
	_noise = 0.0 if Config.petrol <= 0.0 else 1.5 + 3.8 * clampf(absf(_speed) / TOP_SPEED, 0.0, 1.0)
	_engine_note()
	if there:
		_walk_to = null
		_arrived()

## On the back of your friend's ATV. They drive, and you can shoot.
func _ride_behind(dt: float) -> void:
	_call_wait -= dt
	_scan_wait -= dt
	_noise = 0.0                  # the engine is already heard from the driver
	_puff = maxf(0.0, _puff - dt * 0.12)
	if _holding:
		_breath -= dt
		if _breath <= 0.0:
			_holding = false
			Speech.queue("Breathe.")
	else:
		_breath = minf(5.0, _breath + dt * 1.2)
	if move_in.length() > 0.15:
		_once("not driving", 4.0, "%s is driving. Press E to get off." % Net.friend)
	move_in = Vector2.ZERO
	if not online or friend_posture != RIDE:
		_hop_off()
		Speech.queue("The ATV has stopped, and you get off." if not online else "%s is off the ATV, so you get off too." % Net.friend)
		return
	# Word of where they are comes ten times a second, so glide between.
	var to := friend_pos if _flat(friend_pos, pos) > 25.0 else pos.lerp(friend_pos, 1.0 - exp(-12.0 * dt))
	pos = _down(to)
	_surface = surface_at(pos)

func _may_hop_on() -> bool:
	return online and phase == "drive" and friend_posture == RIDE and stance < SIT and _climbing <= 0.0 and _flat(friend_pos, pos) < HOP_ON

func _hop_on() -> void:
	if _friend_speed > 3.0:
		Speech.now("%s is going too fast for you to get on." % Net.friend)
		return
	_walk_to = null
	_holding = false
	_hid = false
	stance = BACK
	Sfx.flat("stance", -4.0)
	Speech.now("You get on the back of %s's ATV. They drive, and you can shoot. It is steadier when they stop. E gets off." % Net.friend)

func _hop_off() -> void:
	_walk_to = null
	_holding = false
	stance = STAND
	Sfx.flat("stance", -4.0)
	pos = _down(pos + Vector3(-1.2, 0, 0).rotated(Vector3.UP, -deg_to_rad(yaw)))

func _ask_off() -> void:
	if _friend_speed > 4.0:
		Speech.now("Wait for %s to slow down first." % Net.friend)
		return
	_hop_off()
	Speech.now("You get off %s's ATV." % Net.friend)

func _friend_in_the_way() -> bool:
	return stance != BACK and super()

func _burn(litres: float) -> void:
	if Config.petrol <= 0.0:
		return
	Config.petrol = maxf(0.0, Config.petrol - litres)
	if Config.petrol <= 0.0:
		_walk_to = null
		_stop_engine()
		Speech.queue("You are out of petrol. " + ("Press P to pour in a can. You have %s." % Match._count(Config.cans, "can") if Config.cans > 0 else "You have no cans, so you will have to walk. Any camp will give you one. Press Y to find the nearest."))
	elif Config.petrol < 4.0 and not _warned_petrol:
		_warned_petrol = true
		Speech.queue("Petrol is low, about %d litres. P pours in a can." % ceili(Config.petrol))

## The idle fades into the pull of the engine, which rises as you go faster.
func _engine_note() -> void:
	if _engine.is_empty():
		return
	var fast := clampf(absf(_speed) / TOP_SPEED, 0.0, 1.0)
	var pull := clampf(move_in.y, 0.0, 1.0) if _walk_to == null else 0.6
	if _engine[0]:
		_engine[0].gain = lerpf(-11.0, -40.0, clampf(fast * 5.0, 0.0, 1.0))
		_engine[0].pitch = 1.0 + 0.5 * fast
	if _engine[1]:
		_engine[1].gain = lerpf(-40.0, -10.0, clampf(fast * 5.0, 0.0, 1.0)) + 2.0 * pull
		_engine[1].pitch = 0.75 + 0.75 * fast + 0.06 * pull

func _start_engine() -> void:
	_stop_engine(false)
	Sfx.flat("atv_start", -7.0)
	for kind in ["atv_idle", "atv_run"]:
		var v = Sfx.loop_at(kind, pos, -40.0, 4.0)
		if v:
			v.flat = true
			v.flat_pan = 0.0
		_engine.append(v)
	_engine_note()

func _stop_engine(heard := true) -> void:
	if _engine.is_empty():
		return
	for v in _engine:
		Sfx.release(v)
	_engine.clear()
	if heard:
		Sfx.flat("atv_stop", -9.0)

## M gets on and off the ATV, or says where it is.
func atv() -> void:
	if phase != "drive" or _down_for > 0.0 or _pouring > 0.0:
		return
	if stance == BACK:
		_ask_off()
	elif not Config.atv:
		Speech.now("You do not have an ATV. You can get one free in the store, in the main menu.")
	elif stance == SIT or _climbing > 0.0:
		Speech.now("Press E to climb down first.")
	elif stance == RIDE:
		if absf(_speed) > 4.0:
			Speech.now("Slow down first.")
			return
		_dismount()
		Speech.now("Engine off. You get off.")
	elif _flat(atv_pos, pos) < 6.0:
		_walk_to = null
		_asked = {} if _asked.get("what", "") == "ATV" else _asked
		pos = atv_pos
		stance = RIDE
		_hid = false
		_speed = 0.0
		_warned_petrol = Config.petrol < 4.0
		if Config.petrol > 0.0:
			_start_engine()
			Speech.now("You start the ATV. %d litres of petrol. W drives, S slows and goes back, A and D or the arrows steer." % ceili(Config.petrol))
		else:
			Speech.now("You are on the ATV, but the tank is empty. " + ("Press P to pour in a can." if Config.cans > 0 else "Any camp will give you a can."))
	else:
		_ask("ATV", atv_pos, " Press N to walk to it.")

func _dismount() -> void:
	_stop_engine()
	_walk_to = null
	_speed = 0.0
	stance = STAND
	atv_pos = pos
	pos = _down(pos + Vector3(1.2, 0, 0).rotated(Vector3.UP, -deg_to_rad(yaw)))

## P puts petrol in. At a camp it is their petrol, anywhere else it is one of your cans.
func refuel() -> void:
	if phase != "drive" or _down_for > 0.0 or _pouring > 0.0 or stance == SIT:
		return
	var room := TANK - Config.petrol
	if stance == BACK:
		Speech.now("Only %s can put petrol in this one." % Net.friend)
	elif not Config.atv:
		Speech.now("You do not have an ATV. You can get one free in the store, in the main menu.")
	elif stance == RIDE and absf(_speed) > 0.5:
		Speech.now("Stop first.")
	elif _at_camp() and _flat(atv_pos, pos) < CAMP_REACH:
		if room < 0.5:
			Speech.now("The tank is full. You have %s." % Match._count(Config.cans, "can"))
			return
		_begin_pour(room, "The camp fills your tank.")
	elif _at_camp():
		if Config.cans >= MOST_CANS:
			Speech.now("You already have %d cans, and cannot carry more." % MOST_CANS)
			return
		Config.cans += 1
		Sfx.flat("stance", -5.0)
		Speech.now("The camp gives you a petrol can. You have %s. Take it to your ATV and press P." % Match._count(Config.cans, "can"))
	elif _flat(atv_pos, pos) > 6.0:
		Speech.now("Your ATV is not here. Press M to find it.")
	elif Config.cans < 1:
		Speech.now("You have no petrol cans. There are %d litres in the tank. Any camp will fill you up." % ceili(Config.petrol))
	elif room < 2.0:
		Speech.now("The tank is full enough. You have %s." % Match._count(Config.cans, "can"))
	else:
		Config.cans -= 1
		_begin_pour(minf(room, CAN), "You pour in a can of petrol.")

func _begin_pour(litres: float, text: String) -> void:
	_walk_to = null
	_pour_litres = litres
	_pouring = 5.2
	_stop_engine()
	Sfx.flat("petrol_pour", -4.0)
	Speech.now(text)

func _pour(dt: float) -> void:
	_pouring -= dt
	if _pouring > 0.0:
		return
	Config.petrol = minf(TANK, Config.petrol + _pour_litres)
	_warned_petrol = false
	if stance == RIDE:
		_start_engine()
	Speech.queue("%d litres in the tank. You have %s left." % [roundi(Config.petrol), Match._count(Config.cans, "can")])

func _going() -> String:
	return "Driving" if stance == RIDE else "Walking"

func _spotted() -> void:
	if stance != RIDE:
		_walk_to = null

func _notice_gap() -> float:
	return 90.0 if stance == RIDE else 40.0

func go_to_peg() -> void:
	if _down_for > 0.0 or _pouring > 0.0:
		return
	if stance == BACK:
		Speech.now("%s is driving. Press E to get off and walk." % Net.friend)
		return
	if stance == RIDE and Config.petrol <= 0.0:
		Speech.now("The tank is empty. Press P to pour in a can, or M to get off and walk.")
		return
	super()

func _aim(dt: float) -> void:
	if stance == RIDE or _down_for > 0.0:
		_yaw_v = 0.0
		_pitch_v = 0.0
		pitch = -1.0
		return
	super(dt)

func _aim_guide(dt: float) -> void:
	if stance != RIDE and _down_for <= 0.0:
		super(dt)

func _wander() -> Vector2:
	var jolts := 1.0
	if stance == BACK:
		jolts = 1.0 + 2.2 * clampf(_friend_speed / TOP_SPEED, 0.0, 1.0)      # rough ground at speed
	return super() * jolts * (1.0 + 1.3 * clampf(_shake / 20.0, 0.0, 1.0))

func set_stance(to: int) -> void:
	if stance == RIDE:
		Speech.now("Press M to get off the ATV first.")
	elif stance == BACK:
		Speech.now("Press E to get off the ATV first.")
	elif _down_for <= 0.0:
		super(to)

func select_barrel() -> void:
	set_stance(STAND if stance >= SIT else (stance + 1) % 3)

func fire(trigger := 0) -> void:
	if _down_for > 0.0 or _pouring > 0.0:
		return
	if stance == RIDE:
		_once("ride shot", 3.0, "You cannot shoot from the ATV. Press M to get off.")
		return
	super(trigger)

func start_reload() -> void:
	if _down_for <= 0.0:
		super()

func scan() -> void:
	if (stance == RIDE and absf(_speed) > 3.0) or (stance == BACK and _friend_speed > 3.0):
		Speech.now("Slow down to look for tracks.")
	elif _down_for <= 0.0:
		super()

func use_call() -> void:
	if _down_for <= 0.0:
		super()

func pick_up() -> void:
	if _down_for > 0.0:
		return
	if not downs.any(func(d): return _flat(d["pos"], pos) < 5.0):
		if stance == RIDE:
			Speech.now("Press M to get off the ATV first.")
			return
		if stance == BACK:
			_ask_off()
			return
		if _may_hop_on():
			_hop_on()
			return
	super()

# ---------------------------------------------------------------- waking and sleeping

func _players() -> Array:
	return [pos, friend_pos] if online else [pos]

func _nearest_player(p: Vector3) -> float:
	var near := INF
	for q in _players():
		near = minf(near, _flat(q, p))
	return near

func _wake_near(most: int) -> void:
	for s in asleep.duplicate():
		var near := _nearest_player(s["at"])
		if phase == "walk" and online:
			near = minf(near, _flat(_friend_start, s["at"]))
		if near > WAKE:
			continue
		asleep.erase(s)
		if s.has("beasts"):
			var h := {"id": s["id"], "kind": s["kind"], "at": s["at"], "goal": s["at"], "plan": "browse", "until": run_time + randf_range(5.0, 60.0), "pause": 0.0, "who": 0, "caller": Vector3.ZERO, "answer": INF}
			herds[h["id"]] = h
			for b in s["beasts"]:
				birds.append(b)
				if online and phase == "drive":
					Net.send("tell", ["up", [_facts(b)]])
		else:
			var had := tracks.size()
			_new_herd(s["kind"], s["at"], true)
			herds[_next_herd - 1]["until"] += run_time
			if online and phase == "drive":
				_send_tracks(had)
		most -= 1
		if most <= 0:
			return

func _send_far_to_sleep() -> void:
	for h in herds.values():
		if h.has("hurt") or h["plan"] == "charge" or _nearest_player(h["at"]) < SLEEP:
			continue
		var list := _members(h)
		herds.erase(h["id"])
		if list.is_empty():
			continue
		for b in list:
			b.to = b.ground
			b.pace = 0.0
			b.fear = 0.0
			b.state = "walk"
		var ids := list.map(func(b): return b.id)
		_forget(ids)
		if online:
			Net.send("tell", ["gone", [ids]])
		asleep.append({"kind": h["kind"], "at": h["at"], "beasts": list, "id": h["id"]})

func _forget(ids: Array) -> void:
	for id in ids:
		var b := _bird(id)
		if b:
			_quiet(b as Rabbit)
			birds.erase(b)

## A herd has gone, so another turns up somewhere on the map, well away from everybody.
func _walk_in() -> void:
	for i in 40:
		var p := _somewhere(80.0)
		if _nearest_player(p) > WAKE + 60.0:
			var kind := _a_local(_zone(p)["herds"])
			if GAME[kind].has("wet"):
				p = _nearest_to(waters, p)
				if _nearest_player(p) < WAKE + 60.0 or not _zone(p)["herds"].has(kind):
					continue
			asleep.append({"kind": kind, "at": _inside(p)})
			return

func _countryside(dt: float) -> void:
	super(dt)
	_second -= dt
	if _friend_engine:
		_friend_engine.pos = pos if stance == BACK else friend_pos
		_friend_engine.gain = -9.0 if stance == BACK else 0.0
	if stance == BACK or (stance == RIDE and friend_posture == BACK):
		_said["friend seen"] = _clock         # no need to be told, they are right there
	if _second > 0.0 or phase != "drive":
		return
	_second = 1.0
	_nearest_waters()
	if in_charge():
		_wake_near(2)
		_send_far_to_sleep()
		_hunters()

## Lions and the rest make the grazing herds run when they come too close.
func _hunters() -> void:
	for h in herds.values():
		if not GAME[h["kind"]].has("meat") or GAME[h["kind"]].has("small") or GAME[h["kind"]].has("wet") or h["plan"] in ["flee", "charge", "hurt"]:
			continue
		for o in herds.values():
			if GAME[o["kind"]].has("meat") or GAME[o["kind"]].has("temper") or o["plan"] in ["flee", "hurt"]:
				continue
			if _flat(o["at"], h["at"]) < 40.0 and randf() < 0.25:
				_flee(o, h["at"])
				break

# ---------------------------------------------------------------- how they behave

func _idle(kind: String) -> String:
	return "prowl" if GAME[kind].has("meat") else "feed"

func _answers(call_kind: String, herd_kind: String) -> bool:
	return LURES.any(func(c): return c["kind"] == call_kind and c["for"].has(herd_kind))

func _set_off(h: Dictionary) -> void:
	var k: Dictionary = GAME[h["kind"]]
	if k.has("wet"):
		var w := _nearest_to(waters, h["at"])
		var stay := randf() < 0.65
		_head_for(h, _around(w, 1.0, 6.0 if stay else 60.0), "drink" if stay else "browse")
		return
	if k.has("meat") and randf() < 0.45:
		var prey := {}
		for o in herds.values():
			if not GAME[o["kind"]].has("meat") and not GAME[o["kind"]].has("temper") and _flat(o["at"], h["at"]) < 260.0 and (prey.is_empty() or _flat(o["at"], h["at"]) < _flat(prey["at"], h["at"])):
				prey = o
		if not prey.is_empty():
			_head_for(h, prey["at"], "browse")
			return
	super(h)

## They keep to their own country. One that was chased out of it makes its way back.
func _head_for(h: Dictionary, p: Vector3, then: String) -> void:
	if _zone(p)["herds"].has(h["kind"]):
		super(h, p, then)
		return
	var best := Vector3.INF
	for i in 40:
		var q := _around(h["at"], 30.0, 160.0 if i < 20 else 700.0)
		if _zone(q)["herds"].has(h["kind"]) and (best == Vector3.INF or _flat(q, h["at"]) < _flat(best, h["at"])):
			best = q
		if i >= 6 and best != Vector3.INF:
			break
	super(h, p if best == Vector3.INF else best, "browse")

func _flee(h: Dictionary, from: Vector3) -> void:
	if h["plan"] == "charge" or (not h.has("hurt") and h["plan"] != "flee" and _may_charge(h, 1.0)):
		return
	var before: String = h["plan"]
	super(h, from)
	if h["plan"] != "flee" or before == "flee":
		return
	var k: Dictionary = GAME[h["kind"]]
	if k.has("wet"):
		var w := _nearest_to(waters, h["at"])
		if _flat(w, h["at"]) > 14.0:
			h["goal"] = _inside(w)
	elif not k.has("soft") and _members(h).size() >= 4:
		_tell("stampede", [h["at"], k.get("heavy", 1.4)])

func _limp_off(h: Dictionary, from: Vector3) -> void:
	if h["plan"] == "charge" or _may_charge(h, 1.25):
		return
	super(h, from)

func _all_stop(h: Dictionary, what: String, seconds: float) -> void:
	if h["plan"] != "charge":
		super(h, what, seconds)

func _tell_stamp(b: Beast) -> void:
	if GAME[b.kind].has("temper") or GAME[b.kind].has("soft"):
		_tell_sound("alarm", b)          # a warning, and worth listening to
	else:
		super(b)

## Tells the other player and does it here too.
func _tell(what: String, args: Array) -> void:
	if online:
		Net.send("tell", [what, args])
	_told_here(what, args)

# ---------------------------------------------------------------- charges

func _spot_of(who: int) -> Vector3:
	return pos if who == _me else friend_pos

func _low_of(who: int) -> int:
	return stance if who == _me else friend_posture

func _may_charge(h: Dictionary, more: float) -> bool:
	var k: Dictionary = GAME[h["kind"]]
	if not k.has("temper") or phase != "drive" or closing > 0:
		return false
	var who := _me
	if online and _flat(friend_pos, h["at"]) < _flat(pos, h["at"]):
		who = 3 - _me
	if _flat(_spot_of(who), h["at"]) > k["near"] * more or _low_of(who) == SIT or run_time < _mercy[who]:
		return false
	if herds.values().any(func(o): return o["plan"] == "charge" and o["who"] == who):
		return false
	if randf() > k["temper"] * more * [0.5, 1.0, 1.3][Config.difficulty]:
		_mercy[who] = maxf(_mercy[who], run_time + 4.0)       # it has made up its mind to go
		return false
	_charge(h, who)
	return true

func _charge(h: Dictionary, who: int) -> void:
	var list := _members(h)
	if list.is_empty():
		return
	h["plan"] = "charge"
	h["who"] = who
	h["until"] = maxf(h["until"], run_time + 16.0) if h.has("hurt") else run_time + 16.0
	h["turn"] = run_time + 16.0
	h["pause"] = 0.0
	_tell("charge", [list[0].id, who])

func _ponder(h: Dictionary, dt: float) -> void:
	if h["plan"] != "charge":
		super(h, dt)
		return
	var list := _members(h)
	if list.is_empty():
		return
	var lead: Beast = list[0]
	h["at"] = lead.ground
	var at := _spot_of(h["who"])
	var far := _flat(at, lead.ground)
	if far < 3.5 and _low_of(h["who"]) != SIT:
		_mercy[h["who"]] = run_time + 75.0
		_tell("knocked", [lead.id, h["who"]])
		_break_off(h, lead, at)
	elif far > 140.0 or run_time > h["turn"] or _low_of(h["who"]) == SIT:
		_mercy[h["who"]] = run_time + 25.0
		_tell("turned", [lead.id, h["who"]])
		_break_off(h, lead, at)
	elif lead.pace <= 0.0 or lead.state != "charge" or _flat(lead.to, at) > 2.5:
		_send_to(lead, at, GAME[h["kind"]]["rush"] * [0.62, 0.8, 0.95][Config.difficulty], "charge")

func _break_off(h: Dictionary, lead: Beast, from: Vector3) -> void:
	h["plan"] = "hurt" if h.has("hurt") else "browse"
	h["goal"] = lead.ground
	lead.fear = 0.0
	if h.has("hurt"):
		_limp_off(h, from)
	else:
		_flee(h, from)

func _resolve(id: int, what: String, run: float, who: int, place_ := "") -> void:
	var b := _bird(id) as Beast
	var charging := b != null and b.state == "charge"
	var at: int = herds.get(b.herd, {}).get("who", who) if b else who
	super(id, what, 0.0 if charging else run, who, place_)
	if charging and birds.has(b) and randf() < 0.55:
		var h: Dictionary = herds.get(b.herd, {})
		if not h.is_empty() and h["plan"] != "charge":
			_charge(h, at)

func _hurt(b: Beast, what: String, who: int) -> void:
	super(b, what, who)
	_beast_sound("alarm", b)

func _told_here(what: String, args: Array) -> void:
	match what:
		"stampede":
			Sfx.at("stampede", _down(args[0]), 3.0, 24.0, clampf(args[1] * 0.75, 0.75, 1.1), true)
		"charge":
			var b := _bird(args[0]) as Beast
			if b == null:
				return
			_beast_sound("alarm", b)
			if args[1] == _me:
				_walk_to = null if stance != RIDE else _walk_to
				Speech.now("Charge! %s, %s, %d metres!%s" % [b.label.capitalize(), side_name(_angle_to(b.pos)), roundi(_flat(b.pos, pos)), " Drive!" if stance == RIDE else " V turns you to face it. Shoot!"])
			elif _flat(b.pos, pos) < 250.0:
				Speech.queue("A %s is charging %s!" % [b.label, Net.friend])
		"turned":
			var b := _bird(args[0]) as Beast
			if b and args[1] == _me:
				Speech.queue("The %s has turned away." % b.label)
		"knocked":
			var b := _bird(args[0]) as Beast
			var name_ := b.label if b else "animal"
			if args[1] == _me:
				_knocked_down(name_)
			else:
				Sfx.at("knocked", friend_pos, 4.0, 14.0)
				Speech.queue("%s has been knocked down by a %s." % [Net.friend, name_])
		"gone":
			_forget(args[0])

## It hurts, but nobody dies. The guide scares it off.
func _knocked_down(name_: String) -> void:
	knocks += 1
	Sfx.flat("knocked", 0.0)
	if stance == RIDE:
		_dismount()
	stance = LIE
	_hid = false
	_walk_to = null
	_down_for = 6.0
	_shake = 45.0
	_climbing = 0.0
	reload_left = 0.0
	_pouring = 0.0
	rumble.emit(1.0, 0.5)
	get_tree().create_timer(1.3, false).timeout.connect(func(): if phase == "drive": Sfx.at("ds_308", pos + Vector3(4, 1, 6), -6.0, 9.0))
	Speech.now("The %s knocks you down! Your guide fires in the air to drive it off." % name_)

func _on_the_move(b: Bird) -> bool:
	return (b as Beast).state in ["run", "charge"]

# ---------------------------------------------------------------- sounds they make

func _beast_sound(what: String, b: Beast) -> void:
	var k: Dictionary = GAME[b.kind]
	var s = k["alarm" if what == "alarm" else "voice"]
	Sfx.at(s.pick_random() if s is Array else s, b.pos + Vector3(0, 0.5, 0), 0.0, k["carry"], randf_range(0.95, 1.04) * k.get("pitch", 1.0), true)

func _footfall(b: Beast, fast: bool) -> void:
	var k: Dictionary = GAME[b.kind]
	if fast and run_time - b.splashed > 3.0 and surface_at(b.ground) == "water":
		b.splashed = run_time
		Sfx.at("splash_big", b.ground, 4.0, 18.0, randf_range(0.85, 1.05) * (0.8 if k.has("heavy") else 1.0))
	elif k.has("heavy"):
		Sfx.at("step_heavy", b.ground, 6.0 if fast else 1.0, 20.0, randf_range(0.92, 1.08) * k["heavy"])
	elif k.has("soft"):
		Sfx.at("deer_step_" + _zone(b.ground)["feet"], b.ground, 0.0 if fast else -7.0, 12.0, randf_range(0.9, 1.05))
	else:
		super(b, fast)

func _thud(kind: String) -> float:
	return clampf(1.25 - 0.3 * GAME[kind]["chest"], 0.6, 1.1)

# ---------------------------------------------------------------- how big it is

func _rack_text(kind: String, points: int) -> String:
	var k: Dictionary = GAME[kind]
	if points <= 0 or not k.has("rack"):
		return ""
	if k["rack"] == "body":
		return "is %d centimetres long" % points
	return "has %s%s %d centimetres %s" % ["a " if k["rack"] == "horn" else "", k["rack"], points, "across" if k.has("across") else "long"]

func _look_over(b: Beast) -> String:
	var how := "very big" if _heft(b) > 0.75 else ("big" if _heft(b) > 0.45 else ("ordinary sized" if _heft(b) > 0.15 else "small"))
	var text := " %s one" % ["An " + how if how == "ordinary sized" else "A " + how]
	var rack := _rack_text(b.kind, b.points)
	if rack != "":
		text += ", and it " + rack if _flat(b.pos, pos) < _sight() * 0.75 else ", too far to judge the " + ("length" if GAME[b.kind]["rack"] == "body" else GAME[b.kind]["rack"])
	return text + "."

func _size_text(d: Dictionary) -> String:
	var rack := _rack_text(d["kind"], d["points"])
	return "It %sweighs %d kilos" % [rack + ", and " if rack != "" else "", d["kg"]]

func _best_rack(kind: String) -> String:
	return "the longest" if GAME[kind]["rack"] == "body" else ("the widest " if GAME[kind].has("across") else "the longest ") + GAME[kind]["rack"]

func _prize(b: Bird) -> String:
	var d := b as Beast
	return "%s, %d kilos%s" % [_a(d.label), d.kg, _friend_score(d) if online else ""]

# ---------------------------------------------------------------- points and tasks

func _mode() -> String:
	return "safari"

func _prices() -> Dictionary:
	return WORTH

func _rack_word(kind: String) -> String:
	var rack: String = GAME[kind].get("rack", "")
	return "length" if rack == "body" else rack

static func _worth(kind: String, kilos: int, rack: int, marks: Array) -> Dictionary:
	return _price(GAME[kind], WORTH[kind], kilos, rack, marks)

## For How to play.
static func points_help() -> String:
	var list := []
	for k in WORTH:
		list.append("%s %d" % [GAME[k]["name"], WORTH[k]])
	return "What each safari animal is worth before its size and your shot are added: " + ", ".join(list) + "."

## Tusks and horns count for the longest of the day, but not the length of a crocodile.
func _note_big(list: Array, d: Dictionary) -> void:
	var one := d
	if GAME[d["kind"]].get("rack", "") == "body":
		one = d.duplicate()
		one["points"] = 0
	super(list, one)

# ---------------------------------------------------------------- with a friend

func _on_told(what: String, args: Array) -> void:
	if phase == "walk" and what == "land":
		_use_map()
		wind = args[0]
		_wind_goal = wind
		_arrive_at(args[1])
		friend_pos = args[2]
	elif phase == "drive" and what == "tracks":
		tracks.append_array(args[0])
		if tracks.size() > _tracks_kept():
			tracks = tracks.slice(_tracks_kept() / 4)
	elif phase == "drive" and what in ["stampede", "charge", "turned", "knocked", "gone"]:
		_told_here(what, args)
	else:
		super(what, args)

## Your friend's engine is heard wherever they drive.
func _on_friend_moved(to: Vector3, their_time: float, posture: int, noise: float) -> void:
	var since := _clock - _friend_seen_at
	if since > 0.02:
		_friend_speed = lerpf(_friend_speed, clampf(_flat(to, friend_pos) / since, 0.0, TOP_SPEED), 0.35)
		_friend_seen_at = _clock
	var riding := posture == RIDE and noise > 0.5
	if riding and _friend_engine == null and phase == "drive":
		Sfx.at("atv_start", to, 0.0, 14.0)
		_friend_engine = Sfx.loop_at("atv_run", to, 0.0, 14.0)
	elif not riding and _friend_engine:
		Sfx.release(_friend_engine)
		_friend_engine = null
		Sfx.at("atv_stop", to, 0.0, 12.0)
	if _friend_engine:
		_friend_engine.pitch = 0.62 + 0.85 * _friend_speed / TOP_SPEED
	if posture != friend_posture:
		_friend_speed = 0.0          # getting on or off is a step to the side, not driving
	if posture == BACK and friend_posture != BACK and phase == "drive" and stance == RIDE:
		Sfx.flat("stance", -4.0)
		Speech.queue("%s gets on the back. You drive, and they can shoot. Slow down if they want to get off." % Net.friend)
	elif friend_posture == BACK and posture == STAND and stance == RIDE:
		Sfx.flat("stance", -4.0)
		Speech.queue("%s has got off." % Net.friend)
	if posture >= RIDE:
		_friend_step = -INF
	elif _friend_step < 0.0:
		_friend_step = 0.0
	super(to, their_time, posture, noise)

func _take_over() -> void:
	if _friend_engine:
		Sfx.release(_friend_engine)
		_friend_engine = null
	super()
	_feeds.clear()
	if asleep.is_empty():
		_stock()
		asleep = asleep.filter(func(s): return _flat(s["at"], pos) > WAKE)

# ---------------------------------------------------------------- finishing and help

func _end_drive() -> void:
	_stop_engine()
	Sfx.release(_friend_engine)
	_friend_engine = null
	_down_for = 0.0
	_pouring = 0.0
	if stance >= RIDE:
		stance = STAND
	asleep.clear()
	Config.save()
	super()

func _finish_day() -> void:
	phase = "over"
	day_over.emit(_summary({"mode": "safari", "kinds": by_kind, "seen": seen, "furthest": furthest, "moving": hopping, "came": came, "lost": _wounded.size(), "biggest": biggest, "friend_biggest": friend_biggest, "site": PLACE["name"], "knocks": knocks, "driven": driven, "points": points, "friend_points": friend_points, "top": top, "friend_top": friend_top, "untagged": untagged, "friend_untagged": friend_untagged, "tasks": _task_report()}))

func _exit_tree() -> void:
	Config.save()            # what is left in the tank
	super()

func where_am_i() -> void:
	var land := _zone(pos)
	var under: String = {"leaves": "dead leaves", "sand": "sand", "gravel": "loose stones", "grass": "grass", "dirt": "dry earth", "mud": "mud", "water": "wet ground by the water"}[surface_at(pos)]
	var facing: String = ["north", "north east", "east", "south east", "south", "south west", "west", "north west"][posmod(roundi(yaw / 45.0), 8)]
	var a := deg_to_rad(yaw)
	var slope := _ground_y(pos + Vector3(sin(a), 0, -cos(a)) * 15.0) - _ground_y(pos)
	var lie := " The ground %s ahead." % ("rises" if slope > 0.0 else "falls") if absf(slope) > 2.0 else ""
	var camp := 0
	for i in _map_camps.size():
		if _flat(_map_camps[i], pos) < _flat(_map_camps[camp], pos):
			camp = i
	Speech.now("In the %s, facing %s, %s%s, on %s.%s%s The wind is blowing %s. %s camp is %s.%s" % [land["name"], facing, POSTURE[stance], ", hidden" if _hid and stance != SIT else "", under, lie, " Rifle %s." % ("level" if absf(pitch) < 1.0 else "%d degrees %s" % [roundi(absf(pitch)), "up" if pitch > 0.0 else "down"]) if stance != RIDE else "", _wind_side(),
		LANDS[camp]["name"].left(1).to_upper() + LANDS[camp]["name"].substr(1), _direction(_map_camps[camp]) if _flat(_map_camps[camp], pos) > 5.0 else "here", " " + _petrol_text() + (" %s is on the back." % Net.friend if online and friend_posture == BACK else "") if stance == RIDE else ""])

func _petrol_text() -> String:
	return "%d litres of petrol and %s." % [ceili(Config.petrol), Match._count(Config.cans, "can")]

## When something is charging, V turns you to face it.
func call_bird() -> void:
	if _down_for > 0.0:
		return
	for b in birds:
		if (b as Beast).state == "charge" and _flat(b.pos, pos) < 150.0 and stance != RIDE:
			yaw = wrapf(yaw + _angle_to(b.pos), -180.0, 180.0)
			_yaw_v = 0.0
			Speech.now("%d metres!" % roundi(_flat(b.pos, pos)))
			return
	super()

func status() -> void:
	var score := "%s, %s. %s loaded.%s" % [_tally(hits), _count(shots, "shot"), _count(loaded(), "round"), " %s to tag." % _tally(_to_tag()) if _to_tag() > 0 else ""]
	if phase == "drive":
		score = _clock_text("left") + score
	if Config.atv:
		score += " " + _petrol_text()
	if online:
		score += " " + _standing()
	elif was_online:
		score += " You have %d points." % points
	Speech.now(score)
