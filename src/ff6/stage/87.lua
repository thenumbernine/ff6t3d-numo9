-- generated with ff6t3d/scripts/build-stages.lua


-- map 87 - BASEMENT 1
return {
	{
		class = "World",
		name = "generated maps #87",
		originalName = "BASEMENT 1",
		originalIndex = 87,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
		randomBattleIndex = 65,
	},

	-- maps[87].treasures[0] = {pos={x=32, y=42}, flag=32, item="🧥Iron Armor"}
	{
		class = "Treasure",
		standPos = {32, 21, -1},
		treasureFlagIndex = 32,
		items = {'🧥Iron Armor'},
	},

	-- maps[87].treasures[1] = {pos={x=33, y=56}, flag=33, item="💍Earrings"}
	{
		class = "Treasure",
		standPos = {33, 7, -1},
		treasureFlagIndex = 33,
		items = {'💍Earrings'},
	},

	-- maps[87].treasures[2] = {pos={x=47, y=33}, flag=34, item="🗡️RegalCutlass"}
	{
		class = "Treasure",
		standPos = {47, 30, -1},
		treasureFlagIndex = 34,
		items = {'🗡️RegalCutlass'},
	},

	-- maps[87].treasures[3] = {pos={x=48, y=33}, flag=35, item="🛡️Heavy Shld"}
	{
		class = "Treasure",
		standPos = {48, 30, -1},
		treasureFlagIndex = 35,
		items = {'🛡️Heavy Shld'},
	},

	-- maps[87].doors[0] = {pos={x=33, y=51}, mapIndex=89, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=96, y=42}}
	{
		class = "Door",
		pos = {33, 12, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 89,
			pos = {96, 42},
			dir = 3,
			showDestName = true,
		},
	},

	-- maps[87].doors[1] = {pos={x=57, y=48}, mapIndex=86, destFacingDir=1, unknown_3_6=0, dest={x=49, y=31}}
	{
		class = "Door",
		pos = {57, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {49, 31},
			dir = 1,
		},
	},

	-- maps[87].doors[2] = {pos={x=20, y=34}, mapIndex=84, destFacingDir=2, unknown_3_6=0, dest={x=15, y=54}}
	{
		class = "Door",
		pos = {20, 29, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 84,
			pos = {15, 54},
			dir = 2,
		},
	},
}
