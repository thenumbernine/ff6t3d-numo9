-- generated with ff6t3d/scripts/build-stages.lua


-- map 14 - CHOCOBO STABLE
return {
	{
		class = "World",
		name = "generated maps #14",
		originalName = "CHOCOBO STABLE",
		originalIndex = 14,
		size = {16, 16},
		palette = 60,
		paletteOffset = 0,
	},

	-- maps[14].bigdoors[0] = {pos={x=7, y=7}, length=0x02, mapIndex=0x00f, destFacingDir=0x0, unknown_3_6=0x0, dest={x=88, y=46}}
	{
		class = "Door",
		pos = {7, 8, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 15,
			pos = {88, 46},
			dir = 0,
		},
	},

	-- maps[14].bigdoors[1] = {pos={x=0, y=14}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=0, y=0}}
	{
		class = "Door",
		pos = {0, 1, 0},
		size = {16, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {0, 0},
			dir = 2,
		},
	},
}
