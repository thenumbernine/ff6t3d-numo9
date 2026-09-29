-- generated with ff6t3d/scripts/build-stages.lua


-- map 409
return {
	{
		class = "World",
		name = "generated maps #409",
		originalIndex = 409,
		size = {16, 16},
		palette = 53,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 227,
	},

	-- maps[409].touchTriggers[0] = {pos={x=8, y=11}, script={lo=6147, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 4, 0},
		size = {1, 1, 1},
		touchID = 'map409_touch0',
	},

	-- maps[409].touchTriggers[1] = {pos={x=8, y=9}, script={lo=6165, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 6, 0},
		size = {1, 1, 1},
		touchID = 'map409_touch1',
	},

	-- maps[409].touchTriggers[2] = {pos={x=5, y=12}, script={lo=6147, hi=2}}
	{
		class = "TouchTrigger",
		pos = {5, 3, 0},
		size = {1, 1, 1},
		touchID = 'map409_touch2',
	},

	-- maps[409].touchTriggers[3] = {pos={x=5, y=10}, script={lo=6165, hi=2}}
	{
		class = "TouchTrigger",
		pos = {5, 5, 0},
		size = {1, 1, 1},
		touchID = 'map409_touch3',
	},

	-- maps[409].doors[0] = {pos={x=15, y=5}, mapIndex=338, destFacingDir=1, unknown_3_6=0, dest={x=54, y=29}}
	{
		class = "Door",
		pos = {15, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 338,
			pos = {54, 29},
			dir = 1,
		},
	},

	-- maps[409].doors[1] = {pos={x=0, y=7}, mapIndex=334, destFacingDir=3, unknown_3_6=0, dest={x=17, y=35}}
	{
		class = "Door",
		pos = {0, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 334,
			pos = {17, 35},
			dir = 3,
		},
	},

	-- maps[409].doors[2] = {pos={x=12, y=15}, mapIndex=329, destFacingDir=2, unknown_3_6=0, dest={x=109, y=9}}
	{
		class = "Door",
		pos = {12, 0, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 329,
			pos = {109, 9},
			dir = 2,
		},
	},
}
