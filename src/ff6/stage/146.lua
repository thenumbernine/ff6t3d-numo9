-- generated with ff6t3d/scripts/build-stages.lua


-- map 146
return {
	{
		class = "World",
		name = "generated maps #146",
		originalIndex = 146,
		size = {32, 16},
		palette = 48,
		paletteOffset = 128,
	},

	-- maps[146].npcs[0] = {script=0x1aee3, palette=0x4, flag=0x201, vramAddr=0x63, hflip=true, masterNPC=0x0e, masterOffset=0x5, masterOffsetAxis=true, x=0x15, y=0x09, speed=0x0, graphics=53, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {21, 6, -1},
		animIndex = 54,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 513,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map146_npc0',
	},

	-- maps[146].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x0a, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {20, 5, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map146_npc1',
	},

	-- maps[146].treasures[0] = {pos={x=20, y=7}, flag=67, item="Tent"}
	{
		class = "Treasure",
		standPos = {20, 8, -1},
		treasureFlagIndex = 67,
		items = {'Tent'},
	},

	-- maps[146].touchTriggers[0] = {pos={x=22, y=8}, script={lo=44789, hi=1}}
	{
		class = "TouchTrigger",
		pos = {22, 7, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch0',
	},

	-- maps[146].touchTriggers[1] = {pos={x=25, y=7}, script={lo=44818, hi=1}}
	{
		class = "TouchTrigger",
		pos = {25, 8, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch1',
	},

	-- maps[146].touchTriggers[2] = {pos={x=8, y=13}, script={lo=43016, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 2, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch2',
	},

	-- maps[146].touchTriggers[3] = {pos={x=7, y=7}, script={lo=47434, hi=1}}
	{
		class = "TouchTrigger",
		pos = {7, 8, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch3',
	},

	-- maps[146].touchTriggers[4] = {pos={x=8, y=7}, script={lo=47474, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 8, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch4',
	},

	-- maps[146].touchTriggers[5] = {pos={x=9, y=7}, script={lo=47514, hi=1}}
	{
		class = "TouchTrigger",
		pos = {9, 8, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch5',
	},

	-- maps[146].touchTriggers[6] = {pos={x=5, y=7}, script={lo=47554, hi=1}}
	{
		class = "TouchTrigger",
		pos = {5, 8, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch6',
	},

	-- maps[146].touchTriggers[7] = {pos={x=5, y=11}, script={lo=47554, hi=1}}
	{
		class = "TouchTrigger",
		pos = {5, 4, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch7',
	},

	-- maps[146].touchTriggers[8] = {pos={x=5, y=12}, script={lo=47554, hi=1}}
	{
		class = "TouchTrigger",
		pos = {5, 3, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch8',
	},

	-- maps[146].touchTriggers[9] = {pos={x=23, y=13}, script={lo=41990, hi=1}}
	{
		class = "TouchTrigger",
		pos = {23, 2, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch9',
	},

	-- maps[146].touchTriggers[10] = {pos={x=20, y=10}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {20, 5, 0},
		size = {1, 1, 1},
		touchID = 'map146_touch10',
	},

	-- maps[146].doors[0] = {pos={x=23, y=13}, mapIndex=152, destFacingDir=2, unknown_3_6=0, dest={x=8, y=8}}
	{
		class = "Door",
		pos = {23, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 152,
			pos = {8, 8},
			dir = 2,
		},
	},
}
