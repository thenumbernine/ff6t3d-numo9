	(TODO step 0: hack out the world map data from the ROM)
1) get your copy of the world-of-balance map, should be 4k x 4k
2) run it through https://github.com/thenumbernine/quantize-tiles
3) build the atlas ... fingers crossed multi-texture-atlas or texture-atlas will not rearrange order if all tiles are the same
	use this to keep tiles in order:
	../../extra-scripts/multi-atlas.rua dir=wob sort=none
	... then move ./wob/atlas to just ./atlas
4.1) run ./savepal.rua to save the palette
4.2) run ./build-tilemap.rua to convert wob/map.lua into a tilemap image usable in-game
	I dont use this in the cart, but its good for faster read access by the voxelmap generator than a giant lua table.
4.3) run ./build-voxelmap.rua to convert wob/map.lua into a voxelmap
4.4) run ./rotate-voxelmap.rua to convert that into 6 copies of flat faces, because for now I'm too lazy to implement standing on arbitrary sides of blocks.

now 
- wob-palette.png is good for the palette
- wob-tilemap.png is good for the tilemap
- atlas/sheet.png is good for the tile sheet
- world.vox is good for the world voxel map
