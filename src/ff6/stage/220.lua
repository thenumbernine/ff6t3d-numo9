-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 220
return {
	name = "generated maps #220",
	originalName = nil,
	originalIndex = 220,
	voxelmap = "generated maps #220",
	sheet = sheetBlobIndexForName!["generated maps #220"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x200 >> 8),
	paletteOffset = 0x200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
