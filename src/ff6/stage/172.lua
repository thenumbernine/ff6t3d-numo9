-- generated with ff6t3d/scripts/build-stages.lua


-- map 172 - CAFE
return {
	{
		class = "World",
		name = "generated maps #172",
		originalName = "CAFE",
		originalIndex = 172,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[172].npcs[0] = {script=0x08ff7, palette=0x1, flag=0x000, vramAddr=0x77, hflip=true, masterNPC=0x0f, masterOffset=0x4, x=0x1d, y=0x1e, speed=0x0, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {29, 33, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map172_npc0',
	},

	-- maps[172].npcs[1] = {script=0x09005, palette=0x3, flag=0x073, vramAddr=0x05, masterNPC=0x10, masterOffset=0x4, x=0x1d, y=0x22, speed=0x0, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
	{
		class = "NPC",
		standPos = {29, 29, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 115,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map172_npc1',
	},

	-- maps[172].npcs[2] = {script=0x09009, palette=0x2, flag=0x000, vramAddr=0x09, masterNPC=0x10, masterOffset=0x4, x=0x1b, y=0x1f, speed=0x2, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {27, 32, -1},
		animIndex = 34,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 0,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map172_npc2',
	},

	-- maps[172].npcs[3] = {script=0x09189, palette=0x3, flag=0x074, vramAddr=0x09, hflip=true, masterNPC=0x11, masterOffset=0x4, x=0x1a, y=0x20, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {26, 31, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 116,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map172_npc3',
	},

	-- maps[172].npcs[4] = {script=0x09193, palette=0x3, flag=0x074, vramAddr=0x13, hflip=true, masterNPC=0x11, masterOffset=0x4, x=0x1b, y=0x20, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {27, 31, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 116,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map172_npc4',
	},

	-- maps[172].npcs[5] = {script=0x0919d, palette=0x3, flag=0x074, vramAddr=0x1d, hflip=true, masterNPC=0x11, masterOffset=0x4, x=0x1b, y=0x22, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {27, 29, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 116,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map172_npc5',
	},

	-- maps[172].npcs[6] = {script=0x091a7, palette=0x3, flag=0x074, vramAddr=0x27, hflip=true, masterNPC=0x11, masterOffset=0x4, x=0x17, y=0x23, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {23, 28, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 116,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map172_npc6',
	},

	-- maps[172].doors[0] = {pos={x=26, y=38}, mapIndex=169, destFacingDir=2, unknown_3_6=0, dest={x=16, y=56}}
	{
		class = "Door",
		pos = {26, 25, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 169,
			pos = {16, 56},
			dir = 2,
		},
	},
}
