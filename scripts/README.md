1) ff6/maptiles16x16/world1.png is the sheet for tilemap #0
	- copy this to `ff6t3d/sheet29.png`

2) ff6/maptiles16x16/world2.png is the sheet for tilemap #1
	- copy this to `ff6t3d/sheet30.png`

3) `./savepal` on `sheet29.png` to get `palette22.png`
	- `./savepal` on `sheet30.png` to get `palette23.png`

4) run `scripts/mountains.rua path/to/ff6.smc` to build the `scripts/mountain-vertex-alts.png` file based on the original map, mountain tile detection, white cap and boundary fixing, and some poisson krylov / heat diffusion / other algo and voxel mesh surface discretization.
	- It can be used later with `scripts/build-world-voxelmap.rua` for determining surface voxels of mountains.

4) run `scripts/build-world-voxelmap.rua path/to/ff6.smc` 
	- this converts the WoB tilemap into `ff6t3d/the-world-is-cube/voxelmap5.vox`
		- copy it to `ff6t3d/` for the in game's cube-world voxelmap.
	- this also creates `ff6t3d/the-world-is-cube/voxelmap7.vox` thru `ff6t3d/the-world-is-cube/voxelmap12.vox`, for each for the sides (dragon, veldt, vector, empty, north pole, south pole)
		- copy those to `ff6t3d/` for each of the cube's separate sides.
	- this also creates `layout0.u32` thru `layout5.u32`, for the tile properties / battle info for each side.
		- these are then merged into a `data25.bin` blob using the `scripts/getblobs.rua` script.
