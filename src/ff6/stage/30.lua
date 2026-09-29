-- generated with ff6t3d/scripts/build-stages.lua


-- map 30 - ELDER'S HOUSE
return {
	{
		class = "World",
		name = "generated maps #30",
		originalName = "ELDER'S HOUSE",
		originalIndex = 30,
		size = {128, 64},
		palette = 59,
		paletteOffset = 128,
	},

	-- maps[30].npcs[0] = {script=0x2d1e7, palette=0x4, flag=0x302, vramAddr=0x67, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x40, y=0x1d, speed=0x1, graphics=29, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {64, 34, -1},
		animIndex = 30,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 770,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc0',
	},

	-- maps[30].npcs[1] = {script=0x2a06f, palette=0x4, flag=0x303, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x5, isSlave=true, x=0x42, y=0x25, speed=0x2, graphics=29, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {66, 26, -1},
		animIndex = 30,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 771,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc1',
	},

	-- maps[30].npcs[2] = {script=0x2a25e, palette=0x4, flag=0x306, vramAddr=0x5e, masterNPC=0x02, masterOffset=0x5, isSlave=true, x=0x43, y=0x1b, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {67, 36, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 774,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc2',
	},

	-- maps[30].npcs[3] = {script=0x2a25e, palette=0x4, flag=0x388, vramAddr=0x5e, masterNPC=0x02, masterOffset=0x5, isSlave=true, x=0x37, y=0x23, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {55, 28, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 904,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc3',
	},

	-- maps[30].npcs[4] = {script=0x2a25e, palette=0x4, flag=0x307, vramAddr=0x5e, masterNPC=0x02, masterOffset=0x5, isSlave=true, x=0x44, y=0x1e, speed=0x2, graphics=96, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {68, 33, -1},
		animIndex = 97,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 775,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc4',
	},

	-- maps[30].npcs[5] = {script=0x2a06f, palette=0x4, flag=0x303, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x5, isSlave=true, x=0x6c, y=0x10, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {108, 47, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 771,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc5',
	},

	-- maps[30].npcs[6] = {script=0x2a06f, palette=0x1, flag=0x303, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x5, isSlave=true, x=0x6b, y=0x10, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {107, 47, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 771,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc6',
	},

	-- maps[30].npcs[7] = {script=0x2a06f, palette=0x1, flag=0x303, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x5, isSlave=true, x=0x6d, y=0x10, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {109, 47, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 771,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc7',
	},

	-- maps[30].npcs[8] = {script=0x2a06f, palette=0x1, flag=0x303, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x5, isSlave=true, x=0x69, y=0x11, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {105, 46, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 771,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc8',
	},

	-- maps[30].npcs[9] = {script=0x2a06f, palette=0x1, flag=0x303, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x5, isSlave=true, x=0x6f, y=0x11, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {111, 46, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 771,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc9',
	},

	-- maps[30].npcs[10] = {script=0x2a06f, palette=0x1, flag=0x303, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x5, isSlave=true, x=0x6e, y=0x1a, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {110, 37, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 771,
		ff6DirIndex = 3,
		ff6WalkSpeed = 3,
		npcID = 'map30_npc10',
	},

	-- maps[30].npcs[11] = {script=0x2d1eb, palette=0x4, flag=0x302, vramAddr=0x6b, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x6c, y=0x10, speed=0x1, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {108, 47, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 770,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc11',
	},

	-- maps[30].npcs[12] = {script=0x2d1e3, palette=0x3, flag=0x302, vramAddr=0x63, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x3f, y=0x1d, speed=0x1, graphics=17, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {63, 34, -1},
		animIndex = 18,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 770,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc12',
	},

	-- maps[30].npcs[13] = {script=0x2c253, palette=0x1, flag=0x315, vramAddr=0x53, masterNPC=0x02, masterOffset=0x6, isSlave=true, x=0x40, y=0x24, speed=0x1, graphics=1, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {64, 27, -1},
		animIndex = 2,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 789,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc13',
	},

	-- maps[30].npcs[14] = {script=0x2c25b, palette=0x0, flag=0x316, vramAddr=0x5b, masterNPC=0x02, masterOffset=0x6, isSlave=true, x=0x41, y=0x24, speed=0x1, graphics=6, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {65, 27, -1},
		animIndex = 7,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 790,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc14',
	},

	-- maps[30].npcs[15] = {script=0x2c263, palette=0x4, flag=0x31a, vramAddr=0x63, masterNPC=0x02, masterOffset=0x6, isSlave=true, x=0x42, y=0x24, speed=0x1, graphics=2, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {66, 27, -1},
		animIndex = 3,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 794,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc15',
	},

	-- maps[30].npcs[16] = {script=0x2c271, palette=0x0, flag=0x317, vramAddr=0x71, masterNPC=0x02, masterOffset=0x6, isSlave=true, x=0x40, y=0x25, speed=0x1, graphics=4, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {64, 26, -1},
		animIndex = 5,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 791,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc16',
	},

	-- maps[30].npcs[17] = {script=0x2c27f, palette=0x0, flag=0x318, vramAddr=0x7f, masterNPC=0x02, masterOffset=0x6, isSlave=true, x=0x41, y=0x25, speed=0x1, graphics=5, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {65, 26, -1},
		animIndex = 6,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 792,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc17',
	},

	-- maps[30].npcs[18] = {script=0x2c28d, palette=0x3, flag=0x319, vramAddr=0x0d, hflip=true, masterNPC=0x02, masterOffset=0x6, isSlave=true, x=0x42, y=0x25, speed=0x1, graphics=11, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {66, 26, -1},
		animIndex = 12,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 793,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc18',
	},

	-- maps[30].npcs[19] = {script=0x2d3ca, palette=0x5, flag=0x33d, vramAddr=0x4a, hflip=true, masterNPC=0x13, masterOffset=0x6, isSlave=true, x=0x4d, y=0x09, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {77, 54, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 829,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc19',
	},

	-- maps[30].npcs[20] = {script=0x2d3c6, palette=0x1, flag=0x33d, vramAddr=0x46, hflip=true, masterNPC=0x13, masterOffset=0x6, isSlave=true, x=0x51, y=0x0a, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {81, 53, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 829,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc20',
	},

	-- maps[30].npcs[21] = {script=0x05eb3, palette=0x4, flag=0x33e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4e, y=0x09, speed=0x2, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {78, 54, -1},
		animIndex = 57,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 830,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc21',
	},

	-- maps[30].npcs[22] = {script=0x272ba, palette=0x4, flag=0x34e, vramAddr=0x3a, hflip=true, masterNPC=0x12, masterOffset=0x3, isSlave=true, x=0x6a, y=0x10, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {106, 47, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 846,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc22',
	},

	-- maps[30].npcs[23] = {script=0x272be, palette=0x3, flag=0x34e, vramAddr=0x3e, hflip=true, masterNPC=0x12, masterOffset=0x3, isSlave=true, x=0x6c, y=0x10, speed=0x1, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {108, 47, -1},
		animIndex = 18,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 846,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc23',
	},

	-- maps[30].npcs[24] = {script=0x272c2, palette=0x4, flag=0x34e, vramAddr=0x42, hflip=true, masterNPC=0x12, masterOffset=0x3, isSlave=true, x=0x6e, y=0x10, speed=0x2, graphics=29, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {110, 47, -1},
		animIndex = 30,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 846,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map30_npc24',
	},

	-- maps[30].npcs[25] = {script=0x20b70, palette=0x0, flag=0x3ad, vramAddr=0x70, masterNPC=0x0b, masterOffset=0x0, isSlave=true, x=0x57, y=0x2d, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {87, 18, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 941,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map30_npc25',
	},

	-- maps[30].treasures[0] = {pos={x=55, y=30}, flag=2, item="Elixir"}
	{
		class = "Treasure",
		standPos = {55, 33, -1},
		treasureFlagIndex = 2,
		items = {'Elixir'},
	},

	-- maps[30].treasures[1] = {pos={x=77, y=9}, flag=3, empty=true}
	{
		class = "Treasure",
		standPos = {77, 54, -1},
		treasureFlagIndex = 3,
		treasureEmpty = true,
	},

	-- maps[30].treasures[2] = {pos={x=78, y=8}, flag=4, item="💍Hyper Wrist"}
	{
		class = "Treasure",
		standPos = {78, 55, -1},
		treasureFlagIndex = 4,
		items = {'💍Hyper Wrist'},
	},

	-- maps[30].treasures[3] = {pos={x=79, y=8}, flag=5, item="💍Sneak Ring"}
	{
		class = "Treasure",
		standPos = {79, 55, -1},
		treasureFlagIndex = 5,
		items = {'💍Sneak Ring'},
	},

	-- maps[30].treasures[4] = {pos={x=80, y=8}, flag=6, item="💍Wall Ring"}
	{
		class = "Treasure",
		standPos = {80, 55, -1},
		treasureFlagIndex = 6,
		items = {'💍Wall Ring'},
	},

	-- maps[30].treasures[5] = {pos={x=78, y=10}, flag=7, item="🔪ThiefKnife"}
	{
		class = "Treasure",
		standPos = {78, 53, -1},
		treasureFlagIndex = 7,
		items = {'🔪ThiefKnife'},
	},

	-- maps[30].treasures[6] = {pos={x=79, y=10}, flag=8, item="💍Earrings"}
	{
		class = "Treasure",
		standPos = {79, 53, -1},
		treasureFlagIndex = 8,
		items = {'💍Earrings'},
	},

	-- maps[30].treasures[7] = {pos={x=80, y=12}, flag=9, GP=5000}
	{
		class = "Treasure",
		standPos = {80, 51, -1},
		treasureFlagIndex = 9,
		gold = 5000,
	},

	-- maps[30].treasures[8] = {pos={x=105, y=14}, flag=10, item="Elixir"}
	{
		class = "Treasure",
		standPos = {105, 49, -1},
		treasureFlagIndex = 10,
		items = {'Elixir'},
	},

	-- maps[30].touchTriggers[0] = {pos={x=66, y=35}, script={lo=46074, hi=2}}
	{
		class = "TouchTrigger",
		pos = {66, 28, 0},
		size = {1, 1, 1},
		touchID = 'map30_touch0',
	},

	-- maps[30].touchTriggers[1] = {pos={x=79, y=17}, script={lo=54222, hi=2}}
	{
		class = "TouchTrigger",
		pos = {79, 46, 0},
		size = {1, 1, 1},
		touchID = 'map30_touch1',
	},

	-- maps[30].touchTriggers[2] = {pos={x=110, y=26}, script={lo=14604, hi=2}}
	{
		class = "TouchTrigger",
		pos = {110, 37, 0},
		size = {1, 1, 1},
		touchID = 'map30_touch2',
	},

	-- maps[30].touchTriggers[3] = {pos={x=55, y=35}, script={lo=14617, hi=2}}
	{
		class = "TouchTrigger",
		pos = {55, 28, 0},
		size = {1, 1, 1},
		touchID = 'map30_touch3',
	},

	-- maps[30].touchTriggers[4] = {pos={x=67, y=26}, script={lo=14630, hi=2}}
	{
		class = "TouchTrigger",
		pos = {67, 37, 0},
		size = {1, 1, 1},
		touchID = 'map30_touch4',
	},

	-- maps[30].touchTriggers[5] = {pos={x=79, y=18}, script={lo=14643, hi=2}}
	{
		class = "TouchTrigger",
		pos = {79, 45, 0},
		size = {1, 1, 1},
		touchID = 'map30_touch5',
	},

	-- maps[30].touchTriggers[6] = {pos={x=80, y=36}, script={lo=14669, hi=2}}
	{
		class = "TouchTrigger",
		pos = {80, 27, 0},
		size = {1, 1, 1},
		touchID = 'map30_touch6',
	},

	-- maps[30].doors[0] = {pos={x=55, y=35}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=49, y=14}}
	{
		class = "Door",
		pos = {55, 28, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {49, 14},
			dir = 2,
		},
	},

	-- maps[30].doors[1] = {pos={x=67, y=26}, mapIndex=20, destFacingDir=0, unknown_3_6=0, dest={x=53, y=8}}
	{
		class = "Door",
		pos = {67, 37, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {53, 8},
			dir = 0,
		},
	},

	-- maps[30].doors[2] = {pos={x=110, y=26}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=18, y=24}}
	{
		class = "Door",
		pos = {110, 37, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {18, 24},
			dir = 2,
		},
	},

	-- maps[30].doors[3] = {pos={x=80, y=36}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=32, y=18}}
	{
		class = "Door",
		pos = {80, 27, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {32, 18},
			dir = 2,
		},
	},

	-- maps[30].doors[4] = {pos={x=79, y=18}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=52, y=39}}
	{
		class = "Door",
		pos = {79, 45, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {52, 39},
			dir = 2,
		},
	},
}
