-- generated with ff6t3d/scripts/build-stages.lua


-- map 410
return {
	{
		class = "World",
		name = "generated maps #410",
		originalIndex = 410,
		size = {64, 64},
		palette = 53,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 223,
	},

	-- maps[410].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x3bc, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1e, y=0x0b, speed=0x2, graphics=69, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
	{
		class = "NPC",
		standPos = {30, 52, -1},
		animIndex = 70,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 956,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map410_npc0',
	},

	-- maps[410].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x25, y=0x11, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {37, 46, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map410_npc1',
	},

	-- maps[410].treasures[0] = {pos={x=10, y=17}, flag=226, item="💍Hero Ring"}
	{
		class = "Treasure",
		standPos = {10, 46, -1},
		treasureFlagIndex = 226,
		items = {'💍Hero Ring'},
	},

	-- maps[410].treasures[1] = {pos={x=7, y=42}, flag=241, item="🛡️Aegis Shld"}
	{
		class = "Treasure",
		standPos = {7, 21, -1},
		treasureFlagIndex = 241,
		items = {'🛡️Aegis Shld'},
	},

	-- maps[410].treasures[2] = {pos={x=38, y=12}, flag=225, item="🧥Nutkin Suit"}
	{
		class = "Treasure",
		standPos = {38, 51, -1},
		treasureFlagIndex = 225,
		items = {'🧥Nutkin Suit'},
	},

	-- maps[410].treasures[3] = {pos={x=49, y=12}, flag=235, item="💍Gauntlet"}
	{
		class = "Treasure",
		standPos = {49, 51, -1},
		treasureFlagIndex = 235,
		items = {'💍Gauntlet'},
	},

	-- maps[410].touchTriggers[0] = {pos={x=8, y=14}, script={lo=5016, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 49, 0},
		size = {1, 1, 1},
		touchID = 'map410_touch0',
	},

	-- maps[410].touchTriggers[1] = {pos={x=43, y=23}, script={lo=5062, hi=2}}
	{
		class = "TouchTrigger",
		pos = {43, 40, 0},
		size = {1, 1, 1},
		touchID = 'map410_touch1',
	},

	-- maps[410].touchTriggers[2] = {pos={x=31, y=18}, script={lo=6258, hi=2}}
	{
		class = "TouchTrigger",
		pos = {31, 45, 0},
		size = {1, 1, 1},
		touchID = 'map410_touch2',
	},

	-- maps[410].touchTriggers[3] = {pos={x=37, y=17}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {37, 46, 0},
		size = {1, 1, 1},
		touchID = 'map410_touch3',
	},

	-- maps[410].doors[0] = {pos={x=29, y=28}, mapIndex=293, destFacingDir=2, unknown_3_6=0, dest={x=29, y=47}}
	{
		class = "Door",
		pos = {29, 35, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 293,
			pos = {29, 47},
			dir = 2,
		},
	},

	-- maps[410].doors[1] = {pos={x=43, y=25}, mapIndex=410, destFacingDir=2, unknown_3_6=0, dest={x=30, y=37}}
	{
		class = "Door",
		pos = {43, 38, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 410,
			pos = {30, 37},
			dir = 2,
		},
	},

	-- maps[410].doors[2] = {pos={x=48, y=28}, mapIndex=410, destFacingDir=2, unknown_3_6=0, dest={x=36, y=38}}
	{
		class = "Door",
		pos = {48, 35, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 410,
			pos = {36, 38},
			dir = 2,
		},
	},

	-- maps[410].doors[3] = {pos={x=30, y=36}, mapIndex=410, destFacingDir=0, unknown_3_6=0, dest={x=43, y=23}}
	{
		class = "Door",
		pos = {30, 27, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 410,
			pos = {43, 23},
			dir = 0,
		},
	},

	-- maps[410].doors[4] = {pos={x=36, y=37}, mapIndex=410, destFacingDir=0, unknown_3_6=0, dest={x=48, y=27}}
	{
		class = "Door",
		pos = {36, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 410,
			pos = {48, 27},
			dir = 0,
		},
	},

	-- maps[410].doors[5] = {pos={x=30, y=47}, mapIndex=410, destFacingDir=2, unknown_3_6=0, dest={x=3, y=15}}
	{
		class = "Door",
		pos = {30, 16, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 410,
			pos = {3, 15},
			dir = 2,
		},
	},

	-- maps[410].doors[6] = {pos={x=36, y=47}, mapIndex=410, destFacingDir=2, unknown_3_6=0, dest={x=8, y=11}}
	{
		class = "Door",
		pos = {36, 16, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 410,
			pos = {8, 11},
			dir = 2,
		},
	},

	-- maps[410].doors[7] = {pos={x=3, y=14}, mapIndex=410, destFacingDir=0, unknown_3_6=0, dest={x=30, y=46}}
	{
		class = "Door",
		pos = {3, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 410,
			pos = {30, 46},
			dir = 0,
		},
	},

	-- maps[410].doors[8] = {pos={x=8, y=10}, mapIndex=410, destFacingDir=0, unknown_3_6=0, dest={x=36, y=46}}
	{
		class = "Door",
		pos = {8, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 410,
			pos = {36, 46},
			dir = 0,
		},
	},

	-- maps[410].doors[9] = {pos={x=12, y=19}, mapIndex=339, destFacingDir=1, unknown_3_6=0, dest={x=31, y=12}}
	{
		class = "Door",
		pos = {12, 44, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 339,
			pos = {31, 12},
			dir = 1,
		},
	},
}
