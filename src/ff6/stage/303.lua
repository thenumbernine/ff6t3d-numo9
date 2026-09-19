-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 303
return {
	name = "generated maps #303",
	originalName = nil,
	originalIndex = 303,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	allowWarp = true,
	randomBattleIndex = 209,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[303].touchTriggers[0] = {pos={x=7, y=16}, script={lo=4138, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 47, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map303_touch0", ...),
		})

		-- maps[303].touchTriggers[1] = {pos={x=7, y=18}, script={lo=4114, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 45, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map303_touch1", ...),
		})

		-- maps[303].touchTriggers[2] = {pos={x=12, y=17}, script={lo=4104, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 46, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map303_touch2", ...),
		})

		-- maps[303].touchTriggers[3] = {pos={x=12, y=19}, script={lo=4145, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 44, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map303_touch3", ...),
		})

		-- maps[303].doors[0] = {pos={x=15, y=14}, mapIndex=334, destFacingDir=1, unknown_3_6=0, dest={x=19, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 49, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {19, 20},
				dir = 1,
			},
		})

		-- maps[303].doors[1] = {pos={x=21, y=19}, mapIndex=304, destFacingDir=0, unknown_3_6=0, dest={x=40, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 44, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 304,
				pos = {40, 45},
				dir = 0,
			},
		})
	end,
}
