-- generated with ff6t3d/scripts/build-stages.lua


-- map 402
return {
	{
		class = "World",
		name = "generated maps #402",
		originalIndex = 402,
		size = {64, 64},
		palette = 43,
		paletteOffset = 128,
	},

	-- maps[402].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x33, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {22, 12, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map402_npc0',
	},

	-- maps[402].touchTriggers[0] = {pos={x=22, y=51}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {22, 12, 0},
		size = {1, 1, 1},
		touchID = 'map402_touch0',
	},

	-- maps[402].doors[0] = {pos={x=22, y=42}, mapIndex=401, destFacingDir=0, unknown_3_6=0, dest={x=19, y=15}}
	{
		class = "Door",
		pos = {22, 21, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 401,
			pos = {19, 15},
			dir = 0,
		},
	},

	-- maps[402].doors[1] = {pos={x=15, y=41}, mapIndex=407, destFacingDir=0, unknown_3_6=0, dest={x=16, y=45}}
	{
		class = "Door",
		pos = {15, 22, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 407,
			pos = {16, 45},
			dir = 0,
		},
	},
}
