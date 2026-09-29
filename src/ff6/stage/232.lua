-- generated with ff6t3d/scripts/build-stages.lua


-- map 232
return {
	{
		class = "World",
		name = "generated maps #232",
		originalIndex = 232,
		size = {128, 64},
		palette = 44,
		paletteOffset = 0,
		showTimer = true,
	},

	-- maps[232].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x055, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x75, y=0x04, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {117, 59, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 85,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map232_npc0',
	},

	-- maps[232].npcs[1] = {script=0x0b455, palette=0x1, flag=0x000, vramAddr=0x55, masterNPC=0x14, masterOffset=0x5, x=0x76, y=0x1d, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {118, 34, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map232_npc1',
	},

	-- maps[232].touchTriggers[0] = {pos={x=120, y=27}, script={lo=46212, hi=0}}
	{
		class = "TouchTrigger",
		pos = {120, 36, 0},
		size = {1, 1, 1},
		touchID = 'map232_touch0',
	},

	-- maps[232].touchTriggers[1] = {pos={x=118, y=27}, script={lo=46231, hi=0}}
	{
		class = "TouchTrigger",
		pos = {118, 36, 0},
		size = {1, 1, 1},
		touchID = 'map232_touch1',
	},

	-- maps[232].touchTriggers[2] = {pos={x=117, y=27}, script={lo=46448, hi=0}}
	{
		class = "TouchTrigger",
		pos = {117, 36, 0},
		size = {1, 1, 1},
		touchID = 'map232_touch2',
	},

	-- maps[232].touchTriggers[3] = {pos={x=116, y=27}, script={lo=46843, hi=0}}
	{
		class = "TouchTrigger",
		pos = {116, 36, 0},
		size = {1, 1, 1},
		touchID = 'map232_touch3',
	},

	-- maps[232].doors[0] = {pos={x=117, y=3}, mapIndex=235, destFacingDir=0, unknown_3_6=0, dest={x=6, y=17}}
	{
		class = "Door",
		pos = {117, 60, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 235,
			pos = {6, 17},
			dir = 0,
		},
	},

	-- maps[232].doors[1] = {pos={x=117, y=15}, mapIndex=231, destFacingDir=2, unknown_3_6=0, dest={x=4, y=26}}
	{
		class = "Door",
		pos = {117, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 231,
			pos = {4, 26},
			dir = 2,
		},
	},

	-- maps[232].doors[2] = {pos={x=114, y=37}, mapIndex=231, destFacingDir=2, unknown_3_6=0, dest={x=28, y=26}}
	{
		class = "Door",
		pos = {114, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 231,
			pos = {28, 26},
			dir = 2,
		},
	},
}
