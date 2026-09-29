-- generated with ff6t3d/scripts/build-stages.lua


-- map 338
return {
	{
		class = "World",
		name = "generated maps #338",
		originalIndex = 338,
		size = {64, 64},
		palette = 58,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 214,
	},

	-- maps[338].treasures[0] = {pos={x=5, y=39}, flag=223, item="🧥Minerva"}
	{
		class = "Treasure",
		standPos = {5, 24, -1},
		treasureFlagIndex = 223,
		items = {'🧥Minerva'},
	},

	-- maps[338].treasures[1] = {pos={x=58, y=27}, flag=224, item="𖣘Tack Star"}
	{
		class = "Treasure",
		standPos = {58, 36, -1},
		treasureFlagIndex = 224,
		items = {'𖣘Tack Star'},
	},

	-- maps[338].touchTriggers[0] = {pos={x=54, y=29}, script={lo=5144, hi=2}}
	{
		class = "TouchTrigger",
		pos = {54, 34, 0},
		size = {1, 1, 1},
		touchID = 'map338_touch0',
	},

	-- maps[338].doors[0] = {pos={x=16, y=52}, mapIndex=334, destFacingDir=1, unknown_3_6=0, dest={x=40, y=27}}
	{
		class = "Door",
		pos = {16, 11, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 334,
			pos = {40, 27},
			dir = 1,
		},
	},

	-- maps[338].doors[1] = {pos={x=5, y=52}, mapIndex=338, destFacingDir=0, unknown_3_6=0, dest={x=58, y=33}}
	{
		class = "Door",
		pos = {5, 11, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 338,
			pos = {58, 33},
			dir = 0,
		},
	},

	-- maps[338].doors[2] = {pos={x=5, y=60}, mapIndex=331, destFacingDir=2, unknown_3_6=0, dest={x=86, y=49}}
	{
		class = "Door",
		pos = {5, 3, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 331,
			pos = {86, 49},
			dir = 2,
		},
	},

	-- maps[338].doors[3] = {pos={x=58, y=34}, mapIndex=338, destFacingDir=2, unknown_3_6=0, dest={x=5, y=54}}
	{
		class = "Door",
		pos = {58, 29, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 338,
			pos = {5, 54},
			dir = 2,
		},
	},

	-- maps[338].doors[4] = {pos={x=53, y=29}, mapIndex=409, destFacingDir=3, unknown_3_6=0, dest={x=14, y=5}}
	{
		class = "Door",
		pos = {53, 34, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 409,
			pos = {14, 5},
			dir = 3,
		},
	},
}
