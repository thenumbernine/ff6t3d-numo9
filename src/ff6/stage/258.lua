-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 258
return {
	name = "generated maps #258",
	originalName = nil,
	originalIndex = 258,
	voxelmap = "generated maps #258",
	sheet = sheetBlobIndexForName!["generated maps #258"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe80 >> 8),
	paletteOffset = 0xe80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
