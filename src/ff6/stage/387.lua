-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 387 - BASEMENT 4
return {
	name = "generated maps #387",
	originalName = "BASEMENT 4",
	originalIndex = 387,
	voxelmap = "generated maps #387",
	sheet = sheetBlobIndexForName!["generated maps #387"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1000 >> 8),
	paletteOffset = 0x1000 & 0xff,
	allowWarp = true,
	randomBattleIndex = 93,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
