-- generated with ff6t3d/scripts/build-stages.lua


-- map 96
return {
	{
		class = "World",
		name = "generated maps #96",
		originalIndex = 96,
		size = {64, 64},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 61,
	},

	-- maps[96].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 63, -1},
		animIndex = 6,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map96_npc0',
	},

	-- maps[96].treasures[0] = {pos={x=27, y=14}, flag=37, item="Tent"}
	{
		class = "Treasure",
		standPos = {27, 49, -1},
		treasureFlagIndex = 37,
		items = {'Tent'},
	},

	-- maps[96].treasures[1] = {pos={x=28, y=27}, flag=38, item="🔪Guardian"}
	{
		class = "Treasure",
		standPos = {28, 36, -1},
		treasureFlagIndex = 38,
		items = {'🔪Guardian'},
	},

	-- maps[96].touchTriggers[0] = {pos={x=16, y=22}, script={lo=33295, hi=0}}
	{
		class = "TouchTrigger",
		pos = {16, 41, 0},
		size = {1, 1, 1},
		touchID = 'map96_touch0',
	},

	-- maps[96].touchTriggers[1] = {pos={x=14, y=12}, script={lo=33362, hi=0}}
	{
		class = "TouchTrigger",
		pos = {14, 51, 0},
		size = {1, 1, 1},
		touchID = 'map96_touch1',
	},

	-- maps[96].doors[0] = {pos={x=15, y=21}, mapIndex=100, destFacingDir=0, unknown_3_6=0, dest={x=19, y=16}}
	{
		class = "Door",
		pos = {15, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {19, 16},
			dir = 0,
		},
	},

	-- maps[96].doors[1] = {pos={x=16, y=21}, mapIndex=100, destFacingDir=0, unknown_3_6=0, dest={x=19, y=16}}
	{
		class = "Door",
		pos = {16, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {19, 16},
			dir = 0,
		},
	},

	-- maps[96].doors[2] = {pos={x=22, y=21}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=44, y=24}}
	{
		class = "Door",
		pos = {22, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {44, 24},
			dir = 1,
		},
	},

	-- maps[96].doors[3] = {pos={x=29, y=25}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=51, y=33}}
	{
		class = "Door",
		pos = {29, 38, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {51, 33},
			dir = 1,
		},
	},

	-- maps[96].doors[4] = {pos={x=15, y=12}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=35, y=7}}
	{
		class = "Door",
		pos = {15, 51, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {35, 7},
			dir = 1,
		},
	},

	-- maps[96].doors[5] = {pos={x=25, y=15}, mapIndex=100, destFacingDir=0, unknown_3_6=0, dest={x=9, y=36}}
	{
		class = "Door",
		pos = {25, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {9, 36},
			dir = 0,
		},
	},

	-- maps[96].bigdoors[0] = {pos={x=12, y=8}, length=0x01, vertical=true, mapIndex=0x066, destFacingDir=0x1, unknown_3_6=0x0, dest={x=51, y=46}}
	{
		class = "Door",
		pos = {12, 54, 0},
		size = {1, 2, 1},
		doorInfo = {
			mapIndex = 102,
			pos = {51, 46},
			dir = 1,
		},
	},
}
