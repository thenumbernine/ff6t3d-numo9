-- generated with ff6t3d/scripts/build-stages.lua


-- map 33
return {
	{
		class = "World",
		name = "generated maps #33",
		originalIndex = 33,
		size = {64, 64},
		palette = 47,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 189,
	},

	-- maps[33].doors[0] = {pos={x=37, y=25}, mapIndex=36, destFacingDir=1, unknown_3_6=0, dest={x=19, y=51}}
	{
		class = "Door",
		pos = {37, 38, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 36,
			pos = {19, 51},
			dir = 1,
		},
	},

	-- maps[33].doors[1] = {pos={x=24, y=10}, mapIndex=36, destFacingDir=1, unknown_3_6=0, dest={x=108, y=12}}
	{
		class = "Door",
		pos = {24, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 36,
			pos = {108, 12},
			dir = 1,
		},
	},

	-- maps[33].doors[2] = {pos={x=31, y=10}, mapIndex=36, destFacingDir=3, unknown_3_6=0, dest={x=116, y=12}}
	{
		class = "Door",
		pos = {31, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 36,
			pos = {116, 12},
			dir = 3,
		},
	},

	-- maps[33].bigdoors[0] = {pos={x=23, y=52}, length=0x06, mapIndex=0x020, destFacingDir=0x2, unknown_3_6=0x0, dest={x=38, y=2}}
	{
		class = "Door",
		pos = {23, 11, 0},
		size = {7, 1, 1},
		doorInfo = {
			mapIndex = 32,
			pos = {38, 2},
			dir = 2,
		},
	},

	-- maps[33].bigdoors[1] = {pos={x=30, y=20}, length=0x02, mapIndex=0x024, destFacingDir=0x0, unknown_3_6=0x0, dest={x=108, y=59}}
	{
		class = "Door",
		pos = {30, 43, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 36,
			pos = {108, 59},
			dir = 0,
		},
	},

	-- maps[33].bigdoors[2] = {pos={x=33, y=1}, length=0x05, mapIndex=0x022, destFacingDir=0x0, unknown_3_6=0x0, dest={x=19, y=39}}
	{
		class = "Door",
		pos = {33, 62, 0},
		size = {6, 1, 1},
		doorInfo = {
			mapIndex = 34,
			pos = {19, 39},
			dir = 0,
		},
	},
}
