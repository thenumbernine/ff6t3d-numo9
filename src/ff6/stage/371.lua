-- generated with ff6t3d/scripts/build-stages.lua


-- map 371
return {
	{
		class = "World",
		name = "generated maps #371",
		originalIndex = 371,
		size = {64, 64},
		palette = 45,
		paletteOffset = 128,
	},

	-- maps[371].npcs[0] = {script=0x05eb3, palette=0x5, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0e, speed=0x2, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 49, -1},
		animIndex = 32,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 545,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map371_npc0',
	},

	-- maps[371].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x13, y=0x0e, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {19, 49, -1},
		animIndex = 9,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 545,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map371_npc1',
	},

	-- maps[371].npcs[2] = {script=0x05eb3, palette=0x3, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0f, speed=0x2, graphics=87, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {15, 48, -1},
		animIndex = 88,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 513,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map371_npc2',
	},

	-- maps[371].npcs[3] = {script=0x1f29a, palette=0x3, flag=0x201, vramAddr=0x1a, hflip=true, masterNPC=0x12, masterOffset=0x7, masterOffsetAxis=true, x=0x10, y=0x10, speed=0x2, graphics=87, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {16, 47, -1},
		animIndex = 88,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 513,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map371_npc3',
	},

	-- maps[371].npcs[4] = {script=0x1f296, palette=0x3, flag=0x201, vramAddr=0x16, hflip=true, masterNPC=0x12, masterOffset=0x7, masterOffsetAxis=true, x=0x0e, y=0x10, speed=0x2, graphics=87, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {14, 47, -1},
		animIndex = 88,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 513,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map371_npc4',
	},

	-- maps[371].npcs[5] = {script=0x1f29e, palette=0x5, flag=0x201, vramAddr=0x1e, hflip=true, masterNPC=0x12, masterOffset=0x7, masterOffsetAxis=true, x=0x0f, y=0x0f, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {15, 48, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 513,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map371_npc5',
	},

	-- maps[371].touchTriggers[0] = {pos={x=15, y=22}, script={lo=61349, hi=1}}
	{
		class = "TouchTrigger",
		pos = {15, 41, 0},
		size = {1, 1, 1},
		touchID = 'map371_touch0',
	},

	-- maps[371].touchTriggers[1] = {pos={x=15, y=20}, script={lo=61800, hi=1}}
	{
		class = "TouchTrigger",
		pos = {15, 43, 0},
		size = {1, 1, 1},
		touchID = 'map371_touch1',
	},

	-- maps[371].doors[0] = {pos={x=10, y=9}, mapIndex=375, destFacingDir=1, unknown_3_6=0, dest={x=3, y=45}}
	{
		class = "Door",
		pos = {10, 54, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {3, 45},
			dir = 1,
		},
	},

	-- maps[371].doors[1] = {pos={x=19, y=14}, mapIndex=375, destFacingDir=0, unknown_3_6=0, dest={x=53, y=61}}
	{
		class = "Door",
		pos = {19, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {53, 61},
			dir = 0,
		},
	},
}
