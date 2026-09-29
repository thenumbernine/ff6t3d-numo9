-- generated with ff6t3d/scripts/build-stages.lua


-- map 68
return {
	{
		class = "World",
		name = "generated maps #68",
		originalIndex = 68,
		size = {64, 64},
		palette = 43,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 138,
	},

	-- maps[68].npcs[0] = {script=0x07775, palette=0x4, flag=0x098, vramAddr=0x75, masterNPC=0x17, masterOffset=0x3, x=0x0e, y=0x24, speed=0x2, graphics=46, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 27, -1},
		animIndex = 47,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 152,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map68_npc0',
	},

	-- maps[68].treasures[0] = {pos={x=3, y=18}, flag=18, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {3, 45, -1},
		treasureFlagIndex = 18,
		items = {'X-Potion'},
	},

	-- maps[68].treasures[1] = {pos={x=33, y=23}, flag=97, item="Ether"}
	{
		class = "Treasure",
		standPos = {33, 40, -1},
		treasureFlagIndex = 97,
		items = {'Ether'},
	},

	-- maps[68].doors[0] = {pos={x=55, y=57}, mapIndex=68, destFacingDir=2, unknown_3_6=0, dest={x=14, y=34}}
	{
		class = "Door",
		pos = {55, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 68,
			pos = {14, 34},
			dir = 2,
		},
	},

	-- maps[68].doors[1] = {pos={x=61, y=57}, mapIndex=68, destFacingDir=2, unknown_3_6=0, dest={x=17, y=21}}
	{
		class = "Door",
		pos = {61, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 68,
			pos = {17, 21},
			dir = 2,
		},
	},

	-- maps[68].doors[2] = {pos={x=10, y=2}, mapIndex=90, destFacingDir=0, unknown_3_6=0, dest={x=55, y=31}}
	{
		class = "Door",
		pos = {10, 61, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 90,
			pos = {55, 31},
			dir = 0,
		},
	},

	-- maps[68].doors[3] = {pos={x=4, y=4}, mapIndex=90, destFacingDir=0, unknown_3_6=0, dest={x=41, y=13}}
	{
		class = "Door",
		pos = {4, 59, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 90,
			pos = {41, 13},
			dir = 0,
		},
	},

	-- maps[68].doors[4] = {pos={x=17, y=20}, mapIndex=68, destFacingDir=0, unknown_3_6=0, dest={x=61, y=56}}
	{
		class = "Door",
		pos = {17, 43, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 68,
			pos = {61, 56},
			dir = 0,
		},
	},

	-- maps[68].doors[5] = {pos={x=14, y=33}, mapIndex=68, destFacingDir=0, unknown_3_6=0, dest={x=55, y=56}}
	{
		class = "Door",
		pos = {14, 30, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 68,
			pos = {55, 56},
			dir = 0,
		},
	},

	-- maps[68].doors[6] = {pos={x=16, y=43}, mapIndex=1, destFacingDir=2, unknown_3_6=0, dest={x=106, y=99}}
	{
		class = "Door",
		pos = {16, 20, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 1,
			pos = {106, 99},
			dir = 2,
		},
	},
}
