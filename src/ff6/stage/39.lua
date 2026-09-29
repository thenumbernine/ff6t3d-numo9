-- generated with ff6t3d/scripts/build-stages.lua


-- map 39
return {
	{
		class = "World",
		name = "generated maps #39",
		originalIndex = 39,
		size = {64, 64},
		palette = 47,
		paletteOffset = 0,
	},

	-- maps[39].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map39_npc0',
	},

	-- maps[39].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map39_npc1',
	},

	-- maps[39].npcs[2] = {script=0x05eb3, palette=0x4, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 52,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map39_npc2',
	},

	-- maps[39].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 52,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map39_npc3',
	},

	-- maps[39].touchTriggers[0] = {pos={x=31, y=22}, script={lo=40370, hi=2}}
	{
		class = "TouchTrigger",
		pos = {31, 41, 0},
		size = {1, 1, 1},
		touchID = 'map39_touch0',
	},

	-- maps[39].touchTriggers[1] = {pos={x=32, y=22}, script={lo=40343, hi=2}}
	{
		class = "TouchTrigger",
		pos = {32, 41, 0},
		size = {1, 1, 1},
		touchID = 'map39_touch1',
	},

	-- maps[39].touchTriggers[2] = {pos={x=30, y=22}, script={lo=40359, hi=2}}
	{
		class = "TouchTrigger",
		pos = {30, 41, 0},
		size = {1, 1, 1},
		touchID = 'map39_touch2',
	},

	-- maps[39].touchTriggers[3] = {pos={x=30, y=37}, script={lo=40205, hi=2}}
	{
		class = "TouchTrigger",
		pos = {30, 26, 0},
		size = {1, 1, 1},
		touchID = 'map39_touch3',
	},

	-- maps[39].bigdoors[0] = {pos={x=30, y=20}, length=0x02, mapIndex=0x029, destFacingDir=0x0, unknown_3_6=0x0, dest={x=38, y=33}}
	{
		class = "Door",
		pos = {30, 43, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 41,
			pos = {38, 33},
			dir = 0,
		},
	},

	-- maps[39].bigdoors[1] = {pos={x=23, y=53}, length=0x06, mapIndex=0x013, destFacingDir=0x2, unknown_3_6=0x0, dest={x=38, y=2}}
	{
		class = "Door",
		pos = {23, 10, 0},
		size = {7, 1, 1},
		doorInfo = {
			mapIndex = 19,
			pos = {38, 2},
			dir = 2,
		},
	},
}
