-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 118 - IMPERIAL CAMP
return {
	name = "generated maps #118",
	originalName = "IMPERIAL CAMP",
	originalIndex = 118,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x400 >> 8),
	paletteOffset = 0x400 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
	end,
}
