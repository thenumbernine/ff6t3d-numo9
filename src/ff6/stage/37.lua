-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 37
return {
	name = "generated maps #37",
	originalName = nil,
	originalIndex = 37,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	randomBattleIndex = 191,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[37].doors[0] = {pos={x=20, y=35}, mapIndex=38, destFacingDir=0, unknown_3_6=0, dest={x=49, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 28, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 38,
				pos = {49, 10},
				dir = 0,
			},
		})

		-- maps[37].doors[1] = {pos={x=14, y=7}, mapIndex=44, destFacingDir=0, unknown_3_6=0, dest={x=121, y=60}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 56, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 44,
				pos = {121, 60},
				dir = 0,
			},
		})
	end,
}
