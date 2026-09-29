-- generated with ff6t3d/scripts/build-stages.lua


-- map 102
return {
	{
		class = "World",
		name = "generated maps #102",
		originalIndex = 102,
		size = {64, 64},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 62,
	},

	-- maps[102].doors[0] = {pos={x=42, y=50}, mapIndex=100, destFacingDir=3, unknown_3_6=0, dest={x=6, y=29}}
	{
		class = "Door",
		pos = {42, 13, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {6, 29},
			dir = 3,
		},
	},

	-- maps[102].doors[1] = {pos={x=43, y=50}, mapIndex=100, destFacingDir=3, unknown_3_6=0, dest={x=6, y=29}}
	{
		class = "Door",
		pos = {43, 13, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {6, 29},
			dir = 3,
		},
	},

	-- maps[102].doors[2] = {pos={x=35, y=50}, mapIndex=100, destFacingDir=2, unknown_3_6=0, dest={x=30, y=53}}
	{
		class = "Door",
		pos = {35, 13, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {30, 53},
			dir = 2,
		},
	},

	-- maps[102].bigdoors[0] = {pos={x=50, y=46}, length=0x01, vertical=true, mapIndex=0x060, destFacingDir=0x3, unknown_3_6=0x0, dest={x=11, y=8}}
	{
		class = "Door",
		pos = {50, 16, 0},
		size = {1, 2, 1},
		doorInfo = {
			mapIndex = 96,
			pos = {11, 8},
			dir = 3,
		},
	},
}
