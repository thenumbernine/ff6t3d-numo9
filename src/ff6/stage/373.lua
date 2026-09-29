-- generated with ff6t3d/scripts/build-stages.lua


-- map 373
return {
	{
		class = "World",
		name = "generated maps #373",
		originalIndex = 373,
		size = {32, 32},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 89,
	},

	-- maps[373].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x17, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {16, 8, -1},
		animIndex = 9,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 545,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map373_npc0',
	},

	-- maps[373].treasures[0] = {pos={x=14, y=9}, flag=107, item="🧥Tabby Suit"}
	{
		class = "Treasure",
		standPos = {14, 22, -1},
		treasureFlagIndex = 107,
		items = {'🧥Tabby Suit'},
	},

	-- maps[373].touchTriggers[0] = {pos={x=20, y=17}, script={lo=61251, hi=1}}
	{
		class = "TouchTrigger",
		pos = {20, 14, 0},
		size = {1, 1, 1},
		touchID = 'map373_touch0',
	},

	-- maps[373].doors[0] = {pos={x=16, y=23}, mapIndex=375, destFacingDir=3, unknown_3_6=0, dest={x=59, y=16}}
	{
		class = "Door",
		pos = {16, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {59, 16},
			dir = 3,
		},
	},

	-- maps[373].doors[1] = {pos={x=25, y=15}, mapIndex=375, destFacingDir=0, unknown_3_6=0, dest={x=42, y=62}}
	{
		class = "Door",
		pos = {25, 16, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {42, 62},
			dir = 0,
		},
	},

	-- maps[373].doors[2] = {pos={x=18, y=9}, mapIndex=375, destFacingDir=1, unknown_3_6=0, dest={x=33, y=50}}
	{
		class = "Door",
		pos = {18, 22, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 375,
			pos = {33, 50},
			dir = 1,
		},
	},
}
