-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 29 - CAFE
return {
	name = "generated maps #29",
	originalName = "CAFE",
	originalIndex = 29,
	voxelmap = "generated maps #29",
	sheet = sheetBlobIndexForName!["generated maps #29"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1280 >> 8),
	paletteOffset = 0x1280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
