-- generated with ff6t3d/scripts/build-stages.lua


-- map 296
return {
	{
		class = "World",
		name = "generated maps #296",
		originalIndex = 296,
		size = {64, 64},
		palette = 53,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 224,
	},

	-- maps[296].treasures[0] = {pos={x=38, y=12}, flag=225, item="🧥Nutkin Suit"}
	{
		class = "Treasure",
		standPos = {38, 51, -1},
		treasureFlagIndex = 225,
		items = {'🧥Nutkin Suit'},
	},

	-- maps[296].treasures[1] = {pos={x=49, y=12}, flag=235, item="💍Gauntlet"}
	{
		class = "Treasure",
		standPos = {49, 51, -1},
		treasureFlagIndex = 235,
		items = {'💍Gauntlet'},
	},

	-- maps[296].doors[0] = {pos={x=37, y=24}, mapIndex=339, destFacingDir=2, unknown_3_6=0, dest={x=37, y=46}}
	{
		class = "Door",
		pos = {37, 39, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 339,
			pos = {37, 46},
			dir = 2,
		},
	},
}
