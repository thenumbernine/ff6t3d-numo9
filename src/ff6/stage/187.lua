-- generated with ff6t3d/scripts/build-stages.lua


-- map 187
return {
	{
		class = "World",
		name = "generated maps #187",
		originalIndex = 187,
		size = {32, 32},
		palette = 43,
		paletteOffset = 0,
		wavyLayer3 = true,
	},

	-- maps[187].npcs[0] = {script=0x08cbb, palette=0x1, flag=0x000, vramAddr=0x3b, hflip=true, masterNPC=0x0c, masterOffset=0x4, x=0x11, y=0x0f, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {17, 16, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map187_npc0',
	},

	-- maps[187].npcs[1] = {script=0x0927e, palette=0x3, flag=0x077, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0f, y=0x0f, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 16, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 119,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map187_npc1',
	},

	-- maps[187].npcs[2] = {script=0x0927e, palette=0x3, flag=0x077, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0f, y=0x10, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 15, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 119,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map187_npc2',
	},

	-- maps[187].npcs[3] = {script=0x0927e, palette=0x3, flag=0x077, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0f, y=0x11, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 14, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 119,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map187_npc3',
	},

	-- maps[187].npcs[4] = {script=0x0927e, palette=0x3, flag=0x077, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0f, y=0x12, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 13, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 119,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map187_npc4',
	},

	-- maps[187].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x078, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x10, speed=0x1, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {17, 15, -1},
		animIndex = 5,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 120,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map187_npc5',
	},

	-- maps[187].touchTriggers[0] = {pos={x=17, y=4}, script={lo=37506, hi=0}}
	{
		class = "TouchTrigger",
		pos = {17, 27, 0},
		size = {1, 1, 1},
		touchID = 'map187_touch0',
	},

	-- maps[187].bigdoors[0] = {pos={x=16, y=1}, length=0x02, mapIndex=0x0a9, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=14, y=61}}
	{
		class = "Door",
		pos = {16, 30, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 169,
			pos = {14, 61},
			dir = 0,
			showDestName = true,
		},
	},
}
