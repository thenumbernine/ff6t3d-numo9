-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 193 - ARSENAL
return {
	name = "generated maps #193",
	originalName = "ARSENAL",
	originalIndex = 193,
	voxelmap = "generated maps #193",
	sheet = sheetBlobIndexForName!["generated maps #193"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
