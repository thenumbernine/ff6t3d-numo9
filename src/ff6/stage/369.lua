-- generated with ff6t3d/scripts/build-stages.lua


-- map 369
return {
	{
		class = "World",
		name = "generated maps #369",
		originalIndex = 369,
		size = {16, 16},
		palette = 51,
		paletteOffset = 0,
		randomBattleIndex = 156,
	},

	-- maps[369].treasures[0] = {pos={x=7, y=6}, flag=183, item="🧥Force Armor"}
	{
		class = "Treasure",
		standPos = {7, 9, -1},
		treasureFlagIndex = 183,
		items = {'🧥Force Armor'},
	},

	-- maps[369].doors[0] = {pos={x=7, y=13}, mapIndex=361, destFacingDir=2, unknown_3_6=0, dest={x=10, y=11}}
	{
		class = "Door",
		pos = {7, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 361,
			pos = {10, 11},
			dir = 2,
		},
	},
}
