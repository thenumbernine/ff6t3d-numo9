-- generated with ff6t3d/scripts/build-stages.lua


-- map 133
return {
	{
		class = "World",
		name = "generated maps #133",
		originalIndex = 133,
		size = {32, 16},
		palette = 55,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 68,
	},

	-- maps[133].touchTriggers[0] = {pos={x=3, y=12}, script={lo=41937, hi=1}}
	{
		class = "TouchTrigger",
		pos = {3, 3, 0},
		size = {1, 1, 1},
		touchID = 'map133_touch0',
	},

	-- maps[133].touchTriggers[1] = {pos={x=9, y=10}, script={lo=41956, hi=1}}
	{
		class = "TouchTrigger",
		pos = {9, 5, 0},
		size = {1, 1, 1},
		touchID = 'map133_touch1',
	},

	-- maps[133].touchTriggers[2] = {pos={x=8, y=10}, script={lo=41956, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 5, 0},
		size = {1, 1, 1},
		touchID = 'map133_touch2',
	},

	-- maps[133].touchTriggers[3] = {pos={x=7, y=10}, script={lo=41956, hi=1}}
	{
		class = "TouchTrigger",
		pos = {7, 5, 0},
		size = {1, 1, 1},
		touchID = 'map133_touch3',
	},

	-- maps[133].touchTriggers[4] = {pos={x=6, y=10}, script={lo=41956, hi=1}}
	{
		class = "TouchTrigger",
		pos = {6, 5, 0},
		size = {1, 1, 1},
		touchID = 'map133_touch4',
	},

	-- maps[133].touchTriggers[5] = {pos={x=5, y=9}, script={lo=41977, hi=1}}
	{
		class = "TouchTrigger",
		pos = {5, 6, 0},
		size = {1, 1, 1},
		touchID = 'map133_touch5',
	},

	-- maps[133].doors[0] = {pos={x=3, y=14}, mapIndex=132, destFacingDir=2, unknown_3_6=0, dest={x=28, y=8}}
	{
		class = "Door",
		pos = {3, 1, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 132,
			pos = {28, 8},
			dir = 2,
		},
	},

	-- maps[133].doors[1] = {pos={x=20, y=14}, mapIndex=134, destFacingDir=2, unknown_3_6=0, dest={x=5, y=8}}
	{
		class = "Door",
		pos = {20, 1, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 134,
			pos = {5, 8},
			dir = 2,
		},
	},
}
