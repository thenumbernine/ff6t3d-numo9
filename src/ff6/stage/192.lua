-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 192
return {
	name = "generated maps #192",
	originalName = nil,
	originalIndex = 192,
	voxelmap = "generated maps #192",
	sheet = sheetBlobIndexForName!["generated maps #192"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
