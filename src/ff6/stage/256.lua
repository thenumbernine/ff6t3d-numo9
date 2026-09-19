-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 256
return {
	name = "generated maps #256",
	originalName = nil,
	originalIndex = 256,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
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
