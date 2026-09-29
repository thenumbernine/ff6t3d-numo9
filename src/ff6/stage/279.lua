-- generated with ff6t3d/scripts/build-stages.lua


-- map 279
return {
	{
		class = "World",
		name = "generated maps #279",
		originalIndex = 279,
		size = {64, 64},
		palette = 45,
		paletteOffset = 128,
		allowWarp = true,
	},

	-- maps[279].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x04, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {24, 59, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map279_npc0',
	},

	-- maps[279].touchTriggers[0] = {pos={x=24, y=4}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {24, 59, 0},
		size = {1, 1, 1},
		touchID = 'map279_touch0',
	},

	-- maps[279].doors[0] = {pos={x=31, y=2}, mapIndex=276, destFacingDir=0, unknown_3_6=0, dest={x=21, y=32}}
	{
		class = "Door",
		pos = {31, 61, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 276,
			pos = {21, 32},
			dir = 0,
		},
	},

	-- maps[279].doors[1] = {pos={x=22, y=3}, mapIndex=280, destFacingDir=0, unknown_3_6=0, dest={x=54, y=52}}
	{
		class = "Door",
		pos = {22, 60, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 280,
			pos = {54, 52},
			dir = 0,
		},
	},
}
