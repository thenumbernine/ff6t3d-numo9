-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 133
return {
	name = "generated maps #133",
	originalName = nil,
	originalIndex = 133,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe00 >> 8),
	paletteOffset = 0xe00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 68,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[133].touchTriggers[0] = {pos={x=3, y=12}, script={lo=41937, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 3, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map133_touch0", ...),
		})

		-- maps[133].touchTriggers[1] = {pos={x=9, y=10}, script={lo=41956, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map133_touch1", ...),
		})

		-- maps[133].touchTriggers[2] = {pos={x=8, y=10}, script={lo=41956, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map133_touch2", ...),
		})

		-- maps[133].touchTriggers[3] = {pos={x=7, y=10}, script={lo=41956, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map133_touch3", ...),
		})

		-- maps[133].touchTriggers[4] = {pos={x=6, y=10}, script={lo=41956, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map133_touch4", ...),
		})

		-- maps[133].touchTriggers[5] = {pos={x=5, y=9}, script={lo=41977, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 6, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map133_touch5", ...),
		})

		-- maps[133].doors[0] = {pos={x=3, y=14}, mapIndex=132, destFacingDir=2, unknown_3_6=0, dest={x=28, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 1, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 132,
				pos = {28, 8},
				dir = 2,
			},
		})

		-- maps[133].doors[1] = {pos={x=20, y=14}, mapIndex=134, destFacingDir=2, unknown_3_6=0, dest={x=5, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 1, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 134,
				pos = {5, 8},
				dir = 2,
			},
		})
	end,
}
