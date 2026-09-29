-- generated with ff6t3d/scripts/build-stages.lua


-- map 90
return {
	{
		class = "World",
		name = "generated maps #90",
		originalIndex = 90,
		size = {64, 64},
		palette = 43,
		paletteOffset = 128,
		allowWarp = true,
		wavyLayer3 = true,
		randomBattleIndex = 140,
	},

	-- maps[90].npcs[0] = {script=0x05eb3, palette=0x7, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2d, y=0x1b, speed=0x0, graphics=109, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {45, 36, -1},
		animIndex = 110,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map90_npc0',
	},

	-- maps[90].npcs[1] = {script=0x0927e, palette=0x3, flag=0x07f, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x2f, y=0x20, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {47, 31, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 127,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map90_npc1',
	},

	-- maps[90].npcs[2] = {script=0x0927e, palette=0x3, flag=0x07f, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x2e, y=0x1f, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {46, 32, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 127,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map90_npc2',
	},

	-- maps[90].npcs[3] = {script=0x0927e, palette=0x3, flag=0x07f, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x2e, y=0x20, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {46, 31, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 127,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map90_npc3',
	},

	-- maps[90].npcs[4] = {script=0x0927e, palette=0x3, flag=0x07f, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x31, y=0x1f, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {49, 32, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 127,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map90_npc4',
	},

	-- maps[90].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x07f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2f, y=0x23, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {47, 28, -1},
		animIndex = 5,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 127,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map90_npc5',
	},

	-- maps[90].npcs[6] = {script=0x05eb3, palette=0x4, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x30, y=0x22, speed=0x2, graphics=46, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {48, 29, -1},
		animIndex = 47,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map90_npc6',
	},

	-- maps[90].treasures[0] = {pos={x=52, y=14}, flag=19, item="💍Hero Ring"}
	{
		class = "Treasure",
		standPos = {52, 49, -1},
		treasureFlagIndex = 19,
		items = {'💍Hero Ring'},
	},

	-- maps[90].touchTriggers[0] = {pos={x=47, y=29}, script={lo=30387, hi=0}}
	{
		class = "TouchTrigger",
		pos = {47, 34, 0},
		size = {1, 1, 1},
		touchID = 'map90_touch0',
	},

	-- maps[90].touchTriggers[1] = {pos={x=47, y=25}, script={lo=30410, hi=0}}
	{
		class = "TouchTrigger",
		pos = {47, 38, 0},
		size = {1, 1, 1},
		touchID = 'map90_touch1',
	},

	-- maps[90].touchTriggers[2] = {pos={x=55, y=31}, script={lo=30433, hi=0}}
	{
		class = "TouchTrigger",
		pos = {55, 32, 0},
		size = {1, 1, 1},
		touchID = 'map90_touch2',
	},

	-- maps[90].doors[0] = {pos={x=41, y=14}, mapIndex=68, destFacingDir=2, unknown_3_6=0, dest={x=4, y=5}}
	{
		class = "Door",
		pos = {41, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 68,
			pos = {4, 5},
			dir = 2,
		},
	},

	-- maps[90].doors[1] = {pos={x=55, y=32}, mapIndex=68, destFacingDir=2, unknown_3_6=0, dest={x=10, y=3}}
	{
		class = "Door",
		pos = {55, 31, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 68,
			pos = {10, 3},
			dir = 2,
		},
	},

	-- maps[90].doors[2] = {pos={x=47, y=24}, mapIndex=92, destFacingDir=0, unknown_3_6=0, dest={x=68, y=12}}
	{
		class = "Door",
		pos = {47, 39, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 92,
			pos = {68, 12},
			dir = 0,
		},
	},
}
