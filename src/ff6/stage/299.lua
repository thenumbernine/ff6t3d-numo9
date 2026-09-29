-- generated with ff6t3d/scripts/build-stages.lua


-- map 299 - BASEMENT 2
return {
	{
		class = "World",
		name = "generated maps #299",
		originalName = "BASEMENT 2",
		originalIndex = 299,
		size = {128, 64},
		palette = 61,
		paletteOffset = 0,
		allowWarp = true,
		wavyLayer3 = true,
		randomBattleIndex = 150,
	},

	-- maps[299].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x64, y=0x0d, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {100, 50, -1},
		animIndex = 95,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map299_npc0',
	},

	-- maps[299].npcs[1] = {script=0x05eb3, palette=0x7, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x38, y=0x13, speed=0x1, graphics=109, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {56, 44, -1},
		animIndex = 110,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map299_npc1',
	},

	-- maps[299].treasures[0] = {pos={x=43, y=42}, flag=156, item="🪖Genji Helmet"}
	{
		class = "Treasure",
		standPos = {43, 21, -1},
		treasureFlagIndex = 156,
		items = {'🪖Genji Helmet'},
	},

	-- maps[299].treasures[1] = {pos={x=9, y=59}, flag=157, item="🧥Crystal Mail"}
	{
		class = "Treasure",
		standPos = {9, 4, -1},
		treasureFlagIndex = 157,
		items = {'🧥Crystal Mail'},
	},

	-- maps[299].touchTriggers[0] = {pos={x=28, y=43}, script={lo=16803, hi=0}}
	{
		class = "TouchTrigger",
		pos = {28, 20, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch0',
	},

	-- maps[299].touchTriggers[1] = {pos={x=100, y=7}, script={lo=17245, hi=0}}
	{
		class = "TouchTrigger",
		pos = {100, 56, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch1',
	},

	-- maps[299].touchTriggers[2] = {pos={x=100, y=14}, script={lo=17137, hi=0}}
	{
		class = "TouchTrigger",
		pos = {100, 49, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch2',
	},

	-- maps[299].touchTriggers[3] = {pos={x=56, y=14}, script={lo=16942, hi=0}}
	{
		class = "TouchTrigger",
		pos = {56, 49, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch3',
	},

	-- maps[299].touchTriggers[4] = {pos={x=56, y=20}, script={lo=16985, hi=0}}
	{
		class = "TouchTrigger",
		pos = {56, 43, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch4',
	},

	-- maps[299].touchTriggers[5] = {pos={x=75, y=43}, script={lo=16371, hi=0}}
	{
		class = "TouchTrigger",
		pos = {75, 20, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch5',
	},

	-- maps[299].touchTriggers[6] = {pos={x=75, y=38}, script={lo=16388, hi=0}}
	{
		class = "TouchTrigger",
		pos = {75, 25, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch6',
	},

	-- maps[299].touchTriggers[7] = {pos={x=79, y=38}, script={lo=16405, hi=0}}
	{
		class = "TouchTrigger",
		pos = {79, 25, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch7',
	},

	-- maps[299].touchTriggers[8] = {pos={x=79, y=43}, script={lo=16422, hi=0}}
	{
		class = "TouchTrigger",
		pos = {79, 20, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch8',
	},

	-- maps[299].touchTriggers[9] = {pos={x=12, y=39}, script={lo=16439, hi=0}}
	{
		class = "TouchTrigger",
		pos = {12, 24, 0},
		size = {1, 1, 1},
		touchID = 'map299_touch9',
	},

	-- maps[299].doors[0] = {pos={x=37, y=10}, mapIndex=298, destFacingDir=0, unknown_3_6=0, dest={x=13, y=23}}
	{
		class = "Door",
		pos = {37, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 298,
			pos = {13, 23},
			dir = 0,
		},
	},

	-- maps[299].doors[1] = {pos={x=30, y=17}, mapIndex=299, destFacingDir=0, unknown_3_6=0, dest={x=12, y=43}}
	{
		class = "Door",
		pos = {30, 46, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {12, 43},
			dir = 0,
		},
	},

	-- maps[299].doors[2] = {pos={x=12, y=44}, mapIndex=299, destFacingDir=2, unknown_3_6=0, dest={x=30, y=19}}
	{
		class = "Door",
		pos = {12, 19, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {30, 19},
			dir = 2,
		},
	},

	-- maps[299].doors[3] = {pos={x=44, y=17}, mapIndex=299, destFacingDir=0, unknown_3_6=0, dest={x=28, y=47}}
	{
		class = "Door",
		pos = {44, 46, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {28, 47},
			dir = 0,
		},
	},

	-- maps[299].doors[4] = {pos={x=28, y=48}, mapIndex=299, destFacingDir=2, unknown_3_6=0, dest={x=44, y=19}}
	{
		class = "Door",
		pos = {28, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {44, 19},
			dir = 2,
		},
	},

	-- maps[299].doors[5] = {pos={x=29, y=27}, mapIndex=299, destFacingDir=2, unknown_3_6=0, dest={x=11, y=57}}
	{
		class = "Door",
		pos = {29, 36, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {11, 57},
			dir = 2,
		},
	},

	-- maps[299].doors[6] = {pos={x=11, y=55}, mapIndex=299, destFacingDir=0, unknown_3_6=0, dest={x=29, y=26}}
	{
		class = "Door",
		pos = {11, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {29, 26},
			dir = 0,
		},
	},

	-- maps[299].doors[7] = {pos={x=37, y=22}, mapIndex=299, destFacingDir=2, unknown_3_6=0, dest={x=56, y=12}}
	{
		class = "Door",
		pos = {37, 41, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {56, 12},
			dir = 2,
		},
	},

	-- maps[299].doors[8] = {pos={x=56, y=21}, mapIndex=300, destFacingDir=2, unknown_3_6=0, dest={x=69, y=8}}
	{
		class = "Door",
		pos = {56, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 300,
			pos = {69, 8},
			dir = 2,
		},
	},

	-- maps[299].doors[9] = {pos={x=56, y=10}, mapIndex=299, destFacingDir=0, unknown_3_6=0, dest={x=37, y=21}}
	{
		class = "Door",
		pos = {56, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {37, 21},
			dir = 0,
		},
	},

	-- maps[299].doors[10] = {pos={x=45, y=27}, mapIndex=299, destFacingDir=2, unknown_3_6=0, dest={x=43, y=40}}
	{
		class = "Door",
		pos = {45, 36, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {43, 40},
			dir = 2,
		},
	},

	-- maps[299].doors[11] = {pos={x=43, y=38}, mapIndex=299, destFacingDir=0, unknown_3_6=0, dest={x=45, y=26}}
	{
		class = "Door",
		pos = {43, 25, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {45, 26},
			dir = 0,
		},
	},

	-- maps[299].doors[12] = {pos={x=17, y=61}, mapIndex=300, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=37, y=58}}
	{
		class = "Door",
		pos = {17, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 300,
			pos = {37, 58},
			dir = 1,
			showDestName = true,
		},
	},

	-- maps[299].doors[13] = {pos={x=28, y=38}, mapIndex=300, destFacingDir=0, unknown_3_6=0, dest={x=61, y=44}}
	{
		class = "Door",
		pos = {28, 25, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 300,
			pos = {61, 44},
			dir = 0,
		},
	},

	-- maps[299].doors[14] = {pos={x=61, y=45}, mapIndex=299, destFacingDir=2, unknown_3_6=0, dest={x=28, y=40}}
	{
		class = "Door",
		pos = {61, 18, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 299,
			pos = {28, 40},
			dir = 2,
		},
	},

	-- maps[299].doors[15] = {pos={x=77, y=32}, mapIndex=300, destFacingDir=0, unknown_3_6=0, dest={x=69, y=16}}
	{
		class = "Door",
		pos = {77, 31, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 300,
			pos = {69, 16},
			dir = 0,
		},
	},

	-- maps[299].doors[16] = {pos={x=100, y=29}, mapIndex=300, destFacingDir=2, unknown_3_6=0, dest={x=122, y=9}}
	{
		class = "Door",
		pos = {100, 34, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 300,
			pos = {122, 9},
			dir = 2,
		},
	},
}
