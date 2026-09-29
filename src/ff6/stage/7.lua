-- generated with ff6t3d/scripts/build-stages.lua


-- map 7
return {
	{
		class = "World",
		name = "generated maps #7",
		originalIndex = 7,
		size = {64, 64},
		palette = 54,
		paletteOffset = 0,
	},

	-- maps[7].npcs[0] = {script=0x12007, palette=0x4, flag=0x156, vramAddr=0x07, masterNPC=0x00, masterOffset=0x1, masterOffsetAxis=true, x=0x0c, y=0x08, speed=0x1, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 55, -1},
		animIndex = 10,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 342,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc0',
	},

	-- maps[7].npcs[1] = {script=0x12029, palette=0x0, flag=0x157, vramAddr=0x29, masterNPC=0x00, masterOffset=0x1, masterOffsetAxis=true, x=0x0d, y=0x0a, speed=0x2, graphics=107, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x2}
	{
		class = "NPC",
		standPos = {13, 53, -1},
		animIndex = 108,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 343,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map7_npc1',
	},

	-- maps[7].npcs[2] = {script=0x12240, palette=0x0, flag=0x15a, vramAddr=0x40, masterNPC=0x02, masterOffset=0x1, masterOffsetAxis=true, x=0x05, y=0x1f, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {5, 32, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 346,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc2',
	},

	-- maps[7].npcs[3] = {script=0x1223d, palette=0x3, flag=0x15b, vramAddr=0x3d, masterNPC=0x02, masterOffset=0x1, masterOffsetAxis=true, x=0x0f, y=0x1f, speed=0x1, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 32, -1},
		animIndex = 31,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 347,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc3',
	},

	-- maps[7].npcs[4] = {script=0x123d8, palette=0x3, flag=0x172, vramAddr=0x58, hflip=true, masterNPC=0x03, masterOffset=0x1, masterOffsetAxis=true, x=0x35, y=0x09, speed=0x1, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {53, 54, -1},
		animIndex = 48,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 370,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc4',
	},

	-- maps[7].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x173, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x0d, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {25, 50, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 371,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc5',
	},

	-- maps[7].npcs[6] = {script=0x142b4, palette=0x2, flag=0x177, vramAddr=0x34, hflip=true, masterNPC=0x02, masterOffset=0x2, masterOffsetAxis=true, x=0x3a, y=0x3a, speed=0x1, graphics=0, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 5, -1},
		animIndex = 1,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 375,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc6',
	},

	-- maps[7].npcs[7] = {script=0x142cc, palette=0x1, flag=0x178, vramAddr=0x4c, hflip=true, masterNPC=0x02, masterOffset=0x2, masterOffsetAxis=true, x=0x38, y=0x38, speed=0x1, graphics=1, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {56, 7, -1},
		animIndex = 2,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 376,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc7',
	},

	-- maps[7].npcs[8] = {script=0x142e4, palette=0x4, flag=0x179, vramAddr=0x64, hflip=true, masterNPC=0x02, masterOffset=0x2, masterOffsetAxis=true, x=0x35, y=0x3b, speed=0x1, graphics=2, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {53, 4, -1},
		animIndex = 3,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 377,
		ff6DirIndex = 0,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc8',
	},

	-- maps[7].npcs[9] = {script=0x142fc, palette=0x4, flag=0x17a, vramAddr=0x7c, hflip=true, masterNPC=0x02, masterOffset=0x2, masterOffsetAxis=true, x=0x29, y=0x38, speed=0x1, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {41, 7, -1},
		animIndex = 4,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 378,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc9',
	},

	-- maps[7].npcs[10] = {script=0x14314, palette=0x0, flag=0x17b, vramAddr=0x14, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x30, y=0x38, speed=0x1, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {48, 7, -1},
		animIndex = 5,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 379,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc10',
	},

	-- maps[7].npcs[11] = {script=0x1432c, palette=0x0, flag=0x17c, vramAddr=0x2c, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x2f, y=0x39, speed=0x1, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {47, 6, -1},
		animIndex = 6,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 380,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc11',
	},

	-- maps[7].npcs[12] = {script=0x14344, palette=0x0, flag=0x17d, vramAddr=0x44, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x2f, y=0x35, speed=0x1, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {47, 10, -1},
		animIndex = 7,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 381,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc12',
	},

	-- maps[7].npcs[13] = {script=0x1435c, palette=0x3, flag=0x17e, vramAddr=0x5c, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x33, y=0x38, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {51, 7, -1},
		animIndex = 8,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 382,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map7_npc13',
	},

	-- maps[7].npcs[14] = {script=0x14374, palette=0x3, flag=0x17f, vramAddr=0x74, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x34, y=0x39, speed=0x1, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {52, 6, -1},
		animIndex = 9,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 383,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc14',
	},

	-- maps[7].npcs[15] = {script=0x1438c, palette=0x4, flag=0x180, vramAddr=0x0c, hflip=true, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x31, y=0x3a, speed=0x1, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {49, 5, -1},
		animIndex = 10,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 384,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc15',
	},

	-- maps[7].npcs[16] = {script=0x143a4, palette=0x5, flag=0x181, vramAddr=0x24, hflip=true, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x32, y=0x37, speed=0x2, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {50, 8, -1},
		animIndex = 11,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 385,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 2,
		npcID = 'map7_npc16',
	},

	-- maps[7].npcs[17] = {script=0x143bc, palette=0x3, flag=0x182, vramAddr=0x3c, hflip=true, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x35, y=0x36, speed=0x2, graphics=11, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {53, 9, -1},
		animIndex = 12,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 386,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 2,
		npcID = 'map7_npc17',
	},

	-- maps[7].npcs[18] = {script=0x143d4, palette=0x5, flag=0x183, vramAddr=0x54, hflip=true, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x36, y=0x37, speed=0x1, graphics=12, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {54, 8, -1},
		animIndex = 13,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 387,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc18',
	},

	-- maps[7].npcs[19] = {script=0x143dc, palette=0x5, flag=0x184, vramAddr=0x5c, hflip=true, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, x=0x2a, y=0x3a, speed=0x1, graphics=13, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {42, 5, -1},
		animIndex = 14,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 388,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc19',
	},

	-- maps[7].npcs[20] = {script=0x1224b, palette=0x6, flag=0x18c, vramAddr=0x4b, masterNPC=0x02, masterOffset=0x1, masterOffsetAxis=true, x=0x05, y=0x1f, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {5, 32, -1},
		animIndex = 105,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 396,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map7_npc20',
	},

	-- maps[7].npcs[21] = {script=0x23510, palette=0x3, flag=0x1ef, vramAddr=0x10, masterNPC=0x15, masterOffset=0x1, isSlave=true, x=0x29, y=0x0e, speed=0x1, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {41, 49, -1},
		animIndex = 31,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 495,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map7_npc21',
	},

	-- maps[7].touchTriggers[0] = {pos={x=57, y=14}, script={lo=9176, hi=1}}
	{
		class = "TouchTrigger",
		pos = {57, 49, 0},
		size = {1, 1, 1},
		touchID = 'map7_touch0',
	},

	-- maps[7].touchTriggers[1] = {pos={x=8, y=36}, script={lo=62641, hi=0}}
	{
		class = "TouchTrigger",
		pos = {8, 27, 0},
		size = {1, 1, 1},
		touchID = 'map7_touch1',
	},

	-- maps[7].doors[0] = {pos={x=40, y=10}, mapIndex=6, destFacingDir=3, unknown_3_6=0, dest={x=19, y=6}}
	{
		class = "Door",
		pos = {40, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 6,
			pos = {19, 6},
			dir = 3,
		},
	},

	-- maps[7].doors[1] = {pos={x=40, y=18}, mapIndex=7, destFacingDir=2, unknown_3_6=0, dest={x=50, y=51}}
	{
		class = "Door",
		pos = {40, 45, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 7,
			pos = {50, 51},
			dir = 2,
		},
	},

	-- maps[7].doors[2] = {pos={x=50, y=50}, mapIndex=7, destFacingDir=0, unknown_3_6=0, dest={x=40, y=17}}
	{
		class = "Door",
		pos = {50, 13, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 7,
			pos = {40, 17},
			dir = 0,
		},
	},

	-- maps[7].doors[3] = {pos={x=50, y=62}, mapIndex=7, destFacingDir=2, unknown_3_6=0, dest={x=10, y=30}}
	{
		class = "Door",
		pos = {50, 1, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 7,
			pos = {10, 30},
			dir = 2,
		},
	},

	-- maps[7].doors[4] = {pos={x=10, y=29}, mapIndex=7, destFacingDir=0, unknown_3_6=0, dest={x=50, y=61}}
	{
		class = "Door",
		pos = {10, 34, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 7,
			pos = {50, 61},
			dir = 0,
		},
	},

	-- maps[7].doors[5] = {pos={x=43, y=55}, mapIndex=7, destFacingDir=0, unknown_3_6=0, dest={x=57, y=14}}
	{
		class = "Door",
		pos = {43, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 7,
			pos = {57, 14},
			dir = 0,
		},
	},

	-- maps[7].doors[6] = {pos={x=57, y=15}, mapIndex=7, destFacingDir=2, unknown_3_6=0, dest={x=43, y=56}}
	{
		class = "Door",
		pos = {57, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 7,
			pos = {43, 56},
			dir = 2,
		},
	},

	-- maps[7].doors[7] = {pos={x=50, y=9}, mapIndex=8, destFacingDir=2, unknown_3_6=0, dest={x=109, y=41}}
	{
		class = "Door",
		pos = {50, 54, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 8,
			pos = {109, 41},
			dir = 2,
		},
	},
}
