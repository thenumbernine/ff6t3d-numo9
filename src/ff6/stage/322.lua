-- generated with ff6t3d/scripts/build-stages.lua


-- map 322
return {
	{
		class = "World",
		name = "generated maps #322",
		originalIndex = 322,
		size = {32, 16},
		palette = 48,
		paletteOffset = 128,
		randomBattleIndex = 181,
	},

	-- maps[322].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x05, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {28, 10, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map322_npc0',
	},

	-- maps[322].touchTriggers[0] = {pos={x=28, y=5}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {28, 10, 0},
		size = {1, 1, 1},
		touchID = 'map322_touch0',
	},

	-- maps[322].doors[0] = {pos={x=1, y=7}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=90, y=8}}
	{
		class = "Door",
		pos = {1, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 143,
			pos = {90, 8},
			dir = 3,
		},
	},

	-- maps[322].doors[1] = {pos={x=1, y=8}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=90, y=8}}
	{
		class = "Door",
		pos = {1, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 143,
			pos = {90, 8},
			dir = 3,
		},
	},

	-- maps[322].doors[2] = {pos={x=30, y=7}, mapIndex=143, destFacingDir=1, unknown_3_6=0, dest={x=101, y=8}}
	{
		class = "Door",
		pos = {30, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 143,
			pos = {101, 8},
			dir = 1,
		},
	},

	-- maps[322].doors[3] = {pos={x=30, y=8}, mapIndex=143, destFacingDir=1, unknown_3_6=0, dest={x=101, y=8}}
	{
		class = "Door",
		pos = {30, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 143,
			pos = {101, 8},
			dir = 1,
		},
	},
}
