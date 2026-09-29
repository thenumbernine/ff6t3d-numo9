-- generated with ff6t3d/scripts/build-stages.lua


-- map 321
return {
	{
		class = "World",
		name = "generated maps #321",
		originalIndex = 321,
		size = {32, 16},
		palette = 48,
		paletteOffset = 128,
		randomBattleIndex = 181,
	},

	-- maps[321].treasures[0] = {pos={x=24, y=9}, flag=186, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {24, 6, -1},
		treasureFlagIndex = 186,
		items = {'X-Potion'},
	},

	-- maps[321].treasures[1] = {pos={x=16, y=8}, flag=187, item="🛡️Ice Shld"}
	{
		class = "Treasure",
		standPos = {16, 7, -1},
		treasureFlagIndex = 187,
		items = {'🛡️Ice Shld'},
	},

	-- maps[321].touchTriggers[0] = {pos={x=22, y=5}, script={lo=36291, hi=1}}
	{
		class = "TouchTrigger",
		pos = {22, 10, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch0',
	},

	-- maps[321].touchTriggers[1] = {pos={x=17, y=5}, script={lo=36381, hi=1}}
	{
		class = "TouchTrigger",
		pos = {17, 10, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch1',
	},

	-- maps[321].touchTriggers[2] = {pos={x=14, y=5}, script={lo=36477, hi=1}}
	{
		class = "TouchTrigger",
		pos = {14, 10, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch2',
	},

	-- maps[321].touchTriggers[3] = {pos={x=9, y=5}, script={lo=36545, hi=1}}
	{
		class = "TouchTrigger",
		pos = {9, 10, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch3',
	},

	-- maps[321].touchTriggers[4] = {pos={x=8, y=7}, script={lo=36631, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 8, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch4',
	},

	-- maps[321].touchTriggers[5] = {pos={x=9, y=7}, script={lo=36673, hi=1}}
	{
		class = "TouchTrigger",
		pos = {9, 8, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch5',
	},

	-- maps[321].touchTriggers[6] = {pos={x=10, y=7}, script={lo=36715, hi=1}}
	{
		class = "TouchTrigger",
		pos = {10, 8, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch6',
	},

	-- maps[321].touchTriggers[7] = {pos={x=8, y=9}, script={lo=36757, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 6, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch7',
	},

	-- maps[321].touchTriggers[8] = {pos={x=9, y=9}, script={lo=36799, hi=1}}
	{
		class = "TouchTrigger",
		pos = {9, 6, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch8',
	},

	-- maps[321].touchTriggers[9] = {pos={x=10, y=9}, script={lo=36841, hi=1}}
	{
		class = "TouchTrigger",
		pos = {10, 6, 0},
		size = {1, 1, 1},
		touchID = 'map321_touch9',
	},

	-- maps[321].doors[0] = {pos={x=1, y=7}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=58, y=8}}
	{
		class = "Door",
		pos = {1, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 143,
			pos = {58, 8},
			dir = 3,
		},
	},

	-- maps[321].doors[1] = {pos={x=1, y=8}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=58, y=8}}
	{
		class = "Door",
		pos = {1, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 143,
			pos = {58, 8},
			dir = 3,
		},
	},

	-- maps[321].doors[2] = {pos={x=26, y=11}, mapIndex=143, destFacingDir=2, unknown_3_6=0, dest={x=65, y=9}}
	{
		class = "Door",
		pos = {26, 4, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 143,
			pos = {65, 9},
			dir = 2,
		},
	},
}
