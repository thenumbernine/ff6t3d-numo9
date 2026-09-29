-- generated with ff6t3d/scripts/build-stages.lua


-- map 43
return {
	{
		class = "World",
		name = "generated maps #43",
		originalIndex = 43,
		size = {128, 64},
		palette = 51,
		paletteOffset = 128,
	},

	-- maps[43].doors[0] = {pos={x=113, y=45}, mapIndex=41, destFacingDir=1, unknown_3_6=0, dest={x=58, y=11}}
	{
		class = "Door",
		pos = {113, 18, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 41,
			pos = {58, 11},
			dir = 1,
		},
	},

	-- maps[43].doors[1] = {pos={x=108, y=60}, mapIndex=21, destFacingDir=2, unknown_3_6=0, dest={x=31, y=22}}
	{
		class = "Door",
		pos = {108, 3, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 21,
			pos = {31, 22},
			dir = 2,
		},
	},

	-- maps[43].doors[2] = {pos={x=73, y=61}, mapIndex=43, destFacingDir=2, unknown_3_6=0, dest={x=112, y=30}}
	{
		class = "Door",
		pos = {73, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 43,
			pos = {112, 30},
			dir = 2,
		},
	},

	-- maps[43].bigdoors[0] = {pos={x=111, y=29}, length=0x02, mapIndex=0x02b, destFacingDir=0x0, unknown_3_6=0x0, dest={x=73, y=60}}
	{
		class = "Door",
		pos = {111, 34, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 43,
			pos = {73, 60},
			dir = 0,
		},
	},
}
