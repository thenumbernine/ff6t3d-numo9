-- generated with ff6t3d/scripts/build-stages.lua


-- map 19 - NARSHE
return {
	{
		class = "World",
		name = "generated maps #19",
		originalName = "NARSHE",
		originalIndex = 19,
		size = {64, 64},
		palette = 47,
		paletteOffset = 0,
	},

	-- maps[19].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map19_npc0',
	},

	-- maps[19].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map19_npc1',
	},

	-- maps[19].npcs[2] = {script=0x05eb3, palette=0x4, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 26,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map19_npc2',
	},

	-- maps[19].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 26,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map19_npc3',
	},

	-- maps[19].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map19_npc4',
	},

	-- maps[19].touchTriggers[0] = {pos={x=38, y=50}, script={lo=39709, hi=2}}
	{
		class = "TouchTrigger",
		pos = {38, 13, 0},
		size = {1, 1, 1},
		touchID = 'map19_touch0',
	},

	-- maps[19].touchTriggers[1] = {pos={x=38, y=38}, script={lo=39793, hi=2}}
	{
		class = "TouchTrigger",
		pos = {38, 25, 0},
		size = {1, 1, 1},
		touchID = 'map19_touch1',
	},

	-- maps[19].touchTriggers[2] = {pos={x=41, y=39}, script={lo=39859, hi=2}}
	{
		class = "TouchTrigger",
		pos = {41, 24, 0},
		size = {1, 1, 1},
		touchID = 'map19_touch2',
	},

	-- maps[19].touchTriggers[3] = {pos={x=41, y=40}, script={lo=39859, hi=2}}
	{
		class = "TouchTrigger",
		pos = {41, 23, 0},
		size = {1, 1, 1},
		touchID = 'map19_touch3',
	},

	-- maps[19].touchTriggers[4] = {pos={x=38, y=26}, script={lo=39944, hi=2}}
	{
		class = "TouchTrigger",
		pos = {38, 37, 0},
		size = {1, 1, 1},
		touchID = 'map19_touch4',
	},

	-- maps[19].touchTriggers[5] = {pos={x=38, y=17}, script={lo=40084, hi=2}}
	{
		class = "TouchTrigger",
		pos = {38, 46, 0},
		size = {1, 1, 1},
		touchID = 'map19_touch5',
	},

	-- maps[19].bigdoors[0] = {pos={x=35, y=1}, length=0x05, mapIndex=0x027, destFacingDir=0x0, unknown_3_6=0x0, dest={x=26, y=52}}
	{
		class = "Door",
		pos = {35, 62, 0},
		size = {6, 1, 1},
		doorInfo = {
			mapIndex = 39,
			pos = {26, 52},
			dir = 0,
		},
	},
}
