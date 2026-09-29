-- generated with ff6t3d/scripts/build-stages.lua


-- map 185
return {
	{
		class = "World",
		name = "generated maps #185",
		originalIndex = 185,
		size = {16, 16},
		palette = 41,
		paletteOffset = 128,
		wavyLayer3 = true,
	},

	-- maps[185].doors[0] = {pos={x=7, y=6}, mapIndex=186, destFacingDir=0, unknown_3_6=0, dest={x=119, y=37}}
	{
		class = "Door",
		pos = {7, 9, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 186,
			pos = {119, 37},
			dir = 0,
		},
	},

	-- maps[185].bigdoors[0] = {pos={x=1, y=15}, length=0x0e, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=33, y=10}}
	{
		class = "Door",
		pos = {1, 0, 0},
		size = {15, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {33, 10},
			dir = 2,
		},
	},

	-- maps[185].bigdoors[1] = {pos={x=15, y=8}, length=0x07, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=34, y=9}}
	{
		class = "Door",
		pos = {15, 0, 0},
		size = {1, 8, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {34, 9},
			dir = 1,
		},
	},

	-- maps[185].bigdoors[2] = {pos={x=0, y=8}, length=0x07, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=33, y=9}}
	{
		class = "Door",
		pos = {0, 0, 0},
		size = {1, 8, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {33, 9},
			dir = 3,
		},
	},
}
