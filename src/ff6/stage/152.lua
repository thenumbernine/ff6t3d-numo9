-- generated with ff6t3d/scripts/build-stages.lua


-- map 152
return {
	{
		class = "World",
		name = "generated maps #152",
		originalIndex = 152,
		size = {16, 16},
		palette = 48,
		paletteOffset = 128,
		randomBattleIndex = 74,
	},

	-- maps[152].npcs[0] = {script=0x1aafe, palette=0x0, flag=0x201, vramAddr=0x7e, hflip=true, masterNPC=0x0a, masterOffset=0x5, masterOffsetAxis=true, x=0x0b, y=0x09, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 6, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 513,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map152_npc0',
	},

	-- maps[152].doors[0] = {pos={x=1, y=8}, mapIndex=142, destFacingDir=3, unknown_3_6=0, dest={x=82, y=8}}
	{
		class = "Door",
		pos = {1, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 142,
			pos = {82, 8},
			dir = 3,
		},
	},

	-- maps[152].doors[1] = {pos={x=14, y=8}, mapIndex=142, destFacingDir=1, unknown_3_6=0, dest={x=87, y=8}}
	{
		class = "Door",
		pos = {14, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 142,
			pos = {87, 8},
			dir = 1,
		},
	},

	-- maps[152].doors[2] = {pos={x=1, y=9}, mapIndex=142, destFacingDir=3, unknown_3_6=0, dest={x=82, y=8}}
	{
		class = "Door",
		pos = {1, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 142,
			pos = {82, 8},
			dir = 3,
		},
	},

	-- maps[152].doors[3] = {pos={x=14, y=9}, mapIndex=142, destFacingDir=1, unknown_3_6=0, dest={x=87, y=8}}
	{
		class = "Door",
		pos = {14, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 142,
			pos = {87, 8},
			dir = 1,
		},
	},

	-- maps[152].doors[4] = {pos={x=9, y=12}, mapIndex=142, destFacingDir=2, unknown_3_6=0, dest={x=85, y=9}}
	{
		class = "Door",
		pos = {9, 3, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 142,
			pos = {85, 9},
			dir = 2,
		},
	},

	-- maps[152].doors[5] = {pos={x=8, y=7}, mapIndex=146, destFacingDir=0, unknown_3_6=0, dest={x=23, y=12}}
	{
		class = "Door",
		pos = {8, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 146,
			pos = {23, 12},
			dir = 0,
		},
	},
}
