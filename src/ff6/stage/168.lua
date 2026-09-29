-- generated with ff6t3d/scripts/build-stages.lua


-- map 168
return {
	{
		class = "World",
		name = "generated maps #168",
		originalIndex = 168,
		size = {32, 32},
		palette = 44,
		paletteOffset = 128,
	},

	-- maps[168].touchTriggers[0] = {pos={x=8, y=11}, script={lo=51277, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 20, 0},
		size = {1, 1, 1},
		touchID = 'map168_touch0',
	},

	-- maps[168].touchTriggers[1] = {pos={x=9, y=11}, script={lo=51277, hi=1}}
	{
		class = "TouchTrigger",
		pos = {9, 20, 0},
		size = {1, 1, 1},
		touchID = 'map168_touch1',
	},

	-- maps[168].touchTriggers[2] = {pos={x=8, y=8}, script={lo=49699, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 23, 0},
		size = {1, 1, 1},
		touchID = 'map168_touch2',
	},

	-- maps[168].touchTriggers[3] = {pos={x=9, y=8}, script={lo=49699, hi=1}}
	{
		class = "TouchTrigger",
		pos = {9, 23, 0},
		size = {1, 1, 1},
		touchID = 'map168_touch3',
	},

	-- maps[168].bigdoors[0] = {pos={x=8, y=8}, length=0x01, mapIndex=0x0a7, destFacingDir=0x0, unknown_3_6=0x0, dest={x=25, y=25}}
	{
		class = "Door",
		pos = {8, 23, 0},
		size = {2, 1, 1},
		doorInfo = {
			mapIndex = 167,
			pos = {25, 25},
			dir = 0,
		},
	},
}
