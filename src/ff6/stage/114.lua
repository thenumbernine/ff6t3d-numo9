-- generated with ff6t3d/scripts/build-stages.lua


-- map 114
return {
	{
		class = "World",
		name = "generated maps #114",
		originalIndex = 114,
		size = {32, 32},
		palette = 43,
		paletteOffset = 128,
	},

	-- maps[114].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x1fc, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x1a, speed=0x0, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {20, 5, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 508,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		eventVehicle = 3,
		vehicleHideRider = true,
		npcID = 'map114_npc0',
	},

	-- maps[114].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x1fd, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x12, speed=0x0, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 13, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 509,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		eventVehicle = 3,
		vehicleHideRider = true,
		npcID = 'map114_npc1',
	},

	-- maps[114].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x15, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {20, 10, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map114_npc2',
	},

	-- maps[114].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x0d, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {6, 18, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map114_npc3',
	},

	-- maps[114].touchTriggers[0] = {pos={x=20, y=21}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {20, 10, 0},
		size = {1, 1, 1},
		touchID = 'map114_touch0',
	},

	-- maps[114].touchTriggers[1] = {pos={x=6, y=13}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {6, 18, 0},
		size = {1, 1, 1},
		touchID = 'map114_touch1',
	},

	-- maps[114].touchTriggers[2] = {pos={x=20, y=24}, script={lo=1308, hi=1}}
	{
		class = "TouchTrigger",
		pos = {20, 7, 0},
		size = {1, 1, 1},
		touchID = 'map114_touch2',
	},

	-- maps[114].touchTriggers[3] = {pos={x=6, y=15}, script={lo=1372, hi=1}}
	{
		class = "TouchTrigger",
		pos = {6, 16, 0},
		size = {1, 1, 1},
		touchID = 'map114_touch3',
	},
}
