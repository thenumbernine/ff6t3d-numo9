-- generated with ff6t3d/scripts/build-stages.lua


-- map 103
return {
	{
		class = "World",
		name = "generated maps #103",
		originalIndex = 103,
		size = {64, 64},
		palette = 45,
		paletteOffset = 128,
		allowWarp = true,
	},

	-- maps[103].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x08, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {57, 55, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map103_npc0',
	},

	-- maps[103].touchTriggers[0] = {pos={x=57, y=8}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {57, 55, 0},
		size = {1, 1, 1},
		touchID = 'map103_touch0',
	},

	-- maps[103].doors[0] = {pos={x=60, y=9}, mapIndex=98, destFacingDir=1, unknown_3_6=0, dest={x=11, y=10}}
	{
		class = "Door",
		pos = {60, 54, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 98,
			pos = {11, 10},
			dir = 1,
		},
	},

	-- maps[103].doors[1] = {pos={x=53, y=9}, mapIndex=97, destFacingDir=3, unknown_3_6=0, dest={x=54, y=10}}
	{
		class = "Door",
		pos = {53, 54, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 97,
			pos = {54, 10},
			dir = 3,
		},
	},
}
