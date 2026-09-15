-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 82
return {
	name = "generated maps #82",
	originalName = nil,
	originalIndex = 82,
	voxelmap = "generated maps #82",
	sheet = sheetBlobIndexForName!["generated maps #82"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
