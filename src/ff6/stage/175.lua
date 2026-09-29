-- generated with ff6t3d/scripts/build-stages.lua


-- map 175
return {
	{
		class = "World",
		name = "generated maps #175",
		originalIndex = 175,
		size = {64, 64},
		palette = 51,
		paletteOffset = 128,
		wavyLayer3 = true,
	},

	-- maps[175].treasures[0] = {pos={x=52, y=11}, flag=63, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {52, 52, -1},
		treasureFlagIndex = 63,
		items = {'X-Potion'},
	},

	-- maps[175].treasures[1] = {pos={x=8, y=13}, flag=64, item="🪖Green Beret"}
	{
		class = "Treasure",
		standPos = {8, 50, -1},
		treasureFlagIndex = 64,
		items = {'🪖Green Beret'},
	},

	-- maps[175].touchTriggers[0] = {pos={x=43, y=4}, script={lo=35905, hi=0}}
	{
		class = "TouchTrigger",
		pos = {43, 59, 0},
		size = {1, 1, 1},
		touchID = 'map175_touch0',
	},

	-- maps[175].touchTriggers[1] = {pos={x=6, y=36}, script={lo=35988, hi=0}}
	{
		class = "TouchTrigger",
		pos = {6, 27, 0},
		size = {1, 1, 1},
		touchID = 'map175_touch1',
	},

	-- maps[175].touchTriggers[2] = {pos={x=49, y=42}, script={lo=36014, hi=0}}
	{
		class = "TouchTrigger",
		pos = {49, 21, 0},
		size = {1, 1, 1},
		touchID = 'map175_touch2',
	},

	-- maps[175].touchTriggers[3] = {pos={x=55, y=46}, script={lo=35524, hi=0}}
	{
		class = "TouchTrigger",
		pos = {55, 17, 0},
		size = {1, 1, 1},
		touchID = 'map175_touch3',
	},

	-- maps[175].doors[0] = {pos={x=15, y=3}, mapIndex=175, destFacingDir=0, unknown_3_6=0, dest={x=58, y=34}}
	{
		class = "Door",
		pos = {15, 60, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 175,
			pos = {58, 34},
			dir = 0,
		},
	},

	-- maps[175].doors[1] = {pos={x=58, y=35}, mapIndex=175, destFacingDir=2, unknown_3_6=0, dest={x=15, y=4}}
	{
		class = "Door",
		pos = {58, 28, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 175,
			pos = {15, 4},
			dir = 2,
		},
	},
}
