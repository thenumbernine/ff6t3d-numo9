-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 385 - BASEMENT 2
return {
	name = "generated maps #385",
	originalName = "BASEMENT 2",
	originalIndex = 385,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1000 >> 8),
	paletteOffset = 0x1000 & 0xff,
	allowWarp = true,
	randomBattleIndex = 95,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[385].treasures[0] = {pos={x=3, y=8}, flag=133, item="💍Coin Toss"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(3, 55, -1),
			treasureFlagIndex = 133,
			items = {items['💍Coin Toss']},
		})

		-- maps[385].treasures[1] = {pos={x=14, y=4}, flag=134, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(14, 59, -1),
			treasureFlagIndex = 134,
			items = {items['X-Potion']},
		})

		-- maps[385].touchTriggers[0] = {pos={x=3, y=2}, script={lo=10954, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch0", ...),
		})

		-- maps[385].touchTriggers[1] = {pos={x=10, y=2}, script={lo=10984, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch1", ...),
		})

		-- maps[385].touchTriggers[2] = {pos={x=11, y=3}, script={lo=11374, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch2", ...),
		})

		-- maps[385].touchTriggers[3] = {pos={x=13, y=11}, script={lo=11404, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch3", ...),
		})

		-- maps[385].touchTriggers[4] = {pos={x=7, y=2}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch4", ...),
		})

		-- maps[385].touchTriggers[5] = {pos={x=9, y=2}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch5", ...),
		})

		-- maps[385].touchTriggers[6] = {pos={x=9, y=4}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch6", ...),
		})

		-- maps[385].touchTriggers[7] = {pos={x=5, y=5}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch7", ...),
		})

		-- maps[385].touchTriggers[8] = {pos={x=6, y=5}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch8", ...),
		})

		-- maps[385].touchTriggers[9] = {pos={x=9, y=5}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch9", ...),
		})

		-- maps[385].touchTriggers[10] = {pos={x=13, y=5}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch10", ...),
		})

		-- maps[385].touchTriggers[11] = {pos={x=13, y=6}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch11", ...),
		})

		-- maps[385].touchTriggers[12] = {pos={x=5, y=7}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch12", ...),
		})

		-- maps[385].touchTriggers[13] = {pos={x=11, y=7}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch13", ...),
		})

		-- maps[385].touchTriggers[14] = {pos={x=13, y=7}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch14", ...),
		})

		-- maps[385].touchTriggers[15] = {pos={x=14, y=7}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch15", ...),
		})

		-- maps[385].touchTriggers[16] = {pos={x=5, y=8}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch16", ...),
		})

		-- maps[385].touchTriggers[17] = {pos={x=12, y=9}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch17", ...),
		})

		-- maps[385].touchTriggers[18] = {pos={x=6, y=10}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch18", ...),
		})

		-- maps[385].touchTriggers[19] = {pos={x=14, y=10}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch19", ...),
		})

		-- maps[385].touchTriggers[20] = {pos={x=10, y=11}, script={lo=11707, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch20", ...),
		})

		-- maps[385].touchTriggers[21] = {pos={x=4, y=2}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch21", ...),
		})

		-- maps[385].touchTriggers[22] = {pos={x=5, y=2}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch22", ...),
		})

		-- maps[385].touchTriggers[23] = {pos={x=6, y=2}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch23", ...),
		})

		-- maps[385].touchTriggers[24] = {pos={x=5, y=3}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch24", ...),
		})

		-- maps[385].touchTriggers[25] = {pos={x=7, y=3}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch25", ...),
		})

		-- maps[385].touchTriggers[26] = {pos={x=8, y=3}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch26", ...),
		})

		-- maps[385].touchTriggers[27] = {pos={x=9, y=3}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch27", ...),
		})

		-- maps[385].touchTriggers[28] = {pos={x=11, y=4}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch28", ...),
		})

		-- maps[385].touchTriggers[29] = {pos={x=11, y=5}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch29", ...),
		})

		-- maps[385].touchTriggers[30] = {pos={x=3, y=7}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch30", ...),
		})

		-- maps[385].touchTriggers[31] = {pos={x=10, y=8}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch31", ...),
		})

		-- maps[385].touchTriggers[32] = {pos={x=11, y=8}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch32", ...),
		})

		-- maps[385].touchTriggers[33] = {pos={x=12, y=8}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch33", ...),
		})

		-- maps[385].touchTriggers[34] = {pos={x=13, y=8}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch34", ...),
		})

		-- maps[385].touchTriggers[35] = {pos={x=14, y=8}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch35", ...),
		})

		-- maps[385].touchTriggers[36] = {pos={x=7, y=9}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch36", ...),
		})

		-- maps[385].touchTriggers[37] = {pos={x=10, y=9}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch37", ...),
		})

		-- maps[385].touchTriggers[38] = {pos={x=9, y=11}, script={lo=11730, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch38", ...),
		})

		-- maps[385].touchTriggers[39] = {pos={x=15, y=10}, script={lo=11753, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map385_touch39", ...),
		})

		-- maps[385].doors[0] = {pos={x=1, y=1}, mapIndex=383, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=53, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 62, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 383,
				pos = {53, 57},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[385].doors[1] = {pos={x=1, y=0}, mapIndex=383, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=53, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 63, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 383,
				pos = {53, 57},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[385].doors[2] = {pos={x=13, y=13}, mapIndex=384, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=26, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 384,
				pos = {26, 8},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
