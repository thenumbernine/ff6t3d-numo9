-- generated with ff6t3d/scripts/build-stages.lua


-- map 366
return {
	{
		class = "World",
		name = "generated maps #366",
		originalIndex = 366,
		size = {16, 16},
		palette = 51,
		paletteOffset = 0,
		randomBattleIndex = 156,
	},

	-- maps[366].treasures[0] = {pos={x=7, y=7}, flag=184, item="💍Gem Box"}
	{
		class = "Treasure",
		standPos = {7, 8, -1},
		treasureFlagIndex = 184,
		items = {'💍Gem Box'},
	},

	-- maps[366].touchTriggers[0] = {pos={x=7, y=8}, script={lo=21568, hi=2}}
	{
		class = "TouchTrigger",
		pos = {7, 7, 0},
		size = {1, 1, 1},
		touchID = 'map366_touch0',
	},

	-- maps[366].doors[0] = {pos={x=7, y=13}, mapIndex=364, destFacingDir=2, unknown_3_6=0, dest={x=7, y=7}}
	{
		class = "Door",
		pos = {7, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 364,
			pos = {7, 7},
			dir = 2,
		},
	},
}
