-- generated with ff6t3d/scripts/build-stages.lua


-- map 73
return {
	{
		class = "World",
		name = "generated maps #73",
		originalIndex = 73,
		size = {64, 64},
		palette = 43,
		paletteOffset = 128,
		wavyLayer3 = true,
		randomBattleIndex = 60,
	},

	-- maps[73].npcs[0] = {script=0x05eb3, palette=0x7, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2d, y=0x1b, speed=0x0, graphics=109, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {45, 36, -1},
		animIndex = 110,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map73_npc0',
	},

	-- maps[73].treasures[0] = {pos={x=52, y=14}, flag=19, item="Tincture"}
	{
		class = "Treasure",
		standPos = {52, 49, -1},
		treasureFlagIndex = 19,
		items = {'Tincture'},
	},

	-- maps[73].touchTriggers[0] = {pos={x=47, y=33}, script={lo=24458, hi=0}}
	{
		class = "TouchTrigger",
		pos = {47, 30, 0},
		size = {1, 1, 1},
		touchID = 'map73_touch0',
	},

	-- maps[73].touchTriggers[1] = {pos={x=47, y=29}, script={lo=41956, hi=1}}
	{
		class = "TouchTrigger",
		pos = {47, 34, 0},
		size = {1, 1, 1},
		touchID = 'map73_touch1',
	},

	-- maps[73].doors[0] = {pos={x=41, y=14}, mapIndex=72, destFacingDir=2, unknown_3_6=0, dest={x=4, y=5}}
	{
		class = "Door",
		pos = {41, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 72,
			pos = {4, 5},
			dir = 2,
		},
	},

	-- maps[73].doors[1] = {pos={x=55, y=32}, mapIndex=72, destFacingDir=2, unknown_3_6=0, dest={x=10, y=3}}
	{
		class = "Door",
		pos = {55, 31, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 72,
			pos = {10, 3},
			dir = 2,
		},
	},

	-- maps[73].doors[2] = {pos={x=47, y=40}, mapIndex=71, destFacingDir=2, unknown_3_6=0, dest={x=11, y=49}}
	{
		class = "Door",
		pos = {47, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 71,
			pos = {11, 49},
			dir = 2,
		},
	},
}
