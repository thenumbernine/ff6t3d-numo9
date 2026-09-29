-- generated with ff6t3d/scripts/build-stages.lua


-- map 247 - CAFE
return {
	{
		class = "World",
		name = "generated maps #247",
		originalName = "CAFE",
		originalIndex = 247,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
		allowWarp = true,
	},

	-- maps[247].npcs[0] = {script=0x295f3, palette=0x1, flag=0x32b, vramAddr=0x73, hflip=true, masterNPC=0x15, masterOffset=0x4, isSlave=true, x=0x33, y=0x0d, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {51, 50, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 811,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map247_npc0',
	},

	-- maps[247].npcs[1] = {script=0x295ff, palette=0x0, flag=0x32b, vramAddr=0x7f, hflip=true, masterNPC=0x15, masterOffset=0x4, isSlave=true, x=0x2b, y=0x0e, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {43, 49, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 811,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map247_npc1',
	},

	-- maps[247].npcs[2] = {script=0x295f7, palette=0x1, flag=0x32b, vramAddr=0x77, hflip=true, masterNPC=0x15, masterOffset=0x4, isSlave=true, x=0x2d, y=0x0b, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {45, 52, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 811,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map247_npc2',
	},

	-- maps[247].npcs[3] = {script=0x295fb, palette=0x1, flag=0x32b, vramAddr=0x7b, hflip=true, masterNPC=0x15, masterOffset=0x4, isSlave=true, x=0x30, y=0x0a, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {48, 53, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 811,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map247_npc3',
	},

	-- maps[247].npcs[4] = {script=0x2929f, palette=0x3, flag=0x337, vramAddr=0x1f, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x29, y=0x0d, speed=0x1, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {41, 50, -1},
		animIndex = 12,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 823,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map247_npc4',
	},

	-- maps[247].npcs[5] = {script=0x292a8, palette=0x5, flag=0x338, vramAddr=0x28, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x2d, y=0x0d, speed=0x1, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {45, 50, -1},
		animIndex = 11,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 824,
		ff6DirIndex = 0,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map247_npc5',
	},

	-- maps[247].touchTriggers[0] = {pos={x=47, y=20}, script={lo=37701, hi=2}}
	{
		class = "TouchTrigger",
		pos = {47, 43, 0},
		size = {1, 1, 1},
		touchID = 'map247_touch0',
	},
}
