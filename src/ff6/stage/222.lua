-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 222
return {
	name = "generated maps #222",
	originalName = nil,
	originalIndex = 222,
	voxelmap = "generated maps #222",
	sheet = sheetBlobIndexForName!["generated maps #222"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x0 >> 8),
	paletteOffset = 0x0 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
