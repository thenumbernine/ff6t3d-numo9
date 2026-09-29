-- generated with ff6t3d/scripts/build-stages.lua


-- map 112
return {
	{
		class = "World",
		name = "generated maps #112",
		originalIndex = 112,
		size = {64, 64},
		palette = 50,
		paletteOffset = 0,
	},

	-- maps[112].doors[0] = {pos={x=7, y=42}, mapIndex=110, destFacingDir=0, unknown_3_6=0, dest={x=50, y=52}}
	{
		class = "Door",
		pos = {7, 21, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 110,
			pos = {50, 52},
			dir = 0,
		},
	},

	-- maps[112].doors[1] = {pos={x=8, y=60}, mapIndex=113, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=30, y=50}}
	{
		class = "Door",
		pos = {8, 3, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 113,
			pos = {30, 50},
			dir = 2,
			showDestName = true,
		},
	},
}
