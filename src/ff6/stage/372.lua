-- generated with ff6t3d/scripts/build-stages.lua


-- map 372
return {
	{
		class = "World",
		name = "generated maps #372",
		originalIndex = 372,
		size = {64, 64},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 89,
	},

	-- maps[372].npcs[0] = {script=0x05eb3, palette=0x5, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x32, y=0x13, speed=0x2, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {50, 44, -1},
		animIndex = 32,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 545,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map372_npc0',
	},

	-- maps[372].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x33, y=0x12, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {51, 45, -1},
		animIndex = 9,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 545,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map372_npc1',
	},

	-- maps[372].treasures[0] = {pos={x=41, y=34}, flag=106, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {41, 29, -1},
		treasureFlagIndex = 106,
		items = {'X-Potion'},
	},

	-- maps[372].doors[0] = {pos={x=15, y=40}, mapIndex=375, destFacingDir=2, unknown_3_6=0, dest={x=48, y=10}}
	{
		class = "Door",
		pos = {15, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {48, 10},
			dir = 2,
		},
	},

	-- maps[372].doors[1] = {pos={x=16, y=40}, mapIndex=375, destFacingDir=2, unknown_3_6=0, dest={x=48, y=10}}
	{
		class = "Door",
		pos = {16, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {48, 10},
			dir = 2,
		},
	},

	-- maps[372].doors[2] = {pos={x=33, y=44}, mapIndex=375, destFacingDir=1, unknown_3_6=0, dest={x=43, y=26}}
	{
		class = "Door",
		pos = {33, 19, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {43, 26},
			dir = 1,
		},
	},

	-- maps[372].doors[3] = {pos={x=39, y=33}, mapIndex=375, destFacingDir=3, unknown_3_6=0, dest={x=51, y=46}}
	{
		class = "Door",
		pos = {39, 30, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {51, 46},
			dir = 3,
		},
	},

	-- maps[372].doors[4] = {pos={x=50, y=16}, mapIndex=375, destFacingDir=2, unknown_3_6=0, dest={x=45, y=42}}
	{
		class = "Door",
		pos = {50, 47, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {45, 42},
			dir = 2,
		},
	},

	-- maps[372].doors[5] = {pos={x=51, y=16}, mapIndex=375, destFacingDir=2, unknown_3_6=0, dest={x=45, y=42}}
	{
		class = "Door",
		pos = {51, 47, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {45, 42},
			dir = 2,
		},
	},

	-- maps[372].doors[6] = {pos={x=39, y=19}, mapIndex=375, destFacingDir=2, unknown_3_6=0, dest={x=16, y=9}}
	{
		class = "Door",
		pos = {39, 44, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {16, 9},
			dir = 2,
		},
	},

	-- maps[372].doors[7] = {pos={x=40, y=19}, mapIndex=375, destFacingDir=2, unknown_3_6=0, dest={x=16, y=9}}
	{
		class = "Door",
		pos = {40, 44, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {16, 9},
			dir = 2,
		},
	},
}
