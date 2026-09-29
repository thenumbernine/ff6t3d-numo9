-- generated with ff6t3d/scripts/build-stages.lua


-- map 311
return {
	{
		class = "World",
		name = "generated maps #311",
		originalIndex = 311,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
		showTimer = true,
		randomBattleIndex = 128,
	},

	-- maps[311].npcs[0] = {script=0x2d3ca, palette=0x5, flag=0x367, vramAddr=0x4a, hflip=true, masterNPC=0x13, masterOffset=0x6, isSlave=true, x=0x7c, y=0x36, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {124, 9, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 871,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map311_npc0',
	},

	-- maps[311].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x36d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x75, y=0x0a, speed=0x2, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {117, 53, -1},
		animIndex = 39,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 877,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map311_npc1',
	},

	-- maps[311].treasures[0] = {pos={x=123, y=43}, flag=142, item="🪄Heal Rod"}
	{
		class = "Treasure",
		standPos = {123, 20, -1},
		treasureFlagIndex = 142,
		items = {'🪄Heal Rod'},
	},

	-- maps[311].treasures[1] = {pos={x=104, y=43}, flag=143, item="Tincture"}
	{
		class = "Treasure",
		standPos = {104, 20, -1},
		treasureFlagIndex = 143,
		items = {'Tincture'},
	},

	-- maps[311].treasures[2] = {pos={x=102, y=49}, flag=144, monsterBattle="#192:Pm Stalker x4"}
	{
		class = "Treasure",
		standPos = {102, 14, -1},
		treasureFlagIndex = 144,
		eventBattleOptionsIndex = 150,
	},

	-- maps[311].treasures[3] = {pos={x=112, y=49}, flag=145, item="🪄Pearl Rod"}
	{
		class = "Treasure",
		standPos = {112, 14, -1},
		treasureFlagIndex = 145,
		items = {'🪄Pearl Rod'},
	},

	-- maps[311].treasures[4] = {pos={x=103, y=58}, flag=146, item="💍Hyper Wrist"}
	{
		class = "Treasure",
		standPos = {103, 5, -1},
		treasureFlagIndex = 146,
		items = {'💍Hyper Wrist'},
	},

	-- maps[311].treasures[5] = {pos={x=125, y=12}, flag=147, item="Magicite"}
	{
		class = "Treasure",
		standPos = {125, 51, -1},
		treasureFlagIndex = 147,
		items = {'Magicite'},
	},

	-- maps[311].treasures[6] = {pos={x=111, y=12}, flag=148, monsterBattle="#192:Pm Stalker x4"}
	{
		class = "Treasure",
		standPos = {111, 51, -1},
		treasureFlagIndex = 148,
		eventBattleOptionsIndex = 150,
	},

	-- maps[311].treasures[7] = {pos={x=118, y=26}, flag=149, item="🗡️Drainer"}
	{
		class = "Treasure",
		standPos = {118, 37, -1},
		treasureFlagIndex = 149,
		items = {'🗡️Drainer'},
	},

	-- maps[311].touchTriggers[0] = {pos={x=123, y=61}, script={lo=23641, hi=2}}
	{
		class = "TouchTrigger",
		pos = {123, 2, 0},
		size = {1, 1, 1},
		touchID = 'map311_touch0',
	},

	-- maps[311].touchTriggers[1] = {pos={x=117, y=12}, script={lo=22872, hi=2}}
	{
		class = "TouchTrigger",
		pos = {117, 51, 0},
		size = {1, 1, 1},
		touchID = 'map311_touch1',
	},

	-- maps[311].doors[0] = {pos={x=102, y=53}, mapIndex=311, destFacingDir=3, unknown_3_6=0, dest={x=125, y=23}}
	{
		class = "Door",
		pos = {102, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 311,
			pos = {125, 23},
			dir = 3,
		},
	},

	-- maps[311].doors[1] = {pos={x=126, y=22}, mapIndex=311, destFacingDir=1, unknown_3_6=0, dest={x=103, y=52}}
	{
		class = "Door",
		pos = {126, 41, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 311,
			pos = {103, 52},
			dir = 1,
		},
	},
}
