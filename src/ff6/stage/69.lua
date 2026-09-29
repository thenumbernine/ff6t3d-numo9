-- generated with ff6t3d/scripts/build-stages.lua


-- map 69
return {
	{
		class = "World",
		name = "generated maps #69",
		originalIndex = 69,
		size = {64, 64},
		palette = 43,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 122,
	},

	-- maps[69].treasures[0] = {pos={x=3, y=18}, flag=18, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {3, 45, -1},
		treasureFlagIndex = 18,
		items = {'X-Potion'},
	},

	-- maps[69].treasures[1] = {pos={x=33, y=23}, flag=97, item="Tincture"}
	{
		class = "Treasure",
		standPos = {33, 40, -1},
		treasureFlagIndex = 97,
		items = {'Tincture'},
	},

	-- maps[69].touchTriggers[0] = {pos={x=61, y=55}, script={lo=30324, hi=0}}
	{
		class = "TouchTrigger",
		pos = {61, 8, 0},
		size = {1, 1, 1},
		touchID = 'map69_touch0',
	},

	-- maps[69].touchTriggers[1] = {pos={x=22, y=11}, script={lo=30344, hi=0}}
	{
		class = "TouchTrigger",
		pos = {22, 52, 0},
		size = {1, 1, 1},
		touchID = 'map69_touch1',
	},

	-- maps[69].doors[0] = {pos={x=55, y=57}, mapIndex=69, destFacingDir=2, unknown_3_6=0, dest={x=14, y=34}}
	{
		class = "Door",
		pos = {55, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 69,
			pos = {14, 34},
			dir = 2,
		},
	},

	-- maps[69].doors[1] = {pos={x=61, y=57}, mapIndex=69, destFacingDir=2, unknown_3_6=0, dest={x=17, y=21}}
	{
		class = "Door",
		pos = {61, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 69,
			pos = {17, 21},
			dir = 2,
		},
	},

	-- maps[69].doors[2] = {pos={x=10, y=2}, mapIndex=70, destFacingDir=0, unknown_3_6=0, dest={x=55, y=31}}
	{
		class = "Door",
		pos = {10, 61, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 70,
			pos = {55, 31},
			dir = 0,
		},
	},

	-- maps[69].doors[3] = {pos={x=4, y=4}, mapIndex=70, destFacingDir=0, unknown_3_6=0, dest={x=41, y=13}}
	{
		class = "Door",
		pos = {4, 59, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 70,
			pos = {41, 13},
			dir = 0,
		},
	},

	-- maps[69].doors[4] = {pos={x=17, y=20}, mapIndex=69, destFacingDir=0, unknown_3_6=0, dest={x=61, y=56}}
	{
		class = "Door",
		pos = {17, 43, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 69,
			pos = {61, 56},
			dir = 0,
		},
	},

	-- maps[69].doors[5] = {pos={x=14, y=33}, mapIndex=69, destFacingDir=0, unknown_3_6=0, dest={x=55, y=56}}
	{
		class = "Door",
		pos = {14, 30, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 69,
			pos = {55, 56},
			dir = 0,
		},
	},

	-- maps[69].doors[6] = {pos={x=16, y=43}, mapIndex=0, destFacingDir=2, unknown_3_6=0, dest={x=75, y=103}}
	{
		class = "Door",
		pos = {16, 20, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 0,
			pos = {75, 103},
			dir = 2,
		},
	},
}
