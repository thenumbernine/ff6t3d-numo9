-- generated with ff6t3d/scripts/build-stages.lua


-- map 94
return {
	{
		class = "World",
		name = "generated maps #94",
		originalIndex = 94,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[94].treasures[0] = {pos={x=74, y=27}, flag=36, item="Tonic"}
	{
		class = "Treasure",
		standPos = {74, 36, -1},
		treasureFlagIndex = 36,
		items = {'Tonic'},
	},

	-- maps[94].touchTriggers[0] = {pos={x=81, y=35}, script={lo=32959, hi=0}}
	{
		class = "TouchTrigger",
		pos = {81, 28, 0},
		size = {1, 1, 1},
		touchID = 'map94_touch0',
	},

	-- maps[94].touchTriggers[1] = {pos={x=75, y=28}, script={lo=32975, hi=0}}
	{
		class = "TouchTrigger",
		pos = {75, 35, 0},
		size = {1, 1, 1},
		touchID = 'map94_touch1',
	},

	-- maps[94].touchTriggers[2] = {pos={x=78, y=29}, script={lo=32991, hi=0}}
	{
		class = "TouchTrigger",
		pos = {78, 34, 0},
		size = {1, 1, 1},
		touchID = 'map94_touch2',
	},

	-- maps[94].touchTriggers[3] = {pos={x=79, y=29}, script={lo=32991, hi=0}}
	{
		class = "TouchTrigger",
		pos = {79, 34, 0},
		size = {1, 1, 1},
		touchID = 'map94_touch3',
	},

	-- maps[94].touchTriggers[4] = {pos={x=80, y=36}, script={lo=33007, hi=0}}
	{
		class = "TouchTrigger",
		pos = {80, 27, 0},
		size = {1, 1, 1},
		touchID = 'map94_touch4',
	},

	-- maps[94].touchTriggers[5] = {pos={x=73, y=31}, script={lo=52503, hi=0}}
	{
		class = "TouchTrigger",
		pos = {73, 32, 0},
		size = {1, 1, 1},
		touchID = 'map94_touch5',
	},

	-- maps[94].touchTriggers[6] = {pos={x=81, y=29}, script={lo=52503, hi=0}}
	{
		class = "TouchTrigger",
		pos = {81, 34, 0},
		size = {1, 1, 1},
		touchID = 'map94_touch6',
	},

	-- maps[94].touchTriggers[7] = {pos={x=84, y=29}, script={lo=52503, hi=0}}
	{
		class = "TouchTrigger",
		pos = {84, 34, 0},
		size = {1, 1, 1},
		touchID = 'map94_touch7',
	},

	-- maps[94].doors[0] = {pos={x=80, y=37}, mapIndex=93, destFacingDir=2, unknown_3_6=0, dest={x=7, y=10}}
	{
		class = "Door",
		pos = {80, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 93,
			pos = {7, 10},
			dir = 2,
		},
	},
}
