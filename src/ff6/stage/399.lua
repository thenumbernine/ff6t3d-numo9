-- generated with ff6t3d/scripts/build-stages.lua


-- map 399
return {
	{
		class = "World",
		name = "generated maps #399",
		originalIndex = 399,
		size = {16, 32},
		palette = 63,
		paletteOffset = 0,
	},

	-- maps[399].npcs[0] = {script=0x054ba, palette=0x4, flag=0x070, vramAddr=0x3a, hflip=true, masterNPC=0x14, masterOffset=0x2, x=0x0a, y=0x09, speed=0x2, graphics=40, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {10, 22, -1},
		animIndex = 41,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 112,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map399_npc0',
	},

	-- maps[399].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x0b, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {5, 20, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map399_npc1',
	},

	-- maps[399].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x0b, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {5, 20, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map399_npc2',
	},

	-- maps[399].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0d, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {4, 18, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map399_npc3',
	},

	-- maps[399].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0d, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {4, 18, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map399_npc4',
	},

	-- maps[399].touchTriggers[0] = {pos={x=5, y=31}, script={lo=22009, hi=0}}
	{
		class = "TouchTrigger",
		pos = {5, 0, 0},
		size = {1, 1, 1},
		touchID = 'map399_touch0',
	},

	-- maps[399].touchTriggers[1] = {pos={x=6, y=31}, script={lo=22009, hi=0}}
	{
		class = "TouchTrigger",
		pos = {6, 0, 0},
		size = {1, 1, 1},
		touchID = 'map399_touch1',
	},

	-- maps[399].touchTriggers[2] = {pos={x=7, y=31}, script={lo=22009, hi=0}}
	{
		class = "TouchTrigger",
		pos = {7, 0, 0},
		size = {1, 1, 1},
		touchID = 'map399_touch2',
	},

	-- maps[399].bigdoors[0] = {pos={x=4, y=31}, length=0x0c, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=73, y=231}}
	{
		class = "Door",
		pos = {4, 0, 0},
		size = {13, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {73, 231},
			dir = 2,
		},
	},
}
