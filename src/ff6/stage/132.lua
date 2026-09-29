-- generated with ff6t3d/scripts/build-stages.lua


-- map 132 - PHANTOM FOREST
return {
	{
		class = "World",
		name = "generated maps #132",
		originalName = "PHANTOM FOREST",
		originalIndex = 132,
		size = {32, 16},
		palette = 55,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 68,
	},

	-- maps[132].doors[0] = {pos={x=28, y=7}, mapIndex=133, destFacingDir=0, unknown_3_6=0, dest={x=3, y=13}}
	{
		class = "Door",
		pos = {28, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 133,
			pos = {3, 13},
			dir = 0,
		},
	},

	-- maps[132].bigdoors[0] = {pos={x=0, y=0}, length=0x0f, vertical=true, mapIndex=0x000, destFacingDir=0x0, unknown_3_6=0x0, dest={x=178, y=81}}
	{
		class = "Door",
		pos = {0, 0, 0},
		size = {1, 16, 1},
		doorInfo = {
			mapIndex = 0,
			pos = {178, 81},
			dir = 0,
		},
	},
}
