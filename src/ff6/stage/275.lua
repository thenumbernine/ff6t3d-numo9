-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 275 - BASEMENT 3
return {
	name = "generated maps #275",
	originalName = "BASEMENT 3",
	originalIndex = 275,
	voxelmap = "generated maps #275",
	sheet = sheetBlobIndexForName!["generated maps #275"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1000 >> 8),
	paletteOffset = 0x1000 & 0xff,
	randomBattleIndex = 106,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
