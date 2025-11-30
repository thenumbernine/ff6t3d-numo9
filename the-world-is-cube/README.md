in the `ff6` library...
- ff6/maps/map0.png to is the world of balance map, but I don't need this in its final form.
- ff6/map1.png is WoR map.
1) ff6/tilemap0.png is the tilemap of the world of balance map.
	- copy this to ff6t3d/tilemap.png and to ff6t3d/the-world-is-cube/wob-tilemap.png
1.1) ff6/tilemap1.png is the tilemap of the world of ruin
	- copy this to ff6t3d/tilemap1.png
2) ff6/maptiles16x16/world1.png is the sheet for tilemap #0
	- copy this to ff6t3d/sheet29.png
3) ff6/maptiles16x16/world2.png is the sheet for tilemap #1
	- copy this to ff6t3d/sheet30.png
4) ./savepal on sheet29.png to get palette22.png
	- ./savepal on sheet30.png to get palette23.png

5) run `./build-voxelmap.rua path/to/ff6.smc` to convert `wob-tilemap.png` into `ff6/the-world-is-cube/wob-voxelmap.vox`
	(this also creates `wob-voxelmaplayout.vox` to hold the world map properties and encounter properties)
	- then copy it to `ff6/voxelmap5.vox`
	- then open it in the game and touch up the edges and save the cart
	- then re-extract the cart, and copy `ff6/voxelmap5.vox` back `ff6/the-world-is-cube/wob-voxelmap.vox`
6) run ./rotate-voxelmap.rua to convert that into 6 copies of flat faces, because for now I'm too lazy to implement standing on arbitrary sides of blocks.
	- this creates `ff6t3d/the-world-is-cube/voxelmap7.vox` ... 7-12.
	- then copy them back over `ff6t3d/voxelmap7.vox` thru 12.


TODO:
in one fell swoop:
- build the original world tilemap
- build the original world tile sheet
- build the voxel cubeworld based on it
- build the voxel cubeworld props based on it
- build the 6 sides
