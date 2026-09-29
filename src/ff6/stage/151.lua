-- generated with ff6t3d/scripts/build-stages.lua


-- map 151
return {
	{
		class = "World",
		name = "generated maps #151",
		originalIndex = 151,
		size = {32, 16},
		palette = 48,
		paletteOffset = 128,
		randomBattleIndex = 72,
	},

	-- maps[151].npcs[0] = {script=0x1b90a, palette=0x4, flag=0x207, vramAddr=0x0a, masterNPC=0x19, masterOffset=0x5, masterOffsetAxis=true, x=0x0e, y=0x08, speed=0x1, graphics=53, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 7, -1},
		animIndex = 54,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 519,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map151_npc0',
	},

	-- maps[151].npcs[1] = {script=0x1ab14, palette=0x0, flag=0x206, vramAddr=0x14, masterNPC=0x0b, masterOffset=0x5, masterOffsetAxis=true, x=0x08, y=0x0a, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 5, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 518,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map151_npc1',
	},

	-- maps[151].npcs[2] = {script=0x1ad1a, palette=0x0, flag=0x206, vramAddr=0x1a, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x16, y=0x09, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {22, 6, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 518,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map151_npc2',
	},

	-- maps[151].npcs[3] = {script=0x1ad21, palette=0x0, flag=0x207, vramAddr=0x21, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x08, y=0x0a, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 5, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 519,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map151_npc3',
	},

	-- maps[151].npcs[4] = {script=0x1ad28, palette=0x0, flag=0x207, vramAddr=0x28, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x0e, y=0x07, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 8, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 519,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map151_npc4',
	},

	-- maps[151].npcs[5] = {script=0x1ad2f, palette=0x0, flag=0x206, vramAddr=0x2f, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x10, y=0x0b, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {16, 4, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 518,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map151_npc5',
	},

	-- maps[151].touchTriggers[0] = {pos={x=26, y=8}, script={lo=42929, hi=1}}
	{
		class = "TouchTrigger",
		pos = {26, 7, 0},
		size = {1, 1, 1},
		touchID = 'map151_touch0',
	},

	-- maps[151].touchTriggers[1] = {pos={x=26, y=9}, script={lo=42929, hi=1}}
	{
		class = "TouchTrigger",
		pos = {26, 6, 0},
		size = {1, 1, 1},
		touchID = 'map151_touch1',
	},

	-- maps[151].touchTriggers[2] = {pos={x=1, y=8}, script={lo=42950, hi=1}}
	{
		class = "TouchTrigger",
		pos = {1, 7, 0},
		size = {1, 1, 1},
		touchID = 'map151_touch2',
	},

	-- maps[151].touchTriggers[3] = {pos={x=1, y=9}, script={lo=42950, hi=1}}
	{
		class = "TouchTrigger",
		pos = {1, 6, 0},
		size = {1, 1, 1},
		touchID = 'map151_touch3',
	},

	-- maps[151].touchTriggers[4] = {pos={x=19, y=7}, script={lo=42685, hi=1}}
	{
		class = "TouchTrigger",
		pos = {19, 8, 0},
		size = {1, 1, 1},
		touchID = 'map151_touch4',
	},

	-- maps[151].touchTriggers[5] = {pos={x=9, y=7}, script={lo=42698, hi=1}}
	{
		class = "TouchTrigger",
		pos = {9, 8, 0},
		size = {1, 1, 1},
		touchID = 'map151_touch5',
	},
}
