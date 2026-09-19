-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 214
return {
	name = "generated maps #214",
	originalName = nil,
	originalIndex = 214,
	size = {64, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1780 >> 8),
	paletteOffset = 0x1780 & 0xff,
	allowWarp = true,
	randomBattleIndex = 0,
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
