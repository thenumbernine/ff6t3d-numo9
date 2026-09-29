-- generated with ff6t3d/scripts/build-stages.lua


-- map 50
return {
	{
		class = "World",
		name = "generated maps #50",
		originalIndex = 50,
		size = {128, 64},
		palette = 51,
		paletteOffset = 128,
		randomBattleIndex = 58,
	},

	-- maps[50].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3a, y=0x11, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 46, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 777,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map50_npc0',
	},

	-- maps[50].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3a, y=0x12, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 45, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 777,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map50_npc1',
	},

	-- maps[50].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x0b, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {49, 52, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 777,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map50_npc2',
	},

	-- maps[50].npcs[3] = {script=0x05eb3, palette=0x1, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x0c, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {49, 51, -1},
		animIndex = 53,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 777,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map50_npc3',
	},

	-- maps[50].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x42, y=0x29, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {66, 22, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map50_npc4',
	},

	-- maps[50].treasures[0] = {pos={x=65, y=28}, flag=11, item="Fenix Down"}
	{
		class = "Treasure",
		standPos = {65, 35, -1},
		treasureFlagIndex = 11,
		items = {'Fenix Down'},
	},

	-- maps[50].treasures[1] = {pos={x=52, y=33}, flag=12, item="Sleeping Bag"}
	{
		class = "Treasure",
		standPos = {52, 30, -1},
		treasureFlagIndex = 12,
		items = {'Sleeping Bag'},
	},

	-- maps[50].touchTriggers[0] = {pos={x=55, y=11}, script={lo=41701, hi=2}}
	{
		class = "TouchTrigger",
		pos = {55, 52, 0},
		size = {1, 1, 1},
		touchID = 'map50_touch0',
	},

	-- maps[50].touchTriggers[1] = {pos={x=66, y=41}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {66, 22, 0},
		size = {1, 1, 1},
		touchID = 'map50_touch1',
	},

	-- maps[50].doors[0] = {pos={x=37, y=24}, mapIndex=49, destFacingDir=2, unknown_3_6=0, dest={x=111, y=12}}
	{
		class = "Door",
		pos = {37, 39, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 49,
			pos = {111, 12},
			dir = 2,
		},
	},

	-- maps[50].doors[1] = {pos={x=49, y=11}, mapIndex=51, destFacingDir=2, unknown_3_6=0, dest={x=20, y=37}}
	{
		class = "Door",
		pos = {49, 52, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 51,
			pos = {20, 37},
			dir = 2,
		},
	},

	-- maps[50].doors[2] = {pos={x=49, y=21}, mapIndex=52, destFacingDir=2, unknown_3_6=0, dest={x=105, y=55}}
	{
		class = "Door",
		pos = {49, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 52,
			pos = {105, 55},
			dir = 2,
		},
	},

	-- maps[50].doors[3] = {pos={x=79, y=58}, mapIndex=20, destFacingDir=1, unknown_3_6=0, dest={x=27, y=8}}
	{
		class = "Door",
		pos = {79, 5, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {27, 8},
			dir = 1,
		},
	},
}
