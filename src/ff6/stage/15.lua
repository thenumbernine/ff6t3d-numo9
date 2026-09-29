-- generated with ff6t3d/scripts/build-stages.lua


-- map 15
return {
	{
		class = "World",
		name = "generated maps #15",
		originalIndex = 15,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[15].npcs[0] = {script=0x05eb3, palette=0x5, flag=0x392, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x55, y=0x2a, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {85, 21, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 914,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map15_npc0',
	},

	-- maps[15].npcs[1] = {script=0x23304, palette=0x1, flag=0x392, vramAddr=0x04, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x55, y=0x2c, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
	{
		class = "NPC",
		standPos = {85, 19, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 914,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map15_npc1',
	},

	-- maps[15].npcs[2] = {script=0x2338b, palette=0x1, flag=0x392, vramAddr=0x0b, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x56, y=0x27, speed=0x0, graphics=54, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {86, 24, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 914,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		eventVehicle = 1,
		vehicleHideRider = true,
		npcID = 'map15_npc2',
	},

	-- maps[15].touchTriggers[0] = {pos={x=87, y=47}, script={lo=13199, hi=2}}
	{
		class = "TouchTrigger",
		pos = {87, 16, 0},
		size = {1, 1, 1},
		touchID = 'map15_touch0',
	},

	-- maps[15].touchTriggers[1] = {pos={x=88, y=47}, script={lo=13199, hi=2}}
	{
		class = "TouchTrigger",
		pos = {88, 16, 0},
		size = {1, 1, 1},
		touchID = 'map15_touch1',
	},

	-- maps[15].touchTriggers[2] = {pos={x=89, y=47}, script={lo=13199, hi=2}}
	{
		class = "TouchTrigger",
		pos = {89, 16, 0},
		size = {1, 1, 1},
		touchID = 'map15_touch2',
	},

	-- maps[15].bigdoors[0] = {pos={x=87, y=47}, length=0x02, mapIndex=0x00e, destFacingDir=0x2, unknown_3_6=0x0, dest={x=8, y=9}}
	{
		class = "Door",
		pos = {87, 16, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 14,
			pos = {8, 9},
			dir = 2,
		},
	},
}
