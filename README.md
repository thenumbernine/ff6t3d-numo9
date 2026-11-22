# goal:

- splash screen ...
	- pick file ...
		- load files will have teams saved ...
- in game
	- menu lets you see units (already done)
		- menu for choosing class
		- should I do the stupid CCTRPG idea?
- battles
- pathfinding of enemies
- animation of walking

# utilities:

- `build-autogen-tilemaps.rua` = build tilemaps used for autogen stages.  placed in `scripts/autogen-tilemaps`.
- `build-autogen-voxelmaps.rua` = build voxelmaps to-be-used for autogen stages (exclusive with `build-autogen-tilemaps.rua`, and gotta change the code, use one or the other, it's on tilemaps right now.)  placed in `scripts/autogen-voxelmaps`.
- `build-charstats.rua` = builds `src/ff6/charstats.lua`.
- `build-espers.lua` = builds `src/ff6/espers.lua`.
- `build-event-script.rua` = builds `scripts/generated-game-event-script.rua`
- `build-items.rua` = builds `src/ff6/items.lua`.
- `build-monster-battle-script.rua` = builds `src/ff6/monster-battle-script.lua`.
- `build-monster-formations.rua` = builds `src/ff6/monster-formations.lua`.
- `build-monsters.rua` = builds `src/ff6/monsters.lua`.
- `build-shops.lua` = builds `src/ff6/shops.lua`.
- `build-spells.rua` = builds `src/ff6/spells.lua`.
- `build-stages.rua` = builds `src/ff6/stage/*.lua`.
- `build-tutorial-house-voxelmap.lua` = old and probably broken.
- `build-voxelplanes.rua` = builds `src/voxelplanes.lua`.
- `getblobs.rua` = extracts a few of the `data*.bin` blobs.
- `mountains.rua` = build info on where mountains go.
- `build-world-voxelmap.rua` = script for generating the cube-world based on the original ROM.
- `makesteps.rua`
- [tile quantizer)[https://github.com/thenumbernine/quantize-tiles] = is useful.
- NuMo9's `extra-scripts/multi-atlas.rua` is also useful.

# some thoughts on scale, if everything was continuous ...

- world map is 256x256 tiles ...
- towns on the world map are 1x1, 2x1, 2x2, 3x2 in size
	- towns themselves, on the exterior ...
		- albrook = 64 x 30
		- chocobo stable = 16 x 16
		- crazy old mans house = 16 x 16
		- doma castle = 64 x 64
		- dragons neck cabin = 16 x 16
		- figaro castle = 64 x 64
		- floating continent = 128 x 64
		- imperial base = 32 x 32
		- imperial camp = 48 x 48
		- jidoor = 32 x 64
		- kohlingen = 32 x 32
		- maranda = 32 x 32
		- mobliz = 32 x 32
		- narshe = 64 x 64
		- nikeah = 32 x 64
		- sabin's house = 16 x 16
		- south figaro = 64 x 64
		- thamasa = 64 x 48
		- tzen = 32 x 32
		- vector = 64 x 64
		- zozo = 64 x 64

So if a single tile on the world map represents 16x to 64x more tiles in a town map ...
And then town doors, going inside is something like 5x bigger than outside ...

1m x 5 x 32 x 256 = 40960 ... close to how many km the earth is around ... still 1000x smaller than Earth though
... earth, for spherical approx of circumference of 4e+5 km has surface-area of 1.6e+9/pi km^2 ~ 5e+8 km^2

# thoughts on original game data:

how about grouping all maps by their gfxs ...
each of these 4x gfxs represents a 256x256 sheet that uses 128 colors.
so, palette aside, i could make one sheet per entry here and have sheets for all maps...
however, most their tiles are redudnant, and i could get by with much fewer sheets...
map indexes per gfx sets:
	["0/0/0/0"]={0, 1, 2, 45, 46, 199, 222, 223, 224, 227, 228, 229, 230, 286},
	["0/1/2/3"]={54, 55, 56},
	["0/1/53/64"]={67, 236},
	["0/51/9/1"]={120, 121, 125, 210, 285, 407},
	["10/11/33/8"]={284, 305, 306, 323, 324},
	["10/11/7/8"]={47, 74, 75, 169, 198, 392},
	["10/30/31/32"]={19, 20, 21, 32, 33, 39},
	["12/13/8/19"]={91, 122, 187, 220, 332},
	["14/17/18/4"]={219},
	["14/17/18/5"]={109, 110, 111, 112, 150, 154, 183},
	["14/49/14/14"]={36, 37, 38, 40, 41, 42, 43, 44, 48, 49, 50, 51, 52, 53, 68, 69, 70, 72, 73, 90, 92, 114, 175, 275, 281, 282, 283, 313, 314, 315, 316, 319, 320, 353, 358, 382, 383, 384, 385, 386, 387, 388, 401, 402, 404, 405},
	["15/16/17/18"]={57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 89, 123, 124, 126, 232, 237, 238, 406, 408, 413},
	["20/5/5/5"]={113, 168, 190, 390},
	["21/22/17/0"]={117, 118, 119},
	["23/24/0/0"]={155},
	["23/24/0/17"]={100, 103, 167, 179, 180, 212, 213, 218, 276, 277, 278, 279, 280, 371, 375},
	["25/17/27/26"]={15, 24, 25, 26, 27, 28, 29, 30, 31, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 94, 104, 105, 106, 107, 116, 128, 160, 161, 162, 163, 164, 165, 171, 172, 173, 186, 191, 192, 193, 194, 195, 196, 197, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 225, 226, 245, 246, 247, 248, 249, 288, 289, 290, 307, 308, 309, 310, 311, 312, 325, 326, 327, 328, 330, 345, 346, 347, 348, 349, 350, 365, 366, 367, 368, 369, 370, 378, 379, 397},
	["25/46/81/17"]={298, 299, 300, 301},
	["28/29/47/50"]={71, 95, 96, 97, 99, 101, 102, 108, 129, 176, 178, 181, 214, 374, 381},
	["28/29/53/50"]={98, 166, 177, 318, 372},
	["28/29/53/64"]={136, 156, 373},
	["28/29/80/0"]={399},
	["28/71/0/0"]={398, 400, 403},
	["34/0/31/32"]={18, 22, 23, 34, 35, 211},
	["35/36/66/0"]={259, 357},
	["35/36/66/53"]={336},
	["35/36/66/62"]={261, 334},
	["35/36/66/64"]={356},
	["35/36/66/79"]={256, 287, 293, 294, 295, 303, 338, 339, 411},
	["37/5/6/7"]={351},
	["38/39/40/74"]={137, 138, 139, 140, 141, 142, 143},
	["4/5/52/7"]={14, 16, 93, 115, 127, 131, 148, 157, 158, 182, 184, 185, 188, 189, 217, 297, 302, 340, 341, 342, 343, 344, 395, 396, 414},
	["4/5/6/7"]={159, 170, 389},
	["42/17/27/0"]={3, 4, 5, 9, 144, 145, 146, 147, 149, 151, 152, 153, 321, 322},
	["43/44/6/7"]={221, 359, 360, 361, 362, 363, 364},
	["45/11/57/8"]={240, 242, 253, 377},
	["48/49/0/0"]={376, 380, 393, 394},
	["54/55/56/57"]={262, 263, 266, 296, 333, 409, 410},
	["54/55/56/58"]={254, 265, 267, 268, 269, 270, 271, 272, 273, 274, 292, 352, 355},
	["54/55/56/78"]={264},
	["61/59/60/60"]={7, 8},
	["61/59/60/62"]={12},
	["61/62/79/62"]={6, 10, 11, 13, 17, 215},
	["63/49/0/0"]={317},
	["65/41/66/18"]={130, 132, 133, 134, 135, 174, 216},
	["67/55/68/57"]={243, 257, 258, 260, 329, 337},
	["67/55/69/70"]={241, 244},
	["72/17/27/18"]={250, 251, 252, 255, 291, 304, 331, 335, 354, 412},
	["73/3/15/15"]={231, 233, 235, 239},
	["73/3/75/75"]={234},
	["75/76/14/77"]={391}
... in fact, it's not the map index that I should be correlating with the gfx indexes,
 it's the tile data index, because that is the map.  the "map" in ff6tools is really my "scene" object, i.e. tiles, palettes, objects, etc.

mountain outdoors:
- in-game-maps

cave indoors:
- in-game-maps 36, 38, 40, 41, 42, 43,  use tilesets 9, 38 both which use gfxs 14/49/14/14 & palette 21 (more blue)
- in-game-map 37, 44 (moogle cave) uses same but palette 5 (more pale)
- ... so we can put all these into the same sprite-sheet and palette and use with these voxelmaps


# TODO/BUGS

- finish vanilla targeting for attacks, spells, skills, items, etc
- spells still target dead units when they shouldn't
- a few actions still need to be coded: Sketch, Control, Rage, Mimic, Defend, X Magic, Health, Shock
- subskills can repeatedly trigger and run until the first resolves.  need to grey out upon selection.
- need a way to run from battles (by moving to border and rolling/begging to leave?)
- need bigger battle areas?
- make sure daylight vs torchlight setup changes upon stage change
- sometimes when leaving a battle and hitting a set-map-touch-trigger, the map will change but your position won't.
- need to make beams have proper spell-effects ... and make them line-of-sight, target any tile 3 range, but fire and trace and hit all enemies in a line (even through enemies)
- for scripted battles, allow for hints on where to place the monsters?
- missing whatever code is in the terra flashback kefka magitek with soliders battle that makes him laugh and say "good good, let your hatred flow!"
- sometimes walking will skate
