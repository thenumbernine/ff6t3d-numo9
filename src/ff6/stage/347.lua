-- generated with ff6t3d/scripts/build-stages.lua


-- map 347 - ITEM SHOP
return {
	{
		class = "World",
		name = "generated maps #347",
		originalName = "ITEM SHOP",
		originalIndex = 347,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[347].npcs[0] = {script=0x1d730, palette=0x1, flag=0x200, vramAddr=0x30, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x24, y=0x27, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {36, 24, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 512,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map347_npc0',
	},

	-- maps[347].npcs[1] = {script=0x1d88b, palette=0x3, flag=0x21b, vramAddr=0x0b, hflip=true, masterNPC=0x18, masterOffset=0x6, masterOffsetAxis=true, x=0x2a, y=0x29, speed=0x0, graphics=36, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {42, 22, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 539,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map347_npc1',
	},

	-- maps[347].touchTriggers[0] = {pos={x=36, y=45}, script={lo=54148, hi=1}}
	{
		class = "TouchTrigger",
		pos = {36, 18, 0},
		size = {1, 1, 1},
		touchID = 'map347_touch0',
	},

	-- maps[347].doors[0] = {pos={x=36, y=45}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=26, y=39}}
	{
		class = "Door",
		pos = {36, 18, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 343,
			pos = {26, 39},
			dir = 2,
		},
	},
}
