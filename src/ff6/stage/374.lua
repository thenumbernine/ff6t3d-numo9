-- generated with ff6t3d/scripts/build-stages.lua


-- map 374
return {
	{
		class = "World",
		name = "generated maps #374",
		originalIndex = 374,
		size = {32, 32},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 89,
	},

	-- maps[374].treasures[0] = {pos={x=18, y=9}, flag=108, item="🧥Chocobo Suit"}
	{
		class = "Treasure",
		standPos = {18, 22, -1},
		treasureFlagIndex = 108,
		items = {'🧥Chocobo Suit'},
	},

	-- maps[374].doors[0] = {pos={x=10, y=12}, mapIndex=375, destFacingDir=2, unknown_3_6=0, dest={x=36, y=42}}
	{
		class = "Door",
		pos = {10, 19, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {36, 42},
			dir = 2,
		},
	},
}
