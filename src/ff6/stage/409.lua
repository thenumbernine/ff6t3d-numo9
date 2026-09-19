-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 409
return {
	name = "generated maps #409",
	originalName = nil,
	originalIndex = 409,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 227,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[409].touchTriggers[0] = {pos={x=8, y=11}, script={lo=6147, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 4, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map409_touch0", ...),
		})

		-- maps[409].touchTriggers[1] = {pos={x=8, y=9}, script={lo=6165, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 6, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map409_touch1", ...),
		})

		-- maps[409].touchTriggers[2] = {pos={x=5, y=12}, script={lo=6147, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 3, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map409_touch2", ...),
		})

		-- maps[409].touchTriggers[3] = {pos={x=5, y=10}, script={lo=6165, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map409_touch3", ...),
		})

		-- maps[409].doors[0] = {pos={x=15, y=5}, mapIndex=338, destFacingDir=1, unknown_3_6=0, dest={x=54, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 10, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 338,
				pos = {54, 29},
				dir = 1,
			},
		})

		-- maps[409].doors[1] = {pos={x=0, y=7}, mapIndex=334, destFacingDir=3, unknown_3_6=0, dest={x=17, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 8, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {17, 35},
				dir = 3,
			},
		})

		-- maps[409].doors[2] = {pos={x=12, y=15}, mapIndex=329, destFacingDir=2, unknown_3_6=0, dest={x=109, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 0, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 329,
				pos = {109, 9},
				dir = 2,
			},
		})
	end,
}
