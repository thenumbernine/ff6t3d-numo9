-- generated with ff6t3d/scripts/build-stages.lua


-- map 179 - MT. ZOZO
return {
	{
		class = "World",
		name = "generated maps #179",
		originalName = "MT. ZOZO",
		originalIndex = 179,
		size = {64, 64},
		palette = 45,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 160,
	},

	-- maps[179].npcs[0] = {script=0x243cd, palette=0x0, flag=0x386, vramAddr=0x4d, hflip=true, masterNPC=0x03, masterOffset=0x2, isSlave=true, x=0x2f, y=0x06, speed=0x3, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {47, 57, -1},
		animIndex = 58,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 902,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map179_npc0',
	},

	-- maps[179].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x28, y=0x0f, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {40, 48, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map179_npc1',
	},

	-- maps[179].treasures[0] = {pos={x=19, y=30}, flag=162, item="🪖Red Cap"}
	{
		class = "Treasure",
		standPos = {19, 33, -1},
		treasureFlagIndex = 162,
		items = {'🪖Red Cap'},
	},

	-- maps[179].treasures[1] = {pos={x=11, y=21}, flag=163, item="🛡️Ice Shld"}
	{
		class = "Treasure",
		standPos = {11, 42, -1},
		treasureFlagIndex = 163,
		items = {'🛡️Ice Shld'},
	},

	-- maps[179].treasures[2] = {pos={x=13, y=16}, flag=164, item="🛡️Aegis Shld"}
	{
		class = "Treasure",
		standPos = {13, 47, -1},
		treasureFlagIndex = 164,
		items = {'🛡️Aegis Shld'},
	},

	-- maps[179].treasures[3] = {pos={x=3, y=51}, flag=165, item="🛡️Thunder Shld"}
	{
		class = "Treasure",
		standPos = {3, 12, -1},
		treasureFlagIndex = 165,
		items = {'🛡️Thunder Shld'},
	},

	-- maps[179].touchTriggers[0] = {pos={x=48, y=11}, script={lo=17250, hi=2}}
	{
		class = "TouchTrigger",
		pos = {48, 52, 0},
		size = {1, 1, 1},
		touchID = 'map179_touch0',
	},

	-- maps[179].touchTriggers[1] = {pos={x=40, y=15}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {40, 48, 0},
		size = {1, 1, 1},
		touchID = 'map179_touch1',
	},

	-- maps[179].doors[0] = {pos={x=25, y=30}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=49, y=32}}
	{
		class = "Door",
		pos = {25, 33, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 221,
			pos = {49, 32},
			dir = 2,
		},
	},

	-- maps[179].doors[1] = {pos={x=11, y=10}, mapIndex=177, destFacingDir=3, unknown_3_6=0, dest={x=7, y=5}}
	{
		class = "Door",
		pos = {11, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 177,
			pos = {7, 5},
			dir = 3,
		},
	},

	-- maps[179].doors[2] = {pos={x=18, y=5}, mapIndex=176, destFacingDir=3, unknown_3_6=0, dest={x=35, y=15}}
	{
		class = "Door",
		pos = {18, 58, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 176,
			pos = {35, 15},
			dir = 3,
		},
	},

	-- maps[179].doors[3] = {pos={x=56, y=16}, mapIndex=176, destFacingDir=1, unknown_3_6=0, dest={x=9, y=12}}
	{
		class = "Door",
		pos = {56, 47, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 176,
			pos = {9, 12},
			dir = 1,
		},
	},

	-- maps[179].doors[4] = {pos={x=51, y=40}, mapIndex=178, destFacingDir=1, unknown_3_6=0, dest={x=10, y=11}}
	{
		class = "Door",
		pos = {51, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 178,
			pos = {10, 11},
			dir = 1,
		},
	},
}
