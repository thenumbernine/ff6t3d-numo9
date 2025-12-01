1) ff6/maptiles16x16/world1.png is the sheet for tilemap #0
	- copy this to `ff6t3d/sheet29.png`
2) ff6/maptiles16x16/world2.png is the sheet for tilemap #1
	- copy this to `ff6t3d/sheet30.png`
3) `./savepal` on `sheet29.png` to get `palette22.png`
	- `./savepal` on `sheet30.png` to get `palette23.png`

4) run `./build-voxelmap.rua path/to/ff6.smc` 
	- this converts the WoB tilemap into `ff6t3d/the-world-is-cube/wob-voxelmap.vox`
	- this also creates `wob-voxelmaplayout.vox` to hold the world map properties and encounter properties
4.1) then copy `wob-voxelmap.vox` to `ff6t3d/voxelmap5.vox`
4.2) then open it in the game and touch up the edges and save the cart
4.3) then re-extract the cart, and copy `ff6t3d/voxelmap5.vox` back `ff6t3d/the-world-is-cube/wob-voxelmap.vox`
5) run ./rotate-voxelmap.rua to convert that into 6 copies of flat faces, because for now I'm too lazy to implement standing on arbitrary sides of blocks.
	- this creates `ff6t3d/the-world-is-cube/voxelmap7.vox` ... 7-12.
	- then copy them back over `ff6t3d/voxelmap7.vox` thru 12.
