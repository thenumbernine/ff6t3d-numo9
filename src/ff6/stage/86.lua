-- generated with ff6t3d/scripts/build-stages.lua


-- map 86 - DUNCAN'S HOUSE
return {
	{
		class = "World",
		name = "generated maps #86",
		originalName = "DUNCAN'S HOUSE",
		originalIndex = 86,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[86].npcs[0] = {script=0x07a90, palette=0x3, flag=0x000, vramAddr=0x10, hflip=true, masterNPC=0x1a, masterOffset=0x3, x=0x36, y=0x33, speed=0x0, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
	{
		class = "NPC",
		standPos = {54, 12, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map86_npc0',
	},

	-- maps[86].npcs[1] = {script=0x07b88, palette=0x0, flag=0x000, vramAddr=0x08, hflip=true, masterNPC=0x1b, masterOffset=0x3, x=0x1c, y=0x11, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
	{
		class = "NPC",
		standPos = {28, 46, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map86_npc1',
	},

	-- maps[86].npcs[2] = {script=0x07bc9, palette=0x0, flag=0x003, vramAddr=0x49, hflip=true, masterNPC=0x1b, masterOffset=0x3, x=0x1e, y=0x08, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {30, 55, -1},
		animIndex = 39,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 3,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map86_npc2',
	},

	-- maps[86].npcs[3] = {script=0x07e06, palette=0x1, flag=0x00a, vramAddr=0x06, masterNPC=0x1e, masterOffset=0x3, x=0x1c, y=0x10, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {28, 47, -1},
		animIndex = 20,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 10,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map86_npc3',
	},

	-- maps[86].npcs[4] = {script=0x07bcd, palette=0x0, flag=0x00c, vramAddr=0x4d, hflip=true, masterNPC=0x1b, masterOffset=0x3, x=0x06, y=0x0a, speed=0x1, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 53, -1},
		animIndex = 39,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 12,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map86_npc4',
	},

	-- maps[86].treasures[0] = {pos={x=15, y=10}, flag=30, item="Tonic"}
	{
		class = "Treasure",
		standPos = {15, 53, -1},
		treasureFlagIndex = 30,
		items = {'Tonic'},
	},

	-- maps[86].treasures[1] = {pos={x=7, y=31}, flag=31, item="Elixir"}
	{
		class = "Treasure",
		standPos = {7, 32, -1},
		treasureFlagIndex = 31,
		items = {'Elixir'},
	},

	-- maps[86].touchTriggers[0] = {pos={x=52, y=29}, script={lo=35187, hi=0}}
	{
		class = "TouchTrigger",
		pos = {52, 34, 0},
		size = {1, 1, 1},
		touchID = 'map86_touch0',
	},

	-- maps[86].touchTriggers[1] = {pos={x=3, y=53}, script={lo=31050, hi=0}}
	{
		class = "TouchTrigger",
		pos = {3, 10, 0},
		size = {1, 1, 1},
		touchID = 'map86_touch1',
	},

	-- maps[86].touchTriggers[2] = {pos={x=6, y=38}, script={lo=31118, hi=0}}
	{
		class = "TouchTrigger",
		pos = {6, 25, 0},
		size = {1, 1, 1},
		touchID = 'map86_touch2',
	},

	-- maps[86].touchTriggers[3] = {pos={x=8, y=25}, script={lo=32697, hi=0}}
	{
		class = "TouchTrigger",
		pos = {8, 38, 0},
		size = {1, 1, 1},
		touchID = 'map86_touch3',
	},

	-- maps[86].touchTriggers[4] = {pos={x=4, y=4}, script={lo=32736, hi=0}}
	{
		class = "TouchTrigger",
		pos = {4, 59, 0},
		size = {1, 1, 1},
		touchID = 'map86_touch4',
	},

	-- maps[86].touchTriggers[5] = {pos={x=36, y=23}, script={lo=32749, hi=0}}
	{
		class = "TouchTrigger",
		pos = {36, 40, 0},
		size = {1, 1, 1},
		touchID = 'map86_touch5',
	},

	-- maps[86].touchTriggers[6] = {pos={x=49, y=55}, script={lo=32762, hi=0}}
	{
		class = "TouchTrigger",
		pos = {49, 8, 0},
		size = {1, 1, 1},
		touchID = 'map86_touch6',
	},

	-- maps[86].touchTriggers[7] = {pos={x=52, y=27}, script={lo=32788, hi=0}}
	{
		class = "TouchTrigger",
		pos = {52, 36, 0},
		size = {1, 1, 1},
		touchID = 'map86_touch7',
	},

	-- maps[86].doors[0] = {pos={x=8, y=25}, mapIndex=75, destFacingDir=0, unknown_3_6=0, dest={x=22, y=13}}
	{
		class = "Door",
		pos = {8, 38, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {22, 13},
			dir = 0,
		},
	},

	-- maps[86].doors[1] = {pos={x=32, y=11}, mapIndex=86, destFacingDir=3, unknown_3_6=0, dest={x=9, y=8}}
	{
		class = "Door",
		pos = {32, 52, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {9, 8},
			dir = 3,
		},
	},

	-- maps[86].doors[2] = {pos={x=10, y=7}, mapIndex=86, destFacingDir=1, unknown_3_6=0, dest={x=33, y=10}}
	{
		class = "Door",
		pos = {10, 56, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {33, 10},
			dir = 1,
		},
	},

	-- maps[86].doors[3] = {pos={x=48, y=32}, mapIndex=87, destFacingDir=3, unknown_3_6=0, dest={x=56, y=49}}
	{
		class = "Door",
		pos = {48, 31, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 87,
			pos = {56, 49},
			dir = 3,
		},
	},

	-- maps[86].doors[4] = {pos={x=52, y=27}, mapIndex=75, destFacingDir=0, unknown_3_6=0, dest={x=48, y=36}}
	{
		class = "Door",
		pos = {52, 36, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {48, 36},
			dir = 0,
		},
	},

	-- maps[86].doors[5] = {pos={x=4, y=4}, mapIndex=75, destFacingDir=0, unknown_3_6=0, dest={x=34, y=34}}
	{
		class = "Door",
		pos = {4, 59, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {34, 34},
			dir = 0,
		},
	},

	-- maps[86].doors[6] = {pos={x=36, y=23}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=37, y=42}}
	{
		class = "Door",
		pos = {36, 40, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {37, 42},
			dir = 2,
		},
	},

	-- maps[86].doors[7] = {pos={x=49, y=55}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=46, y=41}}
	{
		class = "Door",
		pos = {49, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {46, 41},
			dir = 2,
		},
	},

	-- maps[86].doors[8] = {pos={x=7, y=49}, mapIndex=86, destFacingDir=0, unknown_3_6=0, dest={x=4, y=14}}
	{
		class = "Door",
		pos = {7, 14, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {4, 14},
			dir = 0,
		},
	},

	-- maps[86].doors[9] = {pos={x=57, y=57}, mapIndex=84, destFacingDir=3, unknown_3_6=0, dest={x=56, y=55}}
	{
		class = "Door",
		pos = {57, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 84,
			pos = {56, 55},
			dir = 3,
		},
	},

	-- maps[86].doors[10] = {pos={x=4, y=15}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=7, y=51}}
	{
		class = "Door",
		pos = {4, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 86,
			pos = {7, 51},
			dir = 2,
		},
	},
}
