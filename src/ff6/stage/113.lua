-- generated with ff6t3d/scripts/build-stages.lua


-- map 113 - LETE RIVER
return {
	{
		class = "World",
		name = "generated maps #113",
		originalName = "LETE RIVER",
		originalIndex = 113,
		size = {128, 64},
		palette = 44,
		paletteOffset = 128,
	},

	-- maps[113].npcs[0] = {script=0x1059f, palette=0x5, flag=0x122, vramAddr=0x1f, hflip=true, masterNPC=0x05, masterOffset=0x0, masterOffsetAxis=true, x=0x7a, y=0x18, speed=0x3, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {122, 39, -1},
		animIndex = 32,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 290,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map113_npc0',
	},

	-- maps[113].npcs[1] = {script=0x1059f, palette=0x0, flag=0x128, vramAddr=0x1f, hflip=true, masterNPC=0x05, masterOffset=0x0, masterOffsetAxis=true, x=0x1f, y=0x38, speed=0x3, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {31, 7, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 296,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		eventVehicle = 3,
		vehicleHideRider = true,
		npcID = 'map113_npc1',
	},

	-- maps[113].touchTriggers[0] = {pos={x=31, y=51}, script={lo=1439, hi=1}}
	{
		class = "TouchTrigger",
		pos = {31, 12, 0},
		size = {1, 1, 1},
		touchID = 'map113_touch0',
	},

	-- maps[113].bigdoors[0] = {pos={x=30, y=49}, length=0x01, mapIndex=0x070, destFacingDir=0x0, unknown_3_6=0x0, dest={x=8, y=59}}
	{
		class = "Door",
		pos = {30, 14, 0},
		size = {2, 1, 1},
		doorInfo = {
			mapIndex = 112,
			pos = {8, 59},
			dir = 0,
		},
	},
}
