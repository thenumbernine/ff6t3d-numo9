-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 403
return {
	name = "generated maps #403",
	originalName = nil,
	originalIndex = 403,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf00 >> 8),
	paletteOffset = 0xf00 & 0xff,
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
