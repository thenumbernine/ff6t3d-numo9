-- generated with ff6t3d/scripts/build-stages.lua


-- map 398
return {
	{
		class = "World",
		name = "generated maps #398",
		originalIndex = 398,
		size = {16, 16},
		palette = 56,
		paletteOffset = 0,
	},

	-- maps[398].npcs[0] = {script=0x0536b, palette=0x4, flag=0x071, vramAddr=0x6b, masterNPC=0x13, masterOffset=0x2, x=0x08, y=0x08, speed=0x1, graphics=40, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 7, -1},
		animIndex = 41,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 113,
		ff6DirIndex = 0,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map398_npc0',
	},

	-- maps[398].npcs[1] = {script=0x05762, palette=0x4, flag=0x069, vramAddr=0x62, masterNPC=0x17, masterOffset=0x2, x=0x0c, y=0x0b, speed=0x2, graphics=58, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 4, -1},
		animIndex = 59,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 105,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 2,
		npcID = 'map398_npc1',
	},

	-- maps[398].npcs[2] = {script=0x05769, palette=0x4, flag=0x06a, vramAddr=0x69, masterNPC=0x17, masterOffset=0x2, x=0x0a, y=0x0d, speed=0x1, graphics=58, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {10, 2, -1},
		animIndex = 59,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 106,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map398_npc2',
	},

	-- maps[398].npcs[3] = {script=0x05770, palette=0x4, flag=0x06b, vramAddr=0x70, masterNPC=0x17, masterOffset=0x2, x=0x0d, y=0x0d, speed=0x1, graphics=58, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {13, 2, -1},
		animIndex = 59,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 107,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map398_npc3',
	},

	-- maps[398].npcs[4] = {script=0x05777, palette=0x4, flag=0x06c, vramAddr=0x77, masterNPC=0x17, masterOffset=0x2, x=0x0e, y=0x0b, speed=0x0, graphics=58, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 4, -1},
		animIndex = 59,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 108,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map398_npc4',
	},

	-- maps[398].npcs[5] = {script=0x055e9, palette=0x2, flag=0x09b, vramAddr=0x69, hflip=true, masterNPC=0x15, masterOffset=0x2, x=0x0d, y=0x06, speed=0x0, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {13, 9, -1},
		animIndex = 92,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 155,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map398_npc5',
	},

	-- maps[398].bigdoors[0] = {pos={x=0, y=1}, length=0x07, mapIndex=0x18c, destFacingDir=0x0, unknown_3_6=0x0, dest={x=8, y=12}}
	{
		class = "Door",
		pos = {0, 14, 0},
		size = {8, 1, 1},
		doorInfo = {
			mapIndex = 396,
			pos = {8, 12},
			dir = 0,
		},
	},
}
