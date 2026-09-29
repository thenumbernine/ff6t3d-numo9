-- generated with ff6t3d/scripts/build-stages.lua


-- map 194 - GENERAL STORE
return {
	{
		class = "World",
		name = "generated maps #194",
		originalName = "GENERAL STORE",
		originalIndex = 194,
		size = {64, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[194].npcs[0] = {script=0x269a6, palette=0x1, flag=0x34f, vramAddr=0x26, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x09, y=0x23, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {9, 28, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 847,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map194_npc0',
	},

	-- maps[194].npcs[1] = {script=0x269b2, palette=0x1, flag=0x34f, vramAddr=0x32, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x0f, y=0x23, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 28, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 847,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map194_npc1',
	},

	-- maps[194].npcs[2] = {script=0x269be, palette=0x1, flag=0x34f, vramAddr=0x3e, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x13, y=0x23, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {19, 28, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 847,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map194_npc2',
	},

	-- maps[194].touchTriggers[0] = {pos={x=21, y=44}, script={lo=27007, hi=2}}
	{
		class = "TouchTrigger",
		pos = {21, 19, 0},
		size = {1, 1, 1},
		touchID = 'map194_touch0',
	},

	-- maps[194].touchTriggers[1] = {pos={x=12, y=40}, script={lo=27020, hi=2}}
	{
		class = "TouchTrigger",
		pos = {12, 23, 0},
		size = {1, 1, 1},
		touchID = 'map194_touch1',
	},

	-- maps[194].doors[0] = {pos={x=12, y=40}, mapIndex=188, destFacingDir=2, unknown_3_6=0, dest={x=11, y=13}}
	{
		class = "Door",
		pos = {12, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 188,
			pos = {11, 13},
			dir = 2,
		},
	},

	-- maps[194].doors[1] = {pos={x=21, y=44}, mapIndex=188, destFacingDir=2, unknown_3_6=0, dest={x=14, y=15}}
	{
		class = "Door",
		pos = {21, 19, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 188,
			pos = {14, 15},
			dir = 2,
		},
	},
}
