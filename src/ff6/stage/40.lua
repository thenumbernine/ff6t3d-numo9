-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 40
return {
	name = "generated maps #40",
	originalName = nil,
	originalIndex = 40,
	voxelmap = "generated maps #40",
	sheet = sheetBlobIndexForName!["generated maps #40"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
