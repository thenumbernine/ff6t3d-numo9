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

## sheets

sheets 0 - 7 is characters, goes with palette #0.
char sprites are 24x16
so there are 16 x 10 char sprites per sprite sheet
so there are 160 frames in a sprite sheet
there are 4 chars per sprite sheet
so there are 40 frames per char x 4 chars per sprite sheet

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


## voxelmaps:

0 = sabin's house (sheet #8, palette #0)
1 = thamasa (sheet #8, palette #0)
2 = orbonne monestary (sheet #8, palette #0)
3 = temp procedural world I made
4 = figaro castle library
5 = world of balance cube-world map, goes with sheet #29 and palette #22)
6 = narshe, lower, outside. (sheet #10, palette #2)

7-12 = world of balance faces as 144x144x1 voxelmaps, because i'm too lazy to implement walking on walls.
	they all go with sheet #29 and palette #22
7 = start side
8 = east of it
9 = west of it (where I put vector)
10 = all ocean, back of the world
11 = all ocean north pole
12 = all ocean south pole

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

TODO:
- caves ... lots of caves ...
- chocobo stable

## tilemaps:

0 = WoB rip from game, goes with sheet 29 and palette 22
1 = WoR rip from game, goes with sheet 30 and palette 23

## meshes:

mesh vertex are from ([-32768,32767]+1/2)/256.
on load vertexes are scaled up by 256
voxels use unit meshes within [-16384,16384] mapped to [-1/2, 1/2]
such that in .obj files, -64 maps to mesh coord -16384 maps to voxel coord -1/2
	and 64 maps to mesh coord 16384 maps to voxel coord 1/2
mesh texcoords are float [0,1] from ([0,255]+1/2)/256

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
21 = thamasa square chimney (FIXME, put it on a wedge roof)
22 = corner profile: 0,0,0,1.  edges x- and y- are on z=0, then x+ and y+ slope up to z=1 (1 corner up)
23 = corner profile: 0,1,0,1.  center edge along x=y is at z=1, other two corners are at z=-1 (2 corners up saddle)
24 = corner profile: 0,0,0,1.  `z=x+y+1`, same as 22 but with edge flipped so that 1/2 is empty and the other 1/2 is a slope from z=-1 to z=1 at the corner.
25 = corner profile: 0,1,1,1.  slope from x-,y- at z- up to middle edge, fits with 24 to make a 2:1 slope along diagonal, also fits with one-corner-down.
TODO MAYBE 26 = 23 saddle but with top quad's edges flipped so low has the folding edge, not high.

maybe make a ... cube like 0 except with no z- face.  great for optimizing bottom-borders where you never plan to see the bottom.
either that or should I give all voxelmaps this flag, for which sides to occlude?

# data blobs

Adding the monster database increased the langfix parser load time from 10s to 30s.
I will speed up langfix eventaully.
But until then, using raw data is faster and smaller.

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

# todo/bugs

- langfix takes 10 seconds to parse and regen code ... plz make it faster.

TODO:
- finish attack and spells/skills targetting
- use original monster palettes.
	maybe group monsters by their palettes used.
- use original palettes.  FF6 did it with 256 colors, why can't I?
- cards?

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


- ok this is a mess:
	- client vs player
	- who holds stage?  client.stage, ent.stage, battle.stage ....


pruning old data:
- get rid of the procedural world, voxelmap #3? or nah, and build another game off this? or nah and do that in another repo?
- get rid of the cube world for now.

- trees now need to be double-sided because cull face

- world map, mountains, water trees, in the vertical

- change background upon stage change
- make sure daylight vs torchlight setup changes upon stage change

- change monster sprites when they die?  add monster bodies? skeleton sprite? treasure chest?
- add proper battle popups of what you won

- Fight isn't letting me select the tile ... only sometimes ... maybe it was the weapon I was equipped with?

- battle unit hp/mp/status window doesnt update immediately upon damage
