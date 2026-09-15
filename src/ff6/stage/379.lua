-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 379
return {
	name = "generated maps #379",
	originalName = nil,
	originalIndex = 379,
	voxelmap = "generated maps #379",
	sheet = sheetBlobIndexForName!["generated maps #379"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
