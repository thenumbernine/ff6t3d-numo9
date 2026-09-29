-- generated with ff6t3d/scripts/build-stages.lua


-- map 177
return {
	{
		class = "World",
		name = "generated maps #177",
		originalIndex = 177,
		size = {16, 16},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 162,
	},

	-- maps[177].treasures[0] = {pos={x=9, y=7}, flag=166, item="💍Gold Hairpin"}
	{
		class = "Treasure",
		standPos = {9, 8, -1},
		treasureFlagIndex = 166,
		items = {'💍Gold Hairpin'},
	},

	-- maps[177].doors[0] = {pos={x=8, y=5}, mapIndex=179, destFacingDir=2, unknown_3_6=0, dest={x=11, y=11}}
	{
		class = "Door",
		pos = {8, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 179,
			pos = {11, 11},
			dir = 2,
		},
	},
}
