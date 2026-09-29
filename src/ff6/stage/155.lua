-- generated with ff6t3d/scripts/build-stages.lua


-- map 155
return {
	{
		class = "World",
		name = "generated maps #155",
		originalIndex = 155,
		size = {16, 16},
		palette = 45,
		paletteOffset = 128,
	},

	-- maps[155].touchTriggers[0] = {pos={x=10, y=5}, script={lo=27183, hi=1}}
	{
		class = "TouchTrigger",
		pos = {10, 10, 0},
		size = {1, 1, 1},
		touchID = 'map155_touch0',
	},

	-- maps[155].touchTriggers[1] = {pos={x=10, y=4}, script={lo=49684, hi=1}}
	{
		class = "TouchTrigger",
		pos = {10, 11, 0},
		size = {1, 1, 1},
		touchID = 'map155_touch1',
	},

	-- maps[155].doors[0] = {pos={x=11, y=12}, mapIndex=166, destFacingDir=2, unknown_3_6=0, dest={x=8, y=5}}
	{
		class = "Door",
		pos = {11, 3, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 166,
			pos = {8, 5},
			dir = 2,
		},
	},

	-- maps[155].doors[1] = {pos={x=10, y=4}, mapIndex=156, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=15, y=20}}
	{
		class = "Door",
		pos = {10, 11, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 156,
			pos = {15, 20},
			dir = 0,
			showDestName = true,
		},
	},
}
