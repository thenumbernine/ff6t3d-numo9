-- generated with ff6t3d/scripts/build-stages.lua


-- map 153
return {
	{
		class = "World",
		name = "generated maps #153",
		originalIndex = 153,
		size = {32, 32},
		palette = 48,
		paletteOffset = 128,
	},

	-- maps[153].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x202, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x11, speed=0x0, graphics=46, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 14, -1},
		animIndex = 47,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 514,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map153_npc0',
	},

	-- maps[153].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x217, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x09, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {8, 22, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 535,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map153_npc1',
	},

	-- maps[153].treasures[0] = {pos={x=20, y=7}, flag=56, item="Tent"}
	{
		class = "Treasure",
		standPos = {20, 24, -1},
		treasureFlagIndex = 56,
		items = {'Tent'},
	},

	-- maps[153].treasures[1] = {pos={x=21, y=7}, flag=57, item="💍Fairy Ring"}
	{
		class = "Treasure",
		standPos = {21, 24, -1},
		treasureFlagIndex = 57,
		items = {'💍Fairy Ring'},
	},

	-- maps[153].treasures[2] = {pos={x=25, y=24}, flag=58, item="Fenix Down"}
	{
		class = "Treasure",
		standPos = {25, 7, -1},
		treasureFlagIndex = 58,
		items = {'Fenix Down'},
	},

	-- maps[153].treasures[3] = {pos={x=24, y=24}, flag=59, item="💍Sniper Sight"}
	{
		class = "Treasure",
		standPos = {24, 7, -1},
		treasureFlagIndex = 59,
		items = {'💍Sniper Sight'},
	},

	-- maps[153].treasures[4] = {pos={x=23, y=24}, flag=60, item="Fenix Down"}
	{
		class = "Treasure",
		standPos = {23, 7, -1},
		treasureFlagIndex = 60,
		items = {'Fenix Down'},
	},

	-- maps[153].treasures[5] = {pos={x=22, y=24}, flag=243, monsterBattle="#342:Specter"}
	{
		class = "Treasure",
		standPos = {22, 7, -1},
		treasureFlagIndex = 243,
		eventBattleOptionsIndex = 34,
	},

	-- maps[153].touchTriggers[0] = {pos={x=23, y=29}, script={lo=43065, hi=1}}
	{
		class = "TouchTrigger",
		pos = {23, 2, 0},
		size = {1, 1, 1},
		touchID = 'map153_touch0',
	},

	-- maps[153].touchTriggers[1] = {pos={x=23, y=12}, script={lo=43045, hi=1}}
	{
		class = "TouchTrigger",
		pos = {23, 19, 0},
		size = {1, 1, 1},
		touchID = 'map153_touch1',
	},

	-- maps[153].touchTriggers[2] = {pos={x=8, y=29}, script={lo=43038, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 2, 0},
		size = {1, 1, 1},
		touchID = 'map153_touch2',
	},

	-- maps[153].touchTriggers[3] = {pos={x=5, y=25}, script={lo=47096, hi=1}}
	{
		class = "TouchTrigger",
		pos = {5, 6, 0},
		size = {1, 1, 1},
		touchID = 'map153_touch3',
	},

	-- maps[153].touchTriggers[4] = {pos={x=8, y=9}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 22, 0},
		size = {1, 1, 1},
		touchID = 'map153_touch4',
	},

	-- maps[153].touchTriggers[5] = {pos={x=8, y=11}, script={lo=41990, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 20, 0},
		size = {1, 1, 1},
		touchID = 'map153_touch5',
	},

	-- maps[153].touchTriggers[6] = {pos={x=8, y=12}, script={lo=37803, hi=1}}
	{
		class = "TouchTrigger",
		pos = {8, 19, 0},
		size = {1, 1, 1},
		touchID = 'map153_touch6',
	},

	-- maps[153].doors[0] = {pos={x=8, y=12}, mapIndex=141, destFacingDir=2, unknown_3_6=0, dest={x=48, y=9}}
	{
		class = "Door",
		pos = {8, 19, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 141,
			pos = {48, 9},
			dir = 2,
		},
	},
}
