-- generated with ff6t3d/scripts/build-stages.lua


-- map 100
return {
	{
		class = "World",
		name = "generated maps #100",
		originalIndex = 100,
		size = {64, 64},
		palette = 45,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 63,
	},

	-- maps[100].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1e, y=0x35, speed=0x2, graphics=41, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {30, 10, -1},
		animIndex = 42,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 848,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map100_npc0',
	},

	-- maps[100].treasures[0] = {pos={x=30, y=33}, flag=39, item="💍Atlas Armlet"}
	{
		class = "Treasure",
		standPos = {30, 30, -1},
		treasureFlagIndex = 39,
		items = {'💍Atlas Armlet'},
	},

	-- maps[100].treasures[1] = {pos={x=8, y=52}, flag=40, item="Tent"}
	{
		class = "Treasure",
		standPos = {8, 11, -1},
		treasureFlagIndex = 40,
		items = {'Tent'},
	},

	-- maps[100].doors[0] = {pos={x=7, y=13}, mapIndex=95, destFacingDir=3, unknown_3_6=0, dest={x=10, y=26}}
	{
		class = "Door",
		pos = {7, 50, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 95,
			pos = {10, 26},
			dir = 3,
		},
	},

	-- maps[100].doors[1] = {pos={x=19, y=17}, mapIndex=96, destFacingDir=2, unknown_3_6=0, dest={x=16, y=22}}
	{
		class = "Door",
		pos = {19, 46, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 96,
			pos = {16, 22},
			dir = 2,
		},
	},

	-- maps[100].doors[2] = {pos={x=43, y=24}, mapIndex=96, destFacingDir=3, unknown_3_6=0, dest={x=21, y=21}}
	{
		class = "Door",
		pos = {43, 39, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 96,
			pos = {21, 21},
			dir = 3,
		},
	},

	-- maps[100].doors[3] = {pos={x=50, y=33}, mapIndex=96, destFacingDir=3, unknown_3_6=0, dest={x=28, y=25}}
	{
		class = "Door",
		pos = {50, 30, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 96,
			pos = {28, 25},
			dir = 3,
		},
	},

	-- maps[100].doors[4] = {pos={x=34, y=7}, mapIndex=96, destFacingDir=3, unknown_3_6=0, dest={x=14, y=12}}
	{
		class = "Door",
		pos = {34, 56, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 96,
			pos = {14, 12},
			dir = 3,
		},
	},

	-- maps[100].doors[5] = {pos={x=7, y=29}, mapIndex=102, destFacingDir=1, unknown_3_6=0, dest={x=43, y=51}}
	{
		class = "Door",
		pos = {7, 34, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 102,
			pos = {43, 51},
			dir = 1,
		},
	},

	-- maps[100].doors[6] = {pos={x=9, y=37}, mapIndex=96, destFacingDir=2, unknown_3_6=0, dest={x=25, y=16}}
	{
		class = "Door",
		pos = {9, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 96,
			pos = {25, 16},
			dir = 2,
		},
	},

	-- maps[100].doors[7] = {pos={x=30, y=52}, mapIndex=102, destFacingDir=3, unknown_3_6=0, dest={x=34, y=50}}
	{
		class = "Door",
		pos = {30, 11, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 102,
			pos = {34, 50},
			dir = 3,
		},
	},

	-- maps[100].doors[8] = {pos={x=58, y=45}, mapIndex=97, destFacingDir=1, unknown_3_6=0, dest={x=34, y=24}}
	{
		class = "Door",
		pos = {58, 18, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 97,
			pos = {34, 24},
			dir = 1,
		},
	},

	-- maps[100].doors[9] = {pos={x=7, y=48}, mapIndex=98, destFacingDir=3, unknown_3_6=0, dest={x=22, y=32}}
	{
		class = "Door",
		pos = {7, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 98,
			pos = {22, 32},
			dir = 3,
		},
	},

	-- maps[100].doors[10] = {pos={x=17, y=59}, mapIndex=101, destFacingDir=2, unknown_3_6=0, dest={x=10, y=49}}
	{
		class = "Door",
		pos = {17, 4, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 101,
			pos = {10, 49},
			dir = 2,
		},
	},

	-- maps[100].doors[11] = {pos={x=56, y=7}, mapIndex=100, destFacingDir=3, unknown_3_6=0, dest={x=30, y=36}}
	{
		class = "Door",
		pos = {56, 56, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {30, 36},
			dir = 3,
		},
	},

	-- maps[100].doors[12] = {pos={x=31, y=36}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=57, y=7}}
	{
		class = "Door",
		pos = {31, 27, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {57, 7},
			dir = 1,
		},
	},
}
