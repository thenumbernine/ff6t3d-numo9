-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 138
return {
	name = "generated maps #138",
	originalName = nil,
	originalIndex = 138,
	voxelmap = "generated maps #138",
	sheet = sheetBlobIndexForName!["generated maps #138"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x700 >> 8),
	paletteOffset = 0x700 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
