-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 414 - SERPENT TRENCH
return {
	name = "generated maps #414",
	originalName = "SERPENT TRENCH",
	originalIndex = 414,
	voxelmap = "generated maps #414",
	sheet = sheetBlobIndexForName!["generated maps #414"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb00 >> 8),
	paletteOffset = 0xb00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
	end,
}
