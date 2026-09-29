-- generated with ff6t3d/scripts/build-stages.lua


-- map 147
return {
	{
		class = "World",
		name = "generated maps #147",
		originalIndex = 147,
		size = {32, 16},
		palette = 48,
		paletteOffset = 128,
	},

	-- maps[147].npcs[0] = {script=0x1b010, palette=0x0, flag=0x201, vramAddr=0x10, masterNPC=0x10, masterOffset=0x5, masterOffsetAxis=true, x=0x06, y=0x07, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 8, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 513,
		ff6DirIndex = 1,
		ff6WalkSpeed = 0,
		npcID = 'map147_npc0',
	},

	-- maps[147].npcs[1] = {script=0x1b010, palette=0x0, flag=0x201, vramAddr=0x10, masterNPC=0x10, masterOffset=0x5, masterOffsetAxis=true, x=0x06, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 7, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 513,
		ff6DirIndex = 1,
		ff6WalkSpeed = 0,
		npcID = 'map147_npc1',
	},

	-- maps[147].npcs[2] = {script=0x16abf, palette=0x4, flag=0x2f7, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x10, y=0x06, speed=0x0, graphics=25, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {16, 9, -1},
		animIndex = 26,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 759,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map147_npc2',
	},

	-- maps[147].treasures[0] = {pos={x=5, y=5}, flag=55, item="💍Earrings"}
	{
		class = "Treasure",
		standPos = {5, 10, -1},
		treasureFlagIndex = 55,
		items = {'💍Earrings'},
	},

	-- maps[147].touchTriggers[0] = {pos={x=16, y=6}, script={lo=45076, hi=1}}
	{
		class = "TouchTrigger",
		pos = {16, 9, 0},
		size = {1, 1, 1},
		touchID = 'map147_touch0',
	},

	-- maps[147].doors[0] = {pos={x=1, y=8}, mapIndex=141, destFacingDir=3, unknown_3_6=0, dest={x=90, y=8}}
	{
		class = "Door",
		pos = {1, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 141,
			pos = {90, 8},
			dir = 3,
		},
	},

	-- maps[147].doors[1] = {pos={x=1, y=7}, mapIndex=141, destFacingDir=3, unknown_3_6=0, dest={x=90, y=8}}
	{
		class = "Door",
		pos = {1, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 141,
			pos = {90, 8},
			dir = 3,
		},
	},

	-- maps[147].doors[2] = {pos={x=26, y=8}, mapIndex=141, destFacingDir=1, unknown_3_6=0, dest={x=101, y=8}}
	{
		class = "Door",
		pos = {26, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 141,
			pos = {101, 8},
			dir = 1,
		},
	},

	-- maps[147].doors[3] = {pos={x=26, y=7}, mapIndex=141, destFacingDir=1, unknown_3_6=0, dest={x=101, y=8}}
	{
		class = "Door",
		pos = {26, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 141,
			pos = {101, 8},
			dir = 1,
		},
	},
}
