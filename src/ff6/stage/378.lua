-- generated with ff6t3d/scripts/build-stages.lua


-- map 378
return {
	{
		class = "World",
		name = "generated maps #378",
		originalIndex = 378,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[378].npcs[0] = {script=0x12562, palette=0x1, flag=0x15d, vramAddr=0x62, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x35, y=0x28, speed=0x1, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {53, 23, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 349,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map378_npc0',
	},

	-- maps[378].treasures[0] = {pos={x=50, y=42}, flag=110, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {50, 21, -1},
		treasureFlagIndex = 110,
		items = {'X-Potion'},
	},

	-- maps[378].treasures[1] = {pos={x=51, y=42}, flag=111, item="💍Cherub Down"}
	{
		class = "Treasure",
		standPos = {51, 21, -1},
		treasureFlagIndex = 111,
		items = {'💍Cherub Down'},
	},

	-- maps[378].treasures[2] = {pos={x=49, y=44}, flag=112, GP=8000}
	{
		class = "Treasure",
		standPos = {49, 19, -1},
		treasureFlagIndex = 112,
		gold = 8000,
	},

	-- maps[378].treasures[3] = {pos={x=51, y=44}, flag=113, item="Ether"}
	{
		class = "Treasure",
		standPos = {51, 19, -1},
		treasureFlagIndex = 113,
		items = {'Ether'},
	},

	-- maps[378].treasures[4] = {pos={x=54, y=44}, flag=114, item="💍Wall Ring"}
	{
		class = "Treasure",
		standPos = {54, 19, -1},
		treasureFlagIndex = 114,
		items = {'💍Wall Ring'},
	},

	-- maps[378].treasures[5] = {pos={x=56, y=44}, flag=115, GP=13000}
	{
		class = "Treasure",
		standPos = {56, 19, -1},
		treasureFlagIndex = 115,
		gold = 13000,
	},

	-- maps[378].treasures[6] = {pos={x=52, y=45}, flag=116, item="💍RunningShoes"}
	{
		class = "Treasure",
		standPos = {52, 18, -1},
		treasureFlagIndex = 116,
		items = {'💍RunningShoes'},
	},

	-- maps[378].treasures[7] = {pos={x=51, y=46}, flag=117, item="Elixir"}
	{
		class = "Treasure",
		standPos = {51, 17, -1},
		treasureFlagIndex = 117,
		items = {'Elixir'},
	},

	-- maps[378].treasures[8] = {pos={x=53, y=46}, flag=118, GP=20000}
	{
		class = "Treasure",
		standPos = {53, 17, -1},
		treasureFlagIndex = 118,
		gold = 20000,
	},

	-- maps[378].treasures[9] = {pos={x=49, y=47}, flag=119, item="💍Cure Ring"}
	{
		class = "Treasure",
		standPos = {49, 16, -1},
		treasureFlagIndex = 119,
		items = {'💍Cure Ring'},
	},

	-- maps[378].treasures[10] = {pos={x=50, y=47}, flag=120, item="💍Back Guard"}
	{
		class = "Treasure",
		standPos = {50, 16, -1},
		treasureFlagIndex = 120,
		items = {'💍Back Guard'},
	},

	-- maps[378].treasures[11] = {pos={x=55, y=42}, flag=121, item="🗡️Flame Sabre"}
	{
		class = "Treasure",
		standPos = {55, 21, -1},
		treasureFlagIndex = 121,
		items = {'🗡️Flame Sabre'},
	},

	-- maps[378].treasures[12] = {pos={x=56, y=49}, flag=257, item="Elixir"}
	{
		class = "Treasure",
		standPos = {56, 14, -1},
		treasureFlagIndex = 257,
		items = {'Elixir'},
	},

	-- maps[378].doors[0] = {pos={x=33, y=44}, mapIndex=377, destFacingDir=2, unknown_3_6=0, dest={x=13, y=20}}
	{
		class = "Door",
		pos = {33, 19, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 377,
			pos = {13, 20},
			dir = 2,
		},
	},

	-- maps[378].doors[1] = {pos={x=39, y=40}, mapIndex=378, destFacingDir=1, unknown_3_6=0, dest={x=52, y=33}}
	{
		class = "Door",
		pos = {39, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 378,
			pos = {52, 33},
			dir = 1,
		},
	},

	-- maps[378].doors[2] = {pos={x=51, y=32}, mapIndex=378, destFacingDir=3, unknown_3_6=0, dest={x=38, y=39}}
	{
		class = "Door",
		pos = {51, 31, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 378,
			pos = {38, 39},
			dir = 3,
		},
	},
}
