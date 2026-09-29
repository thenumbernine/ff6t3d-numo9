-- generated with ff6t3d/scripts/build-stages.lua


-- map 9
return {
	{
		class = "World",
		name = "generated maps #9",
		originalIndex = 9,
		size = {16, 16},
		palette = 48,
		paletteOffset = 128,
	},

	-- maps[9].npcs[0] = {script=0x084ab, palette=0x1, flag=0x029, vramAddr=0x2b, hflip=true, masterNPC=0x04, masterOffset=0x4, x=0x05, y=0x08, speed=0x2, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {5, 7, -1},
		animIndex = 2,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 41,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map9_npc0',
	},

	-- maps[9].npcs[1] = {script=0x10a1c, palette=0x0, flag=0x02a, vramAddr=0x1c, masterNPC=0x0a, masterOffset=0x0, masterOffsetAxis=true, x=0x0b, y=0x08, speed=0x3, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 7, -1},
		animIndex = 6,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 42,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map9_npc1',
	},

	-- maps[9].npcs[2] = {script=0x1094e, palette=0x3, flag=0x02b, vramAddr=0x4e, masterNPC=0x09, masterOffset=0x0, masterOffsetAxis=true, x=0x08, y=0x0a, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 5, -1},
		animIndex = 18,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 43,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map9_npc2',
	},

	-- maps[9].npcs[3] = {script=0x1094e, palette=0x2, flag=0x02c, vramAddr=0x4e, masterNPC=0x09, masterOffset=0x0, masterOffsetAxis=true, x=0x07, y=0x0b, speed=0x3, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 4, -1},
		animIndex = 1,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 44,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map9_npc3',
	},

	-- maps[9].npcs[4] = {script=0x1094e, palette=0x0, flag=0x02d, vramAddr=0x4e, masterNPC=0x09, masterOffset=0x0, masterOffsetAxis=true, x=0x09, y=0x0b, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {9, 4, -1},
		animIndex = 5,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 45,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map9_npc4',
	},

	-- maps[9].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x06, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {8, 9, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map9_npc5',
	},

	-- maps[9].touchTriggers[0] = {pos={x=8, y=6}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 9, 0},
		size = {1, 1, 1},
		touchID = 'map9_touch0',
	},
}
