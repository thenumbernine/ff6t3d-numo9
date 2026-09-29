-- generated with ff6t3d/scripts/build-stages.lua


-- map 367
return {
	{
		class = "World",
		name = "generated maps #367",
		originalIndex = 367,
		size = {16, 16},
		palette = 51,
		paletteOffset = 0,
		randomBattleIndex = 156,
	},

	-- maps[367].treasures[0] = {pos={x=7, y=6}, flag=181, item="🛡️Genji Shld"}
	{
		class = "Treasure",
		standPos = {7, 9, -1},
		treasureFlagIndex = 181,
		items = {'🛡️Genji Shld'},
	},

	-- maps[367].doors[0] = {pos={x=7, y=13}, mapIndex=359, destFacingDir=2, unknown_3_6=0, dest={x=10, y=11}}
	{
		class = "Door",
		pos = {7, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 359,
			pos = {10, 11},
			dir = 2,
		},
	},
}
