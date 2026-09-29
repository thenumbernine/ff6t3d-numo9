-- generated with ff6t3d/scripts/build-stages.lua


-- map 74 - SOUTH FIGARO
return {
	{
		class = "World",
		name = "generated maps #74",
		originalName = "SOUTH FIGARO",
		originalIndex = 74,
		size = {64, 64},
		palette = 61,
		paletteOffset = 128,
		wavyLayer3 = true,
	},

	-- maps[74].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x15, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {29, 42, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		eventVehicle = 2,
		vehicleHideRider = true,
		npcID = 'map74_npc0',
	},

	-- maps[74].npcs[1] = {script=0x0802e, palette=0x3, flag=0x07a, vramAddr=0x2e, masterNPC=0x00, masterOffset=0x4, x=0x1d, y=0x16, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {29, 41, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 122,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map74_npc1',
	},

	-- maps[74].npcs[2] = {script=0x08032, palette=0x3, flag=0x07a, vramAddr=0x32, masterNPC=0x00, masterOffset=0x4, x=0x1a, y=0x18, speed=0x0, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {26, 39, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 122,
		ff6DirIndex = 0,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map74_npc2',
	},

	-- maps[74].npcs[3] = {script=0x0803a, palette=0x1, flag=0x000, vramAddr=0x3a, masterNPC=0x00, masterOffset=0x4, x=0x14, y=0x15, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {20, 42, -1},
		animIndex = 20,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map74_npc3',
	},

	-- maps[74].npcs[4] = {script=0x0803a, palette=0x1, flag=0x000, vramAddr=0x3a, masterNPC=0x00, masterOffset=0x4, x=0x14, y=0x14, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {20, 43, -1},
		animIndex = 20,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map74_npc4',
	},

	-- maps[74].npcs[5] = {script=0x0803e, palette=0x1, flag=0x000, vramAddr=0x3e, masterNPC=0x00, masterOffset=0x4, x=0x12, y=0x18, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {18, 39, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map74_npc5',
	},

	-- maps[74].npcs[6] = {script=0x08042, palette=0x1, flag=0x07b, vramAddr=0x42, masterNPC=0x00, masterOffset=0x4, x=0x33, y=0x0f, speed=0x3, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {51, 48, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 123,
		ff6DirIndex = 1,
		ff6WalkSpeed = 3,
		npcID = 'map74_npc6',
	},

	-- maps[74].npcs[7] = {script=0x08053, palette=0x0, flag=0x07c, vramAddr=0x53, masterNPC=0x00, masterOffset=0x4, x=0x34, y=0x0f, speed=0x2, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {52, 48, -1},
		animIndex = 38,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 124,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map74_npc7',
	},

	-- maps[74].npcs[8] = {script=0x0806b, palette=0x1, flag=0x000, vramAddr=0x6b, masterNPC=0x00, masterOffset=0x4, x=0x1f, y=0x1a, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {31, 37, -1},
		animIndex = 20,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map74_npc8',
	},

	-- maps[74].npcs[9] = {script=0x0806f, palette=0x0, flag=0x000, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x4, x=0x1d, y=0x1f, speed=0x2, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {29, 32, -1},
		animIndex = 39,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 0,
		ff6DirIndex = 0,
		wanderIdle = true,
		ff6WalkSpeed = 2,
		npcID = 'map74_npc9',
	},

	-- maps[74].npcs[10] = {script=0x08073, palette=0x3, flag=0x000, vramAddr=0x73, masterNPC=0x00, masterOffset=0x4, x=0x1f, y=0x2d, speed=0x0, graphics=36, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x1, animation=0x0}
	{
		class = "NPC",
		standPos = {31, 18, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 0,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map74_npc10',
	},

	-- maps[74].npcs[11] = {script=0x08077, palette=0x0, flag=0x000, vramAddr=0x77, masterNPC=0x00, masterOffset=0x4, x=0x16, y=0x30, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {22, 15, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 0,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map74_npc11',
	},

	-- maps[74].treasures[0] = {pos={x=22, y=18}, flag=20, item="Fenix Down"}
	{
		class = "Treasure",
		standPos = {22, 45, -1},
		treasureFlagIndex = 20,
		items = {'Fenix Down'},
	},

	-- maps[74].treasures[1] = {pos={x=32, y=16}, flag=21, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {32, 47, -1},
		treasureFlagIndex = 21,
		items = {'X-Potion'},
	},

	-- maps[74].treasures[2] = {pos={x=15, y=45}, flag=22, item="Tent"}
	{
		class = "Treasure",
		standPos = {15, 18, -1},
		treasureFlagIndex = 22,
		items = {'Tent'},
	},

	-- maps[74].treasures[3] = {pos={x=15, y=47}, flag=23, item="Remedy"}
	{
		class = "Treasure",
		standPos = {15, 16, -1},
		treasureFlagIndex = 23,
		items = {'Remedy'},
	},

	-- maps[74].treasures[4] = {pos={x=6, y=31}, flag=24, item="Revivify"}
	{
		class = "Treasure",
		standPos = {6, 32, -1},
		treasureFlagIndex = 24,
		items = {'Revivify'},
	},

	-- maps[74].treasures[5] = {pos={x=14, y=28}, flag=25, item="Tent"}
	{
		class = "Treasure",
		standPos = {14, 35, -1},
		treasureFlagIndex = 25,
		items = {'Tent'},
	},

	-- maps[74].treasures[6] = {pos={x=2, y=43}, flag=230, item="Elixir"}
	{
		class = "Treasure",
		standPos = {2, 20, -1},
		treasureFlagIndex = 230,
		items = {'Elixir'},
	},

	-- maps[74].treasures[7] = {pos={x=11, y=23}, flag=231, item="Fenix Down"}
	{
		class = "Treasure",
		standPos = {11, 40, -1},
		treasureFlagIndex = 231,
		items = {'Fenix Down'},
	},

	-- maps[74].doors[0] = {pos={x=15, y=18}, mapIndex=81, destFacingDir=0, unknown_3_6=0, dest={x=4, y=16}}
	{
		class = "Door",
		pos = {15, 45, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 81,
			pos = {4, 16},
			dir = 0,
		},
	},

	-- maps[74].doors[1] = {pos={x=23, y=15}, mapIndex=81, destFacingDir=0, unknown_3_6=0, dest={x=16, y=15}}
	{
		class = "Door",
		pos = {23, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 81,
			pos = {16, 15},
			dir = 0,
		},
	},

	-- maps[74].doors[2] = {pos={x=22, y=14}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=8, y=27}}
	{
		class = "Door",
		pos = {22, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {8, 27},
			dir = 2,
		},
	},

	-- maps[74].doors[3] = {pos={x=48, y=37}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=52, y=29}}
	{
		class = "Door",
		pos = {48, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {52, 29},
			dir = 2,
		},
	},

	-- maps[74].doors[4] = {pos={x=34, y=35}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=4, y=6}}
	{
		class = "Door",
		pos = {34, 28, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {4, 6},
			dir = 2,
		},
	},

	-- maps[74].doors[5] = {pos={x=37, y=40}, mapIndex=86, destFacingDir=0, unknown_3_6=0, dest={x=36, y=22}}
	{
		class = "Door",
		pos = {37, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {36, 22},
			dir = 0,
		},
	},

	-- maps[74].doors[6] = {pos={x=15, y=37}, mapIndex=76, destFacingDir=0, unknown_3_6=0, dest={x=52, y=14}}
	{
		class = "Door",
		pos = {15, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 76,
			pos = {52, 14},
			dir = 0,
		},
	},

	-- maps[74].doors[7] = {pos={x=22, y=42}, mapIndex=78, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=26, y=52}}
	{
		class = "Door",
		pos = {22, 21, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 78,
			pos = {26, 52},
			dir = 0,
			showDestName = true,
		},
	},

	-- maps[74].doors[8] = {pos={x=29, y=17}, mapIndex=77, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=103, y=16}}
	{
		class = "Door",
		pos = {29, 46, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 77,
			pos = {103, 16},
			dir = 0,
			showDestName = true,
		},
	},

	-- maps[74].doors[9] = {pos={x=35, y=17}, mapIndex=77, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=114, y=16}}
	{
		class = "Door",
		pos = {35, 46, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 77,
			pos = {114, 16},
			dir = 0,
			showDestName = true,
		},
	},

	-- maps[74].doors[10] = {pos={x=44, y=30}, mapIndex=85, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=104, y=57}}
	{
		class = "Door",
		pos = {44, 33, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 85,
			pos = {104, 57},
			dir = 0,
			showDestName = true,
		},
	},

	-- maps[74].doors[11] = {pos={x=46, y=39}, mapIndex=86, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=49, y=54}}
	{
		class = "Door",
		pos = {46, 24, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {49, 54},
			dir = 0,
			showDestName = true,
		},
	},

	-- maps[74].bigdoors[0] = {pos={x=0, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=84, y=112}}
	{
		class = "Door",
		pos = {0, 16, 0},
		size = {1, 48, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {84, 112},
			dir = 3,
		},
	},

	-- maps[74].bigdoors[1] = {pos={x=56, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=87, y=112}}
	{
		class = "Door",
		pos = {56, 16, 0},
		size = {1, 48, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {87, 112},
			dir = 1,
		},
	},

	-- maps[74].bigdoors[2] = {pos={x=0, y=1}, length=0x3f, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=85, y=111}}
	{
		class = "Door",
		pos = {0, 62, 0},
		size = {64, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {85, 111},
			dir = 0,
		},
	},

	-- maps[74].bigdoors[3] = {pos={x=18, y=55}, length=0x02, mapIndex=0x05b, destFacingDir=0x2, unknown_3_6=0x0, dest={x=9, y=2}}
	{
		class = "Door",
		pos = {18, 8, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 91,
			pos = {9, 2},
			dir = 2,
		},
	},

	-- maps[74].bigdoors[4] = {pos={x=8, y=32}, length=0x02, mapIndex=0x050, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=88, y=46}}
	{
		class = "Door",
		pos = {8, 31, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 80,
			pos = {88, 46},
			dir = 0,
			showDestName = true,
		},
	},
}
