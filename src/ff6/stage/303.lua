-- generated with ff6t3d/scripts/build-stages.lua


-- map 303
return {
	{
		class = "World",
		name = "generated maps #303",
		originalIndex = 303,
		size = {64, 64},
		palette = 58,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 209,
	},

	-- maps[303].touchTriggers[0] = {pos={x=7, y=16}, script={lo=4138, hi=2}}
	{
		class = "TouchTrigger",
		pos = {7, 47, 0},
		size = {1, 1, 1},
		touchID = 'map303_touch0',
	},

	-- maps[303].touchTriggers[1] = {pos={x=7, y=18}, script={lo=4114, hi=2}}
	{
		class = "TouchTrigger",
		pos = {7, 45, 0},
		size = {1, 1, 1},
		touchID = 'map303_touch1',
	},

	-- maps[303].touchTriggers[2] = {pos={x=12, y=17}, script={lo=4104, hi=2}}
	{
		class = "TouchTrigger",
		pos = {12, 46, 0},
		size = {1, 1, 1},
		touchID = 'map303_touch2',
	},

	-- maps[303].touchTriggers[3] = {pos={x=12, y=19}, script={lo=4145, hi=2}}
	{
		class = "TouchTrigger",
		pos = {12, 44, 0},
		size = {1, 1, 1},
		touchID = 'map303_touch3',
	},

	-- maps[303].doors[0] = {pos={x=15, y=14}, mapIndex=334, destFacingDir=1, unknown_3_6=0, dest={x=19, y=20}}
	{
		class = "Door",
		pos = {15, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 334,
			pos = {19, 20},
			dir = 1,
		},
	},

	-- maps[303].doors[1] = {pos={x=21, y=19}, mapIndex=304, destFacingDir=0, unknown_3_6=0, dest={x=40, y=45}}
	{
		class = "Door",
		pos = {21, 44, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 304,
			pos = {40, 45},
			dir = 0,
		},
	},
}
