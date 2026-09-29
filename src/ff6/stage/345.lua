-- generated with ff6t3d/scripts/build-stages.lua


-- map 345 - ARSENAL
return {
	{
		class = "World",
		name = "generated maps #345",
		originalName = "ARSENAL",
		originalIndex = 345,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[345].npcs[0] = {script=0x1d712, palette=0x1, flag=0x200, vramAddr=0x12, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x0b, y=0x25, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 26, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 512,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map345_npc0',
	},

	-- maps[345].npcs[1] = {script=0x1d721, palette=0x1, flag=0x200, vramAddr=0x21, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x16, y=0x25, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {22, 26, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 512,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map345_npc1',
	},

	-- maps[345].touchTriggers[0] = {pos={x=10, y=48}, script={lo=54031, hi=1}}
	{
		class = "TouchTrigger",
		pos = {10, 15, 0},
		size = {1, 1, 1},
		touchID = 'map345_touch0',
	},

	-- maps[345].touchTriggers[1] = {pos={x=23, y=48}, script={lo=54070, hi=1}}
	{
		class = "TouchTrigger",
		pos = {23, 15, 0},
		size = {1, 1, 1},
		touchID = 'map345_touch1',
	},

	-- maps[345].doors[0] = {pos={x=10, y=48}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=14, y=39}}
	{
		class = "Door",
		pos = {10, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 343,
			pos = {14, 39},
			dir = 2,
		},
	},

	-- maps[345].doors[1] = {pos={x=23, y=48}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=20, y=39}}
	{
		class = "Door",
		pos = {23, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 343,
			pos = {20, 39},
			dir = 2,
		},
	},
}
