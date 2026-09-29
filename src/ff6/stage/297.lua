-- generated with ff6t3d/scripts/build-stages.lua


-- map 297
return {
	{
		class = "World",
		name = "generated maps #297",
		originalIndex = 297,
		size = {16, 16},
		palette = 52,
		paletteOffset = 0,
	},

	-- maps[297].touchTriggers[0] = {pos={x=8, y=10}, script={lo=16259, hi=0}}
	{
		class = "TouchTrigger",
		pos = {8, 5, 0},
		size = {1, 1, 1},
		touchID = 'map297_touch0',
	},

	-- maps[297].bigdoors[0] = {pos={x=7, y=8}, length=0x02, mapIndex=0x12a, showDestName=true, destFacingDir=0x2, unknown_3_6=0x0, dest={x=13, y=12}}
	{
		class = "Door",
		pos = {7, 7, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 298,
			pos = {13, 12},
			dir = 2,
			showDestName = true,
		},
	},

	-- maps[297].bigdoors[1] = {pos={x=1, y=14}, length=0x0d, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=25, y=53}}
	{
		class = "Door",
		pos = {1, 1, 0},
		size = {14, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {25, 53},
			dir = 2,
		},
	},
}
