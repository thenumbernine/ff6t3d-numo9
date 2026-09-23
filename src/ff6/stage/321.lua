-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 321
return {
	name = "generated maps #321",
	originalName = nil,
	originalIndex = 321,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
	randomBattleIndex = 181,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[321].treasures[0] = {pos={x=24, y=9}, flag=186, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(24, 6, -1),
			treasureFlagIndex = 186,
			items = {items['X-Potion']},
		})

		-- maps[321].treasures[1] = {pos={x=16, y=8}, flag=187, item="🛡️Ice Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(16, 7, -1),
			treasureFlagIndex = 187,
			items = {items['🛡️Ice Shld']},
		})

		-- maps[321].touchTriggers[0] = {pos={x=22, y=5}, script={lo=36291, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch0", ...),
		})

		-- maps[321].touchTriggers[1] = {pos={x=17, y=5}, script={lo=36381, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch1", ...),
		})

		-- maps[321].touchTriggers[2] = {pos={x=14, y=5}, script={lo=36477, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch2", ...),
		})

		-- maps[321].touchTriggers[3] = {pos={x=9, y=5}, script={lo=36545, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch3", ...),
		})

		-- maps[321].touchTriggers[4] = {pos={x=8, y=7}, script={lo=36631, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch4", ...),
		})

		-- maps[321].touchTriggers[5] = {pos={x=9, y=7}, script={lo=36673, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch5", ...),
		})

		-- maps[321].touchTriggers[6] = {pos={x=10, y=7}, script={lo=36715, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch6", ...),
		})

		-- maps[321].touchTriggers[7] = {pos={x=8, y=9}, script={lo=36757, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch7", ...),
		})

		-- maps[321].touchTriggers[8] = {pos={x=9, y=9}, script={lo=36799, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch8", ...),
		})

		-- maps[321].touchTriggers[9] = {pos={x=10, y=9}, script={lo=36841, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map321_touch9", ...),
		})

		-- maps[321].doors[0] = {pos={x=1, y=7}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=58, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {58, 8},
				dir = 3,
			},
		})

		-- maps[321].doors[1] = {pos={x=1, y=8}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=58, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {58, 8},
				dir = 3,
			},
		})

		-- maps[321].doors[2] = {pos={x=26, y=11}, mapIndex=143, destFacingDir=2, unknown_3_6=0, dest={x=65, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {65, 9},
				dir = 2,
			},
		})
	end,
}
