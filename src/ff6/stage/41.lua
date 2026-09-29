-- generated with ff6t3d/scripts/build-stages.lua


-- map 41
return {
	{
		class = "World",
		name = "generated maps #41",
		originalIndex = 41,
		size = {128, 64},
		palette = 51,
		paletteOffset = 128,
		randomBattleIndex = 57,
	},

	-- maps[41].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2a, y=0x04, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {42, 59, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 772,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map41_npc0',
	},

	-- maps[41].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x16, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {33, 41, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map41_npc1',
	},

	-- maps[41].touchTriggers[0] = {pos={x=42, y=9}, script={lo=40483, hi=2}}
	{
		class = "TouchTrigger",
		pos = {42, 54, 0},
		size = {1, 1, 1},
		touchID = 'map41_touch0',
	},

	-- maps[41].touchTriggers[1] = {pos={x=38, y=34}, script={lo=40746, hi=2}}
	{
		class = "TouchTrigger",
		pos = {38, 29, 0},
		size = {1, 1, 1},
		touchID = 'map41_touch1',
	},

	-- maps[41].touchTriggers[2] = {pos={x=42, y=5}, script={lo=40759, hi=2}}
	{
		class = "TouchTrigger",
		pos = {42, 58, 0},
		size = {1, 1, 1},
		touchID = 'map41_touch2',
	},

	-- maps[41].touchTriggers[3] = {pos={x=33, y=22}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {33, 41, 0},
		size = {1, 1, 1},
		touchID = 'map41_touch3',
	},

	-- maps[41].doors[0] = {pos={x=57, y=11}, mapIndex=43, destFacingDir=3, unknown_3_6=0, dest={x=112, y=45}}
	{
		class = "Door",
		pos = {57, 52, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 43,
			pos = {112, 45},
			dir = 3,
		},
	},

	-- maps[41].doors[1] = {pos={x=57, y=21}, mapIndex=41, destFacingDir=0, unknown_3_6=0, dest={x=25, y=58}}
	{
		class = "Door",
		pos = {57, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 41,
			pos = {25, 58},
			dir = 0,
		},
	},

	-- maps[41].doors[2] = {pos={x=25, y=59}, mapIndex=41, destFacingDir=2, unknown_3_6=0, dest={x=57, y=23}}
	{
		class = "Door",
		pos = {25, 4, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 41,
			pos = {57, 23},
			dir = 2,
		},
	},

	-- maps[41].doors[3] = {pos={x=18, y=51}, mapIndex=21, destFacingDir=3, unknown_3_6=0, dest={x=36, y=25}}
	{
		class = "Door",
		pos = {18, 12, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 21,
			pos = {36, 25},
			dir = 3,
		},
	},

	-- maps[41].doors[4] = {pos={x=107, y=12}, mapIndex=21, destFacingDir=3, unknown_3_6=0, dest={x=23, y=10}}
	{
		class = "Door",
		pos = {107, 51, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 21,
			pos = {23, 10},
			dir = 3,
		},
	},

	-- maps[41].doors[5] = {pos={x=117, y=12}, mapIndex=21, destFacingDir=1, unknown_3_6=0, dest={x=32, y=10}}
	{
		class = "Door",
		pos = {117, 51, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 21,
			pos = {32, 10},
			dir = 1,
		},
	},

	-- maps[41].doors[6] = {pos={x=7, y=34}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=15, y=57}}
	{
		class = "Door",
		pos = {7, 29, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {15, 57},
			dir = 2,
		},
	},

	-- maps[41].doors[7] = {pos={x=21, y=9}, mapIndex=20, destFacingDir=1, unknown_3_6=0, dest={x=23, y=44}}
	{
		class = "Door",
		pos = {21, 54, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {23, 44},
			dir = 1,
		},
	},

	-- maps[41].bigdoors[0] = {pos={x=41, y=4}, length=0x02, mapIndex=0x02a, destFacingDir=0x0, unknown_3_6=0x0, dest={x=86, y=28}}
	{
		class = "Door",
		pos = {41, 59, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 42,
			pos = {86, 28},
			dir = 0,
		},
	},
}
