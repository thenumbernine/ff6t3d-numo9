-- generated with ff6t3d/scripts/build-stages.lua


-- map 319
return {
	{
		class = "World",
		name = "generated maps #319",
		originalIndex = 319,
		size = {32, 32},
		palette = 51,
		paletteOffset = 128,
		randomBattleIndex = 182,
	},

	-- maps[319].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x245, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x19, speed=0x0, graphics=2, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {20, 6, -1},
		animIndex = 3,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 581,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map319_npc0',
	},

	-- maps[319].npcs[1] = {script=0x05eb3, palette=0x5, flag=0x245, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x19, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {17, 6, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 581,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map319_npc1',
	},

	-- maps[319].touchTriggers[0] = {pos={x=14, y=25}, script={lo=38119, hi=1}}
	{
		class = "TouchTrigger",
		pos = {14, 6, 0},
		size = {1, 1, 1},
		touchID = 'map319_touch0',
	},

	-- maps[319].touchTriggers[1] = {pos={x=24, y=25}, script={lo=38066, hi=1}}
	{
		class = "TouchTrigger",
		pos = {24, 6, 0},
		size = {1, 1, 1},
		touchID = 'map319_touch1',
	},

	-- maps[319].doors[0] = {pos={x=6, y=7}, mapIndex=320, destFacingDir=0, unknown_3_6=0, dest={x=18, y=12}}
	{
		class = "Door",
		pos = {6, 24, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 320,
			pos = {18, 12},
			dir = 0,
		},
	},

	-- maps[319].doors[1] = {pos={x=24, y=5}, mapIndex=320, destFacingDir=0, unknown_3_6=0, dest={x=22, y=24}}
	{
		class = "Door",
		pos = {24, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 320,
			pos = {22, 24},
			dir = 0,
		},
	},

	-- maps[319].doors[2] = {pos={x=25, y=24}, mapIndex=320, destFacingDir=0, unknown_3_6=0, dest={x=22, y=24}}
	{
		class = "Door",
		pos = {25, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 320,
			pos = {22, 24},
			dir = 0,
		},
	},

	-- maps[319].doors[3] = {pos={x=25, y=25}, mapIndex=320, destFacingDir=0, unknown_3_6=0, dest={x=22, y=24}}
	{
		class = "Door",
		pos = {25, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 320,
			pos = {22, 24},
			dir = 0,
		},
	},
}
