-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 18
return {
	name = "generated maps #18",
	originalName = nil,
	originalIndex = 18,
	voxelmap = "generated maps #18",
	sheet = sheetBlobIndexForName!["generated maps #18"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x680 >> 8),
	paletteOffset = 0x680 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
