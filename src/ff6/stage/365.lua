-- generated with ff6t3d/scripts/build-stages.lua


-- map 365
return {
	{
		class = "World",
		name = "generated maps #365",
		originalIndex = 365,
		size = {16, 16},
		palette = 51,
		paletteOffset = 0,
		randomBattleIndex = 156,
	},

	-- maps[365].treasures[0] = {pos={x=7, y=6}, flag=180, item="💍Safety Bit"}
	{
		class = "Treasure",
		standPos = {7, 9, -1},
		treasureFlagIndex = 180,
		items = {'💍Safety Bit'},
	},

	-- maps[365].touchTriggers[0] = {pos={x=8, y=6}, script={lo=21926, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 9, 0},
		size = {1, 1, 1},
		touchID = 'map365_touch0',
	},

	-- maps[365].doors[0] = {pos={x=7, y=13}, mapIndex=363, destFacingDir=2, unknown_3_6=0, dest={x=10, y=11}}
	{
		class = "Door",
		pos = {7, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 363,
			pos = {10, 11},
			dir = 2,
		},
	},
}
