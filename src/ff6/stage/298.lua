-- generated with ff6t3d/scripts/build-stages.lua


-- map 298 - DARILL'S TOMB/B1
return {
	{
		class = "World",
		name = "generated maps #298",
		originalName = "DARILL'S TOMB/B1",
		originalIndex = 298,
		size = {128, 64},
		palette = 61,
		paletteOffset = 0,
		allowWarp = true,
		wavyLayer3 = true,
		randomBattleIndex = 149,
	},

	-- maps[298].doors[0] = {pos={x=13, y=10}, mapIndex=297, destFacingDir=2, unknown_3_6=0, dest={x=8, y=10}}
	{
		class = "Door",
		pos = {13, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 297,
			pos = {8, 10},
			dir = 2,
		},
	},

	-- maps[298].doors[1] = {pos={x=13, y=24}, mapIndex=299, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=37, y=12}}
	{
		class = "Door",
		pos = {13, 39, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {37, 12},
			dir = 2,
			showDestName = true,
		},
	},
}
