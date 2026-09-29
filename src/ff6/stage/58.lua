-- generated with ff6t3d/scripts/build-stages.lua


-- map 58
return {
	{
		class = "World",
		name = "generated maps #58",
		originalIndex = 58,
		size = {128, 64},
		palette = 44,
		paletteOffset = 0,
	},

	-- maps[58].npcs[0] = {script=0x06623, palette=0x0, flag=0x008, vramAddr=0x23, masterNPC=0x06, masterOffset=0x3, x=0x65, y=0x2a, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {101, 21, -1},
		animIndex = 5,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 8,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map58_npc0',
	},

	-- maps[58].npcs[1] = {script=0x06601, palette=0x2, flag=0x009, vramAddr=0x01, masterNPC=0x06, masterOffset=0x3, x=0x62, y=0x2f, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {98, 16, -1},
		animIndex = 60,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 9,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map58_npc1',
	},

	-- maps[58].npcs[2] = {script=0x06601, palette=0x2, flag=0x009, vramAddr=0x01, masterNPC=0x06, masterOffset=0x3, x=0x6a, y=0x2f, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {106, 16, -1},
		animIndex = 60,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 9,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map58_npc2',
	},

	-- maps[58].npcs[3] = {script=0x05eb3, palette=0x2, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x66, y=0x34, speed=0x3, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {102, 11, -1},
		animIndex = 60,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map58_npc3',
	},

	-- maps[58].npcs[4] = {script=0x067e6, palette=0x2, flag=0x0ff, vramAddr=0x66, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x66, y=0x35, speed=0x1, graphics=34, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {102, 10, -1},
		animIndex = 35,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 255,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map58_npc4',
	},

	-- maps[58].npcs[5] = {script=0x067e6, palette=0x0, flag=0x0ff, vramAddr=0x66, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x67, y=0x38, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {103, 7, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map58_npc5',
	},

	-- maps[58].bigdoors[0] = {pos={x=101, y=56}, length=0x02, mapIndex=0x03b, destFacingDir=0x2, unknown_3_6=0x0, dest={x=27, y=15}}
	{
		class = "Door",
		pos = {101, 7, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 59,
			pos = {27, 15},
			dir = 2,
		},
	},
}
