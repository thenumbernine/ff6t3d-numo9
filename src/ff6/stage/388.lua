-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 388
return {
	name = "generated maps #388",
	originalName = nil,
	originalIndex = 388,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1000 >> 8),
	paletteOffset = 0x1000 & 0xff,
	allowWarp = true,
	randomBattleIndex = 94,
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
