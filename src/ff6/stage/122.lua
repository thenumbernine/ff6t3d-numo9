-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 122
return {
	name = "generated maps #122",
	originalName = nil,
	originalIndex = 122,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x200 >> 8),
	paletteOffset = 0x200 & 0xff,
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
