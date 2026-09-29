-- generated with ff6t3d/scripts/build-stages.lua


-- map 84
return {
	{
		class = "World",
		name = "generated maps #84",
		originalIndex = 84,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[84].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x35, y=0x39, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {53, 6, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map84_npc0',
	},

	-- maps[84].treasures[0] = {pos={x=7, y=52}, flag=26, GP=500}
	{
		class = "Treasure",
		standPos = {7, 11, -1},
		treasureFlagIndex = 26,
		gold = 500,
	},

	-- maps[84].treasures[1] = {pos={x=21, y=56}, flag=27, GP=1500}
	{
		class = "Treasure",
		standPos = {21, 7, -1},
		treasureFlagIndex = 27,
		gold = 1500,
	},

	-- maps[84].treasures[2] = {pos={x=12, y=55}, flag=28, GP=1000}
	{
		class = "Treasure",
		standPos = {12, 8, -1},
		treasureFlagIndex = 28,
		gold = 1000,
	},

	-- maps[84].treasures[3] = {pos={x=22, y=55}, flag=29, empty=true}
	{
		class = "Treasure",
		standPos = {22, 8, -1},
		treasureFlagIndex = 29,
		treasureEmpty = true,
	},

	-- maps[84].touchTriggers[0] = {pos={x=18, y=49}, script={lo=30995, hi=0}}
	{
		class = "TouchTrigger",
		pos = {18, 14, 0},
		size = {1, 1, 1},
		touchID = 'map84_touch0',
	},

	-- maps[84].touchTriggers[1] = {pos={x=12, y=54}, script={lo=31038, hi=0}}
	{
		class = "TouchTrigger",
		pos = {12, 9, 0},
		size = {1, 1, 1},
		touchID = 'map84_touch1',
	},

	-- maps[84].touchTriggers[2] = {pos={x=53, y=57}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {53, 6, 0},
		size = {1, 1, 1},
		touchID = 'map84_touch2',
	},

	-- maps[84].doors[0] = {pos={x=15, y=51}, mapIndex=87, destFacingDir=0, unknown_3_6=0, dest={x=20, y=33}}
	{
		class = "Door",
		pos = {15, 12, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 87,
			pos = {20, 33},
			dir = 0,
		},
	},

	-- maps[84].doors[1] = {pos={x=8, y=58}, mapIndex=83, destFacingDir=2, unknown_3_6=0, dest={x=45, y=14}}
	{
		class = "Door",
		pos = {8, 5, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 83,
			pos = {45, 14},
			dir = 2,
		},
	},

	-- maps[84].doors[2] = {pos={x=57, y=54}, mapIndex=86, destFacingDir=1, unknown_3_6=0, dest={x=58, y=56}}
	{
		class = "Door",
		pos = {57, 9, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {58, 56},
			dir = 1,
		},
	},
}
