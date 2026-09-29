-- generated with ff6t3d/scripts/build-stages.lua


-- map 304
return {
	{
		class = "World",
		name = "generated maps #304",
		originalIndex = 304,
		size = {128, 64},
		palette = 56,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 210,
	},

	-- maps[304].treasures[0] = {pos={x=33, y=35}, flag=215, item="🃏Fixed Dice"}
	{
		class = "Treasure",
		standPos = {33, 28, -1},
		treasureFlagIndex = 215,
		items = {'🃏Fixed Dice'},
	},

	-- maps[304].doors[0] = {pos={x=40, y=46}, mapIndex=303, destFacingDir=2, unknown_3_6=0, dest={x=21, y=21}}
	{
		class = "Door",
		pos = {40, 17, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 303,
			pos = {21, 21},
			dir = 2,
		},
	},

	-- maps[304].doors[1] = {pos={x=32, y=51}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=11, y=33}}
	{
		class = "Door",
		pos = {32, 12, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 334,
			pos = {11, 33},
			dir = 2,
		},
	},
}
