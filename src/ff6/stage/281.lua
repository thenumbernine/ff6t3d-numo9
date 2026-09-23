-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 281
return {
	name = "generated maps #281",
	originalName = nil,
	originalIndex = 281,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 166,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[281].treasures[0] = {pos={x=41, y=58}, flag=169, item="💍Gauntlet"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(41, 5, -1),
			treasureFlagIndex = 169,
			items = {items['💍Gauntlet']},
		})

		-- maps[281].touchTriggers[0] = {pos={x=15, y=60}, script={lo=55463, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map281_touch0", ...),
		})

		-- maps[281].touchTriggers[1] = {pos={x=10, y=54}, script={lo=55474, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map281_touch1", ...),
		})

		-- maps[281].touchTriggers[2] = {pos={x=11, y=53}, script={lo=55508, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map281_touch2", ...),
		})

		-- maps[281].touchTriggers[3] = {pos={x=31, y=9}, script={lo=55610, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map281_touch3", ...),
		})

		-- maps[281].touchTriggers[4] = {pos={x=40, y=12}, script={lo=55655, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map281_touch4", ...),
		})

		-- maps[281].doors[0] = {pos={x=9, y=52}, mapIndex=282, destFacingDir=3, unknown_3_6=0, dest={x=16, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 282,
				pos = {16, 32},
				dir = 3,
			},
		})

		-- maps[281].doors[1] = {pos={x=15, y=51}, mapIndex=282, destFacingDir=3, unknown_3_6=0, dest={x=22, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 282,
				pos = {22, 31},
				dir = 3,
			},
		})

		-- maps[281].doors[2] = {pos={x=24, y=51}, mapIndex=282, destFacingDir=1, unknown_3_6=0, dest={x=30, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 282,
				pos = {30, 30},
				dir = 1,
			},
		})

		-- maps[281].doors[3] = {pos={x=52, y=47}, mapIndex=282, destFacingDir=0, unknown_3_6=0, dest={x=26, y=24}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 282,
				pos = {26, 24},
				dir = 0,
			},
		})

		-- maps[281].doors[4] = {pos={x=53, y=36}, mapIndex=281, destFacingDir=0, unknown_3_6=0, dest={x=27, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 281,
				pos = {27, 13},
				dir = 0,
			},
		})

		-- maps[281].doors[5] = {pos={x=27, y=14}, mapIndex=281, destFacingDir=2, unknown_3_6=0, dest={x=53, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 281,
				pos = {53, 37},
				dir = 2,
			},
		})
	end,
}
