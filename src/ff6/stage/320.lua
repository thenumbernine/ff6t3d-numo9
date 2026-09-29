-- generated with ff6t3d/scripts/build-stages.lua


-- map 320
return {
	{
		class = "World",
		name = "generated maps #320",
		originalIndex = 320,
		size = {32, 32},
		palette = 51,
		paletteOffset = 128,
		randomBattleIndex = 182,
	},

	-- maps[320].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x08, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {6, 23, -1},
		animIndex = 95,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 759,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map320_npc0',
	},

	-- maps[320].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x244, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x16, speed=0x0, graphics=2, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 9, -1},
		animIndex = 3,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 580,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map320_npc1',
	},

	-- maps[320].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x244, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x08, speed=0x0, graphics=14, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {5, 23, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 580,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map320_npc2',
	},

	-- maps[320].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x244, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x08, speed=0x0, graphics=14, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 23, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 580,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map320_npc3',
	},

	-- maps[320].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x244, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x08, speed=0x0, graphics=14, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 23, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 580,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map320_npc4',
	},

	-- maps[320].touchTriggers[0] = {pos={x=22, y=24}, script={lo=38049, hi=1}}
	{
		class = "TouchTrigger",
		pos = {22, 7, 0},
		size = {1, 1, 1},
		touchID = 'map320_touch0',
	},

	-- maps[320].doors[0] = {pos={x=6, y=22}, mapIndex=319, destFacingDir=2, unknown_3_6=0, dest={x=6, y=8}}
	{
		class = "Door",
		pos = {6, 9, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 319,
			pos = {6, 8},
			dir = 2,
		},
	},

	-- maps[320].doors[1] = {pos={x=18, y=13}, mapIndex=319, destFacingDir=2, unknown_3_6=0, dest={x=6, y=8}}
	{
		class = "Door",
		pos = {18, 18, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 319,
			pos = {6, 8},
			dir = 2,
		},
	},

	-- maps[320].doors[2] = {pos={x=22, y=25}, mapIndex=319, destFacingDir=3, unknown_3_6=0, dest={x=24, y=25}}
	{
		class = "Door",
		pos = {22, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 319,
			pos = {24, 25},
			dir = 3,
		},
	},
}
