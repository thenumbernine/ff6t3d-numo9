-- generated with ff6t3d/scripts/build-stages.lua


-- map 370
return {
	{
		class = "World",
		name = "generated maps #370",
		originalIndex = 370,
		size = {16, 16},
		palette = 51,
		paletteOffset = 0,
		randomBattleIndex = 159,
	},

	-- maps[370].treasures[0] = {pos={x=7, y=6}, flag=185, item="🏹Air Anchor"}
	{
		class = "Treasure",
		standPos = {7, 9, -1},
		treasureFlagIndex = 185,
		items = {'🏹Air Anchor'},
	},

	-- maps[370].doors[0] = {pos={x=7, y=13}, mapIndex=363, destFacingDir=2, unknown_3_6=0, dest={x=10, y=14}}
	{
		class = "Door",
		pos = {7, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 363,
			pos = {10, 14},
			dir = 2,
		},
	},
}
