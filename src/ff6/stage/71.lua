-- generated with ff6t3d/scripts/build-stages.lua


-- map 71
return {
	{
		class = "World",
		name = "generated maps #71",
		originalIndex = 71,
		size = {64, 64},
		palette = 52,
		paletteOffset = 128,
	},

	-- maps[71].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x01d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x31, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {10, 14, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 29,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		eventVehicle = 2,
		vehicleHideRider = true,
		npcID = 'map71_npc0',
	},

	-- maps[71].npcs[1] = {script=0x08468, palette=0x1, flag=0x01d, vramAddr=0x68, masterNPC=0x04, masterOffset=0x4, x=0x0b, y=0x32, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 13, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 29,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map71_npc1',
	},

	-- maps[71].npcs[2] = {script=0x075ee, palette=0x2, flag=0x012, vramAddr=0x6e, hflip=true, masterNPC=0x15, masterOffset=0x3, x=0x0a, y=0x31, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {10, 14, -1},
		animIndex = 60,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 18,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map71_npc2',
	},

	-- maps[71].npcs[3] = {script=0x05eb3, palette=0x2, flag=0x012, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x31, speed=0x3, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 14, -1},
		animIndex = 60,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 18,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		eventVehicle = 1,
		vehicleHideRider = true,
		npcID = 'map71_npc3',
	},

	-- maps[71].touchTriggers[0] = {pos={x=10, y=48}, script={lo=24311, hi=0}}
	{
		class = "TouchTrigger",
		pos = {10, 15, 0},
		size = {1, 1, 1},
		touchID = 'map71_touch0',
	},

	-- maps[71].touchTriggers[1] = {pos={x=11, y=48}, script={lo=24311, hi=0}}
	{
		class = "TouchTrigger",
		pos = {11, 15, 0},
		size = {1, 1, 1},
		touchID = 'map71_touch1',
	},

	-- maps[71].bigdoors[0] = {pos={x=5, y=56}, length=0x12, mapIndex=0x000, destFacingDir=0x2, unknown_3_6=0x0, dest={x=73, y=94}}
	{
		class = "Door",
		pos = {5, 7, 0},
		size = {19, 1, 1},
		doorInfo = {
			mapIndex = 0,
			pos = {73, 94},
			dir = 2,
		},
	},
}
