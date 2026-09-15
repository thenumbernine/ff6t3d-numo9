-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 31 - CHOCOBO STABLE
return {
	name = "generated maps #31",
	originalName = "CHOCOBO STABLE",
	originalIndex = 31,
	voxelmap = "generated maps #31",
	sheet = sheetBlobIndexForName!["generated maps #31"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1280 >> 8),
	paletteOffset = 0x1280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
