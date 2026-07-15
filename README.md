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

# technical details:

## palettes

palette 0 is just a mismash of character and thatch roof cottage stage palettes.
palette 1 TODO DELETEME is the old quantized world map palette (sheet #9).
palette 2 is the palette for narshe (sheet #10)
palettes 3-13 go with monster sheets #11-21
palettes 14-21 go with battle animation sheets #22-28
palette 22 goes with world map sheet #29 and tilemap #0
palette 23 goes with world map sheet #30 and tilemap #1
palette 24 goes with sheet #32 for chocobo, magitech, and raft
palette 25 goes with indoors voxelmaps 13-23 sheet #31
palette 26 goes with sheet #33 the narshe cliff background
palette 27 goes with sheet 34 the narshe inner mines
palette 28 goes with sheet 35

## sheets

sheets 0 - 7 is characters, goes with palette #0.
	char sprites are 24x16
	so there are 16 x 10 char sprites per sprite sheet
	so there are 160 frames in a sprite sheet
	there are 4 chars per sprite sheet
	so there are 40 frames per char x 4 chars per sprite sheet
	( I had to cut out riding animation, and now I regret that, TODO maybe reduce it to 3 per frame ... then I have to move everything around ...)

sheet 8 is the tilemap sheet.  goes with palette #0.

sheet 9 TODO DELETEME is the old quantized world tilesheet which is no longer used, goes with palette #1.

sheet 10 is the narshe tilesheet, goes with palette #2

sheets 11-21 are monster sheets, goes with palettes 3-13.  TODO store tiles only, like battle anim.  TODO bitplanes.  TODO better palettes?

sheets 22-28 are battle animation tile sheets, goes with palettes 14-21.  22-23 are 2bpp, 24-28 are 3bpp.  TODO bitplanes?

sheet 29 goes with tilemap 0, which is the world map generated via ROM export.
sheet 30 goes with tilemap 1, which is the world map generated via ROM export.

sheet 31 is tile sheet for narshe indoors
sheet 32 is movement sprites: chocobo, magitech, raft
sheet 33 is the narshe cliff background
sheet 34 is narshe inner mines, goes with palette 27
sheet 35 is narshe steam / chimney smoke, goes with palette 28.  both the palette and the sheet can probably be put somewhere else to save space...

## voxelmaps:

`main.lua`'s `voxelmapNameForIndex` should be the definitive list of indexes.

0 = sabin's house (sheet #8, palette #0)
1 = thamasa (sheet #8, palette #0)
2 = orbonne monestary (sheet #8, palette #0)
3 = temp procedural world I made
4 = figaro castle library
5 = world of balance cube-world map, goes with sheet #29 and palette #22)

6-11 = world of balance faces as 144x144x1 voxelmaps, because i'm too lazy to implement walking on walls.
	they all go with sheet #29 and palette #22
6 = start side
7 = east of it
8 = west of it (where I put vector)
9 = all ocean, back of the world
10 = all ocean north pole
11 = all ocean south pole

12 = narshe, lower, outside. (sheet #10, palette #2)
13 = narshe 2nd area that leads up to the mines ... and maybe narshe 3rd area snow plains ... and maybe 4th area snowy rocky cliff

14 = narshe weapon shop (1st row 2nd col in sheet ... and 2nd row 2nd's bed)
15 = narshe armor shop (1st row 1st in sheet)
16 = narshe item shop (1st row 3rd in sheet)
17 = narshe relic shop (1st row 4th in sheet)
18 = narshe inn (2nd row, 1st col, in sheet
19 = narshe elder's house
20 = narshe treasure room
21 = narshe arvis's house
22 = narshe house of old man in bed downstairs
23 = narshe tutorial house

24 = narshe intro cliff
25 = narshe north caves

TODO:
- caves ... lots of caves ...
- chocobo stable

## tilemaps:

0 = WoB rip from game, goes with sheet 29 and palette 22
1 = WoR rip from game, goes with sheet 30 and palette 23

## meshes:

mesh vertex are from ([-32768, 32767] + 1/2) / 256.
on load vertexes are scaled up by 256
voxels use unit meshes within [-16384,16384] mapped to [-1/2, 1/2]
such that in .obj files, -64 maps to mesh coord -16384 maps to voxel coord -1/2
	and 64 maps to mesh coord 16384 maps to voxel coord 1/2
mesh texcoords are float [0,1] from ([-128, 127] + 1/2) / 256

0 = cube
1 = slope from x-=z- to x+=z+, with 16x16 texcoords
2 = quad with 16x16 texcoords, y-flipped so in a RHS system with x-right y-up the sprites will look correct
3 = quad with 8x8 texcoords, y-flipped so in a RHS system with x-right y-up the sprites will look correct
4 = cube with top = 16x16 texcoords, sides = v+16, bottom = v+32
5 = slope from x-=z- to x+=z+, with 16x16 texcoords, sides = v+16, bottom = v+32
6 = cube like #4 but half high
7 = slope like #5 but half high (z from -1/2 to 0)
8 = solid half on bottom, slope on top.
9 = cube like #4 but xy edge clipped at y=1/2-x
10 = quad on yz plane, fixed to the x+ side ... basically just the x+ face of our cubes but not quite along x+ so it doesn't occlude.  good for fences.
	- hmm TODO this is for fences ... how to do them with collision ... maybe they should be voxel-centered after all ...
11 = barrel.  rounded cube with top = 16x16 texcoords, sides = v+16, bottom = v+0 (same as top)
12 = half-high wedge for the tops of houses
	- this is a classic example where no plane of the mesh represents the surface plane (which should be (0,0,1,0)
13 = well.  copy of 11, half high, 40% wider, and maybe with some wood boards set up for the bucket and crank.
14 = half-tile high with half-tile in front that is stairs, then rounded on sides to extend over the unit bounds by 1/2 or so.
15 = quad with 16x16 texcoords (like #2) but two of them along the x and y planes so their intersecting axis is along z. used for + trees.
16 = cube like 0 but with no z- side.  good for occluding the bottom of your level.
17 = cube like 4 but with ... x-axis mirrored, and handedness converted back to rhs.
18 = cube like 0 but with ... x-axis mirrored, and handedness converted back to rhs.
19 = cube like 0 but only bottom 1/4 is used.  honestly I made this with the intention of flipping it over and using it for a wood bridge.
20 = narshe sloped chimney
21 = thamasa square chimney
22 = corner profile: 0,0,0,1.  edges x- and y- are on z=0, then x+ and y+ slope up to z=1 (1 corner up)
23 = corner profile: 0,1,0,1.  center edge along x=y is at z=1, other two corners are at z=-1 (2 corners up saddle)
24 = corner profile: 0,0,0,1.  `z=x+y+1`, same as 22 but with edge flipped so that 1/2 is empty and the other 1/2 is a slope from z=-1 to z=1 at the corner.
25 = corner profile: 0,1,1,1.  slope from x-,y- at z- up to middle edge, fits with 24 to make a 2:1 slope along diagonal, also fits with one-corner-down.
26 = tombstone for thamasa
27 = quad + like 15 but offset, used for single trees in the world map
28 = quad + like 15 but double, used for double trees in the world map
29 = quad double + like 27, used for forests in the world map

TODO MAYBE one like 23 saddle but with top quad's edges flipped so low has the folding edge, not high.

maybe make a ... cube like 0 except with no z- face.  great for optimizing bottom-borders where you never plan to see the bottom.
either that or should I give all voxelmaps this flag, for which sides to occlude?

# data blobs

List of blobs is in `scripts/getblobs.rua` and in `blobs.lua`.

# utilities:

`reset.sh`
- flushes the `code.lua` from any amalgamation of a `n9a x` command that might have been used for debugging
- resets meshes from their `meshes-with-comments/` version.
- rebuilds the `voxelplanes.lua` file using the `regen-voxelplanes.rua` script (`.rua` is the lua-langfix extension).

`scripts/build-world-voxelmap.rua` = script for generating the cube-world based on the original ROM.

[tile quantizer)[https://github.com/thenumbernine/quantize-tiles] = is useful.

NuMo9's `extra-scripts/multi-atlas.rua` is also useful.

# some thoughts on scale, if everything was continuous ...

- world map is 256x256 tilse ...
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


# todo/bugs

- langfix is fixed with transpile-caching, but it would be nice to make it faster to parse eventually.
	- along with this, a binary-cache would be nice, but then I'd have to change the filename save mechanism.

- finish attack and spells/skills targetting

- subskills and Item has messed up windows
- a few actions still need to be coded:
	Sketch, Control, Rage, Mimic, Defend, X Magic, Health, Shock

- need to grey out / disable battlewin while an action plays out (no issuing multiple commands)
	- it's technically disabled cuz theres an invisible window over it in the stack, but you cant see that.

- need a way to run from battles (by moving to border and rolling/begging to leave?)
- need bigger battle areas?

- oh yeah all the angles are off by 90 because angle=0 corresponds to x+ (like it always does everywhere)
	- but I coded the view angle to by angle=0 defaults to y+ = fwd (like with the fantasy console, except with y not flipped so y+ is up, as it is in OpenGL)

- spells still target dead units when they shouldn't

- refresh battle window upon changing job or skill mid battle (tho you shouldnt be able to i guess)

- bring back area-generator tile display
	- should I also bring back 'ok'/'no' to verify?
	- or nah just do preview while choosing tile?

- move .affiliation to player?

- make battle menu disable while actions are going on ... or else itll let you Fight twice.

pruning old data:
- get rid of the procedural world, voxelmap #3? or nah, and build another game off this? or nah and do that in another repo?
- get rid of the cube world for now.

- make sure daylight vs torchlight setup changes upon stage change

- Fight isn't letting me select the tile ... only sometimes ... maybe it was the weapon I was equipped with?

- battle unit hp/mp/status window doesnt update immediately upon damage

--------------------------------------------------------------------- TODO LIST RESET ---------------------------------------------------------------------

- NPCs should be hidden but aren't
- tombstones for dead entities
- "got exp" announcements at the end of battle
- after-battle, party should be visible but it isn't ... until it hits another touch-trigger
- regen the dialog text with proper escape codes in place
- npcs with no sprite should be .hidden, instead of showing "?"
- integrate with Save so I don't have to watch the intro over and over...
- sometimes script shoudl be tracking player but isn't ?  is that right?  like intro to 19?

--------------------------------------------------------------------- TODO LIST RESET AGAIN ---------------------------------------------------------------------

- sometimes when leaving a battle and hitting a set-map-touch-trigger, the map will change but your position won't.
- need to make beams have proper spell-effects ... and make them line-of-sight, target any tile 3 range, but fire and trace and hit all enemies in a line (even through enemies)
- for scripted battles, allow for hints on where to place the monsters.
- playing `objAction` sequences, timing is off.  this goes all the way down into anims.lua and Entity:runAnim()
- I need to restrict autogen-game L2/R2 party switching to only allow during multi-party events.
- missing whatever code is in the terra flashback kefka magitek with soliders battle that makes him laugh and say "good good, let your hatred flow!"
- terra flashback, setmap 244 zigguart top, all soldiers should be visible, but they are not... no start-event ... should no-start-event have default all-visible?  should visibility just not be cleared?  is something else i'm missing?
- same with when locke jumps down to terra and moogles... all should start visible instead of hidden...
- hold 'y' to run should double your animation
- item-skill-menu needs to filter out items you don't have
- sometimes walking will skate
- soldier waved1 is missing


- changing stages:
- input: event? async? entrance?
- output: hide/show/no-change to npcs, to party
- desired:
map 23  event=FALSE async=TRUE. narshe tritoch hilltop.  npcs hidden (otherwise there'd be a lot of soldiers), ✅  works.
map 20  event=TRUE  async=TRUE. narshe. npcs visible, ✅  works
map 244 event=FALSE async=TRUE. zigguart top. npcs hidden, ✅  works
map 18  event=FALSE async=FALSE. narshe distant hill. but there's no npcs to hide/show anyways so ✅  works
map 19  event=FALSE async=TRUE. narshe intro. i think all the npcs start off-screen anyways so works
map 39  entrance=TRUE, north narshe intro, same, works
map 41  entrance=TRUE. whelk cave intro. needs no npcs visible.
map 42  entrance=TRUE. tritoch cave intro. tritoch npc needs to be visible!
map 30  event=FALSE async=TRUE. arvis' house. npcs hidden == good and works
map 19  event=FALSE async=TRUE. narshe outside. npcs start hidden and then manually show ... works
- it even starts with an terra.hidden=true ...
map 30, event=FALSE async=FALSE.
	BAD
	terra is hidden! but needs to be visible!
map 20  entrance=TRUE. out the back door to narshe outdoors.  objs are manually made visible anyways. works.
map 50  entrance=TRUE, npcs need to start *HIDDEN* here......... then they are manually revealed...
map 51  event=FALSE async=TRUE,  moogle battle, terra falls, works
map 250 event=FALSE async=FALSE. vector top room.  npcs need to start *HIDDEN* here.
map 5   event=FALSE async=TRUE.  empty map, i think there's mog npc but it needs to be hidden.
map 244 event=FALSE async=TRUE.  vector top.  npcs need to start visible.
