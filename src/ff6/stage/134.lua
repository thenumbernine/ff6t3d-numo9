-- generated with ff6t3d/scripts/build-stages.lua


-- map 134 - PHANTOM FOREST
return {
	{
		class = "World",
		name = "generated maps #134",
		originalName = "PHANTOM FOREST",
		originalIndex = 134,
		size = {16, 16},
		palette = 55,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 69,
	},

	-- maps[134].touchTriggers[0] = {pos={x=11, y=7}, script={lo=41924, hi=1}}
	{
		class = "TouchTrigger",
		pos = {11, 8, 0},
		size = {1, 1, 1},
		touchID = 'map134_touch0',
	},

	-- maps[134].doors[0] = {pos={x=5, y=7}, mapIndex=133, destFacingDir=0, unknown_3_6=0, dest={x=20, y=13}}
	{
		class = "Door",
		pos = {5, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 133,
			pos = {20, 13},
			dir = 0,
		},
	},

	-- maps[134].doors[1] = {pos={x=11, y=7}, mapIndex=0, destFacingDir=2, unknown_3_6=0, dest={x=178, y=93}}
	{
		class = "Door",
		pos = {11, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 0,
			pos = {178, 93},
			dir = 2,
		},
	},

	-- maps[134].doors[2] = {pos={x=12, y=12}, mapIndex=132, destFacingDir=2, unknown_3_6=0, dest={x=28, y=8}}
	{
		class = "Door",
		pos = {12, 3, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 132,
			pos = {28, 8},
			dir = 2,
		},
	},
}
