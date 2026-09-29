-- generated with ff6t3d/scripts/build-stages.lua


-- map 405
return {
	{
		class = "World",
		name = "generated maps #405",
		originalIndex = 405,
		size = {32, 32},
		palette = 43,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 194,
	},

	-- maps[405].npcs[0] = {script=0x170c7, palette=0x5, flag=0x25d, vramAddr=0x47, hflip=true, masterNPC=0x10, masterOffset=0x3, masterOffsetAxis=true, x=0x17, y=0x11, speed=0x2, graphics=101, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {23, 14, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 605,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map405_npc0',
	},

	-- maps[405].npcs[1] = {script=0x05eb3, palette=0x7, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x12, speed=0x0, graphics=84, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
	{
		class = "NPC",
		standPos = {23, 13, -1},
		animIndex = 85,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 759,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map405_npc1',
	},

	-- maps[405].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x05, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {7, 26, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map405_npc2',
	},

	-- maps[405].npcs[3] = {script=0x171d2, palette=0x0, flag=0x25e, vramAddr=0x52, hflip=true, masterNPC=0x11, masterOffset=0x3, masterOffsetAxis=true, x=0x17, y=0x05, speed=0x1, graphics=61, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {23, 26, -1},
		animIndex = 62,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 606,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map405_npc3',
	},

	-- maps[405].npcs[4] = {script=0x05eb3, palette=0x3, flag=0x25f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x06, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {23, 25, -1},
		animIndex = 8,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 607,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map405_npc4',
	},

	-- maps[405].touchTriggers[0] = {pos={x=23, y=19}, script={lo=28871, hi=1}}
	{
		class = "TouchTrigger",
		pos = {23, 12, 0},
		size = {1, 1, 1},
		touchID = 'map405_touch0',
	},

	-- maps[405].touchTriggers[1] = {pos={x=8, y=9}, script={lo=28347, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 22, 0},
		size = {1, 1, 1},
		touchID = 'map405_touch1',
	},

	-- maps[405].touchTriggers[2] = {pos={x=7, y=15}, script={lo=28358, hi=1}}
	{
		class = "TouchTrigger",
		pos = {7, 16, 0},
		size = {1, 1, 1},
		touchID = 'map405_touch2',
	},

	-- maps[405].touchTriggers[3] = {pos={x=23, y=22}, script={lo=28375, hi=1}}
	{
		class = "TouchTrigger",
		pos = {23, 9, 0},
		size = {1, 1, 1},
		touchID = 'map405_touch3',
	},

	-- maps[405].touchTriggers[4] = {pos={x=7, y=5}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {7, 26, 0},
		size = {1, 1, 1},
		touchID = 'map405_touch4',
	},

	-- maps[405].touchTriggers[5] = {pos={x=23, y=7}, script={lo=29116, hi=1}}
	{
		class = "TouchTrigger",
		pos = {23, 24, 0},
		size = {1, 1, 1},
		touchID = 'map405_touch5',
	},

	-- maps[405].touchTriggers[6] = {pos={x=7, y=24}, script={lo=28235, hi=1}}
	{
		class = "TouchTrigger",
		pos = {7, 7, 0},
		size = {1, 1, 1},
		touchID = 'map405_touch6',
	},
}
