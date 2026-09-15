-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 333
return {
	name = "generated maps #333",
	originalName = nil,
	originalIndex = 333,
	voxelmap = "generated maps #333",
	sheet = sheetBlobIndexForName!["generated maps #333"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	randomBattleIndex = 0,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
