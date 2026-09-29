-- generated with ff6t3d/scripts/build-stages.lua


-- map 301 - BASEMENT 2
return {
	{
		class = "World",
		name = "generated maps #301",
		originalName = "BASEMENT 2",
		originalIndex = 301,
		size = {32, 32},
		palette = 64,
		paletteOffset = 0,
		wavyLayer3 = true,
	},

	-- maps[301].npcs[0] = {script=0x05eb3, palette=0x2, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x05, speed=0x3, graphics=60, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {20, 26, -1},
		animIndex = 61,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 255,
		ff6DirIndex = 3,
		ff6WalkSpeed = 3,
		npcID = 'map301_npc0',
	},

	-- maps[301].npcs[1] = {script=0x05eb3, palette=0x4, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x05, speed=0x3, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {18, 26, -1},
		animIndex = 10,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 255,
		ff6DirIndex = 1,
		ff6WalkSpeed = 3,
		npcID = 'map301_npc1',
	},

	-- maps[301].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x13, speed=0x3, graphics=60, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 12, -1},
		animIndex = 61,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map301_npc2',
	},

	-- maps[301].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x11, speed=0x3, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 14, -1},
		animIndex = 10,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map301_npc3',
	},

	-- maps[301].npcs[4] = {script=0x043d9, palette=0x4, flag=0x000, vramAddr=0x59, hflip=true, masterNPC=0x03, masterOffset=0x2, x=0x1c, y=0x06, speed=0x2, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {28, 25, -1},
		animIndex = 10,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 0,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map301_npc4',
	},

	-- maps[301].touchTriggers[0] = {pos={x=17, y=16}, script={lo=17594, hi=0}}
	{
		class = "TouchTrigger",
		pos = {17, 15, 0},
		size = {1, 1, 1},
		touchID = 'map301_touch0',
	},
}
