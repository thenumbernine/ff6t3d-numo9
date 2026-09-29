-- generated with ff6t3d/scripts/build-stages.lua


-- map 66 - BASEMENT 1
return {
	{
		class = "World",
		name = "generated maps #66",
		originalName = "BASEMENT 1",
		originalIndex = 66,
		size = {128, 64},
		palette = 44,
		paletteOffset = 0,
	},

	-- maps[66].treasures[0] = {pos={x=3, y=53}, flag=154, item="🪖Regal Crown"}
	{
		class = "Treasure",
		standPos = {3, 10, -1},
		treasureFlagIndex = 154,
		items = {'🪖Regal Crown'},
	},

	-- maps[66].doors[0] = {pos={x=3, y=56}, mapIndex=62, destFacingDir=2, unknown_3_6=0, dest={x=4, y=8}}
	{
		class = "Door",
		pos = {3, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 62,
			pos = {4, 8},
			dir = 2,
		},
	},
}
