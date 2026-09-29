-- generated with ff6t3d/scripts/build-stages.lua


-- map 135
return {
	{
		class = "World",
		name = "generated maps #135",
		originalIndex = 135,
		size = {32, 16},
		palette = 55,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 69,
	},

	-- maps[135].doors[0] = {pos={x=3, y=13}, mapIndex=134, destFacingDir=2, unknown_3_6=0, dest={x=11, y=8}}
	{
		class = "Door",
		pos = {3, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 134,
			pos = {11, 8},
			dir = 2,
		},
	},

	-- maps[135].doors[1] = {pos={x=23, y=7}, mapIndex=140, destFacingDir=0, unknown_3_6=0, dest={x=79, y=14}}
	{
		class = "Door",
		pos = {23, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 140,
			pos = {79, 14},
			dir = 0,
		},
	},
}
