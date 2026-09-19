-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 380
return {
	name = "generated maps #380",
	originalName = nil,
	originalIndex = 380,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x980 >> 8),
	paletteOffset = 0x980 & 0xff,
	randomBattleIndex = 110,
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
