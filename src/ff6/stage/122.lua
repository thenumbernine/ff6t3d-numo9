-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 122
return {
	name = "generated maps #122",
	originalName = nil,
	originalIndex = 122,
	voxelmap = "generated maps #122",
	sheet = sheetBlobIndexForName!["generated maps #122"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x200 >> 8),
	paletteOffset = 0x200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
