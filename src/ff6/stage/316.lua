-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 316
return {
	name = "generated maps #316",
	originalName = nil,
	originalIndex = 316,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	wavyLayer3 = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[316].doors[0] = {pos={x=73, y=59}, mapIndex=315, destFacingDir=2, unknown_3_6=0, dest={x=47, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {47, 10},
				dir = 2,
			},
		})
	end,
}
