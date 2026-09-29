-- generated with ff6t3d/scripts/build-stages.lua


-- map 401
return {
	{
		class = "World",
		name = "generated maps #401",
		originalIndex = 401,
		size = {64, 64},
		palette = 43,
		paletteOffset = 128,
		randomBattleIndex = 143,
	},

	-- maps[401].treasures[0] = {pos={x=55, y=21}, flag=196, item="Ether"}
	{
		class = "Treasure",
		standPos = {55, 42, -1},
		treasureFlagIndex = 196,
		items = {'Ether'},
	},

	-- maps[401].treasures[1] = {pos={x=45, y=21}, flag=197, item="♦Wing Edge"}
	{
		class = "Treasure",
		standPos = {45, 42, -1},
		treasureFlagIndex = 197,
		items = {'♦Wing Edge'},
	},

	-- maps[401].treasures[2] = {pos={x=58, y=43}, flag=198, monsterBattle="#312:Master Pug"}
	{
		class = "Treasure",
		standPos = {58, 20, -1},
		treasureFlagIndex = 198,
		eventBattleOptionsIndex = 113,
	},

	-- maps[401].treasures[3] = {pos={x=49, y=46}, flag=199, item="🃏Doom Darts"}
	{
		class = "Treasure",
		standPos = {49, 17, -1},
		treasureFlagIndex = 199,
		items = {'🃏Doom Darts'},
	},

	-- maps[401].treasures[4] = {pos={x=18, y=28}, flag=200, item="Magicite"}
	{
		class = "Treasure",
		standPos = {18, 35, -1},
		treasureFlagIndex = 200,
		items = {'Magicite'},
	},

	-- maps[401].treasures[5] = {pos={x=8, y=20}, flag=201, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {8, 43, -1},
		treasureFlagIndex = 201,
		items = {'X-Potion'},
	},

	-- maps[401].doors[0] = {pos={x=42, y=4}, mapIndex=61, destFacingDir=2, unknown_3_6=0, dest={x=35, y=37}}
	{
		class = "Door",
		pos = {42, 59, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 61,
			pos = {35, 37},
			dir = 2,
		},
	},

	-- maps[401].doors[1] = {pos={x=43, y=26}, mapIndex=401, destFacingDir=2, unknown_3_6=0, dest={x=43, y=41}}
	{
		class = "Door",
		pos = {43, 37, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {43, 41},
			dir = 2,
		},
	},

	-- maps[401].doors[2] = {pos={x=43, y=39}, mapIndex=401, destFacingDir=0, unknown_3_6=0, dest={x=43, y=25}}
	{
		class = "Door",
		pos = {43, 24, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {43, 25},
			dir = 0,
		},
	},

	-- maps[401].doors[3] = {pos={x=50, y=26}, mapIndex=401, destFacingDir=2, unknown_3_6=0, dest={x=50, y=38}}
	{
		class = "Door",
		pos = {50, 37, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {50, 38},
			dir = 2,
		},
	},

	-- maps[401].doors[4] = {pos={x=50, y=36}, mapIndex=401, destFacingDir=0, unknown_3_6=0, dest={x=50, y=25}}
	{
		class = "Door",
		pos = {50, 27, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {50, 25},
			dir = 0,
		},
	},

	-- maps[401].doors[5] = {pos={x=58, y=26}, mapIndex=401, destFacingDir=2, unknown_3_6=0, dest={x=58, y=38}}
	{
		class = "Door",
		pos = {58, 37, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {58, 38},
			dir = 2,
		},
	},

	-- maps[401].doors[6] = {pos={x=58, y=36}, mapIndex=401, destFacingDir=0, unknown_3_6=0, dest={x=58, y=25}}
	{
		class = "Door",
		pos = {58, 27, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {58, 25},
			dir = 0,
		},
	},

	-- maps[401].doors[7] = {pos={x=19, y=16}, mapIndex=402, destFacingDir=2, unknown_3_6=0, dest={x=22, y=43}}
	{
		class = "Door",
		pos = {19, 47, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 402,
			pos = {22, 43},
			dir = 2,
		},
	},

	-- maps[401].bigdoors[0] = {pos={x=33, y=41}, length=0x01, vertical=true, mapIndex=0x191, destFacingDir=0x3, unknown_3_6=0x0, dest={x=27, y=6}}
	{
		class = "Door",
		pos = {33, 21, 0},
		size = {1, 2, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {27, 6},
			dir = 3,
		},
	},

	-- maps[401].bigdoors[1] = {pos={x=28, y=6}, length=0x01, vertical=true, mapIndex=0x191, destFacingDir=0x1, unknown_3_6=0x0, dest={x=34, y=41}}
	{
		class = "Door",
		pos = {28, 56, 0},
		size = {1, 2, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {34, 41},
			dir = 1,
		},
	},
}
