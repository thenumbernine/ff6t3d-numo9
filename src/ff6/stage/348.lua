-- generated with ff6t3d/scripts/build-stages.lua


-- map 348 - ELDER'S HOUSE
return {
	{
		class = "World",
		name = "generated maps #348",
		originalName = "ELDER'S HOUSE",
		originalIndex = 348,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[348].npcs[0] = {script=0x1d805, palette=0x3, flag=0x21b, vramAddr=0x05, masterNPC=0x18, masterOffset=0x6, masterOffsetAxis=true, x=0x3d, y=0x22, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {61, 29, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 539,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map348_npc0',
	},

	-- maps[348].npcs[1] = {script=0x209a1, palette=0x3, flag=0x259, vramAddr=0x21, hflip=true, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x3d, y=0x22, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {61, 29, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 601,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map348_npc1',
	},

	-- maps[348].touchTriggers[0] = {pos={x=60, y=43}, script={lo=54187, hi=1}}
	{
		class = "TouchTrigger",
		pos = {60, 20, 0},
		size = {1, 1, 1},
		touchID = 'map348_touch0',
	},

	-- maps[348].doors[0] = {pos={x=60, y=43}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=16, y=9}}
	{
		class = "Door",
		pos = {60, 20, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 343,
			pos = {16, 9},
			dir = 2,
		},
	},
}
