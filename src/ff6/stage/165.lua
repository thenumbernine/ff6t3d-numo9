-- generated with ff6t3d/scripts/build-stages.lua


-- map 165
return {
	{
		class = "World",
		name = "generated maps #165",
		originalIndex = 165,
		size = {64, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[165].npcs[0] = {script=0x2675d, palette=0x1, flag=0x353, vramAddr=0x5d, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x0f, y=0x2f, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 16, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 851,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map165_npc0',
	},

	-- maps[165].npcs[1] = {script=0x26878, palette=0x1, flag=0x353, vramAddr=0x78, masterNPC=0x08, masterOffset=0x3, isSlave=true, x=0x0f, y=0x0e, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 49, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 851,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map165_npc1',
	},

	-- maps[165].npcs[2] = {script=0x26768, palette=0x3, flag=0x354, vramAddr=0x68, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x0a, y=0x0b, speed=0x0, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {10, 52, -1},
		animIndex = 90,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 852,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map165_npc2',
	},

	-- maps[165].npcs[3] = {script=0x2707f, palette=0x4, flag=0x374, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x0c, y=0x19, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 38, -1},
		animIndex = 26,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 884,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map165_npc3',
	},

	-- maps[165].npcs[4] = {script=0x24b47, palette=0x1, flag=0x374, vramAddr=0x47, masterNPC=0x0b, masterOffset=0x2, isSlave=true, x=0x0e, y=0x10, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 47, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 884,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map165_npc4',
	},

	-- maps[165].touchTriggers[0] = {pos={x=11, y=26}, script={lo=20658, hi=2}}
	{
		class = "TouchTrigger",
		pos = {11, 37, 0},
		size = {1, 1, 1},
		touchID = 'map165_touch0',
	},

	-- maps[165].touchTriggers[1] = {pos={x=11, y=24}, script={lo=19212, hi=2}}
	{
		class = "TouchTrigger",
		pos = {11, 39, 0},
		size = {1, 1, 1},
		touchID = 'map165_touch1',
	},

	-- maps[165].touchTriggers[2] = {pos={x=7, y=17}, script={lo=19241, hi=2}}
	{
		class = "TouchTrigger",
		pos = {7, 46, 0},
		size = {1, 1, 1},
		touchID = 'map165_touch2',
	},

	-- maps[165].doors[0] = {pos={x=18, y=39}, mapIndex=163, destFacingDir=1, unknown_3_6=0, dest={x=44, y=21}}
	{
		class = "Door",
		pos = {18, 24, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 163,
			pos = {44, 21},
			dir = 1,
		},
	},

	-- maps[165].doors[1] = {pos={x=10, y=43}, mapIndex=154, destFacingDir=0, unknown_3_6=0, dest={x=52, y=58}}
	{
		class = "Door",
		pos = {10, 20, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 154,
			pos = {52, 58},
			dir = 0,
		},
	},
}
