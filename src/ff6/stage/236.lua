-- generated with ff6t3d/scripts/build-stages.lua


-- map 236
return {
	{
		class = "World",
		name = "generated maps #236",
		originalIndex = 236,
		size = {16, 32},
		palette = 41,
		paletteOffset = 0,
	},

	-- maps[236].npcs[0] = {script=0x0bf27, palette=0x3, flag=0x0ff, vramAddr=0x27, masterNPC=0x1f, masterOffset=0x5, x=0x0c, y=0x13, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {12, 12, -1},
		animIndex = 89,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map236_npc0',
	},

	-- maps[236].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x00, speed=0x3, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {8, 31, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map236_npc1',
	},

	-- maps[236].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x0f, speed=0x2, graphics=34, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {13, 16, -1},
		animIndex = 35,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 255,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map236_npc2',
	},

	-- maps[236].npcs[3] = {script=0x0bd35, palette=0x4, flag=0x000, vramAddr=0x35, masterNPC=0x1d, masterOffset=0x5, x=0x0c, y=0x0e, speed=0x1, graphics=28, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 17, -1},
		animIndex = 29,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map236_npc3',
	},

	-- maps[236].touchTriggers[0] = {pos={x=8, y=9}, script={lo=48749, hi=0}}
	{
		class = "TouchTrigger",
		pos = {8, 22, 0},
		size = {1, 1, 1},
		touchID = 'map236_touch0',
	},
}
