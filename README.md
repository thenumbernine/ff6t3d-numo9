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

## sheets 0-7:

char sprites are 24x16
so there are 16 x 10 char sprites per sprite sheet
so there are 160 frames in a sprite sheet
there are 4 chars per sprite sheet
so there are 40 frames per char x 4 chars per sprite sheet

## sheet 8 is the tilemap sheet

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

TODO maybe ... cube like 0 except with no z- face.  great for optimizing bottom-borders where you never plan to see the bottom.
either that or should I give all voxelmaps this flag, for which sides to occlude?

## voxelmaps:

0 = sabin's house
1 = thamasa
2 = orbonne monestary but whoops I erased it so I gotta dig it out of github history

# utilities:

`reset.sh`
- flushes the `code.lua` from any amalgamation of a `n9a x` command that might have been used for debugging
- resets meshes from their `meshes-with-comments/` version. 
- rebuilds the `voxelplanes.lua` file using the `regen-voxelplanes.rua` script (`.rua` is the lua-langfix extension).

# todo/bugs

- menu is disorganized
- you can equip the same item / skill in multiple places
- use/drop item doesn't let you use uneqippable items
- cards?
