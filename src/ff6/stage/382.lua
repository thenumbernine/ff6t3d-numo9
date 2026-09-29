-- generated with ff6t3d/scripts/build-stages.lua


-- map 382 - CAVE TO THE SEALED GATE
return {
	{
		class = "World",
		name = "generated maps #382",
		originalName = "CAVE TO THE SEALED GATE",
		originalIndex = 382,
		size = {128, 64},
		palette = 43,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 92,
	},

	-- maps[382].treasures[0] = {pos={x=36, y=39}, flag=122, item="🔪Assassin"}
	{
		class = "Treasure",
		standPos = {36, 24, -1},
		treasureFlagIndex = 122,
		items = {'🔪Assassin'},
	},

	-- maps[382].doors[0] = {pos={x=25, y=38}, mapIndex=511, destFacingDir=3, unknown_3_6=0, dest={x=169, y=194}}
	{
		class = "Door",
		pos = {25, 25, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {169, 194},
			dir = 3,
		},
	},

	-- maps[382].doors[1] = {pos={x=31, y=43}, mapIndex=383, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=50, y=43}}
	{
		class = "Door",
		pos = {31, 20, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 383,
			pos = {50, 43},
			dir = 2,
			showDestName = true,
		},
	},
}
