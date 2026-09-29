-- generated with ff6t3d/scripts/build-stages.lua


-- map 408 - BASEMENT 1
return {
	{
		class = "World",
		name = "generated maps #408",
		originalName = "BASEMENT 1",
		originalIndex = 408,
		size = {64, 64},
		palette = 44,
		paletteOffset = 0,
	},

	-- maps[408].npcs[0] = {script=0x21ede, palette=0x6, flag=0x39b, vramAddr=0x5e, hflip=true, masterNPC=0x1e, masterOffset=0x0, isSlave=true, x=0x34, y=0x29, speed=0x1, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {52, 22, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 923,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map408_npc0',
	},

	-- maps[408].npcs[1] = {script=0x21f49, palette=0x7, flag=0x397, vramAddr=0x49, masterNPC=0x1f, masterOffset=0x0, isSlave=true, x=0x34, y=0x29, speed=0x2, graphics=26, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {52, 22, -1},
		animIndex = 27,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 919,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map408_npc1',
	},

	-- maps[408].npcs[2] = {script=0x21ede, palette=0x6, flag=0x3a0, vramAddr=0x5e, hflip=true, masterNPC=0x1e, masterOffset=0x0, isSlave=true, x=0x1c, y=0x2b, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {28, 20, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 928,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map408_npc2',
	},

	-- maps[408].npcs[3] = {script=0x2205b, palette=0x3, flag=0x3a1, vramAddr=0x5b, masterNPC=0x00, masterOffset=0x1, isSlave=true, x=0x34, y=0x31, speed=0x1, graphics=57, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {52, 14, -1},
		animIndex = 58,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 929,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map408_npc3',
	},

	-- maps[408].treasures[0] = {pos={x=34, y=43}, flag=204, item="X-Ether"}
	{
		class = "Treasure",
		standPos = {34, 20, -1},
		treasureFlagIndex = 204,
		items = {'X-Ether'},
	},

	-- maps[408].doors[0] = {pos={x=25, y=41}, mapIndex=406, destFacingDir=0, unknown_3_6=0, dest={x=42, y=19}}
	{
		class = "Door",
		pos = {25, 22, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 406,
			pos = {42, 19},
			dir = 0,
		},
	},

	-- maps[408].doors[1] = {pos={x=36, y=52}, mapIndex=408, destFacingDir=1, unknown_3_6=0, dest={x=46, y=57}}
	{
		class = "Door",
		pos = {36, 11, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 408,
			pos = {46, 57},
			dir = 1,
		},
	},

	-- maps[408].doors[2] = {pos={x=45, y=56}, mapIndex=408, destFacingDir=3, unknown_3_6=0, dest={x=35, y=51}}
	{
		class = "Door",
		pos = {45, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 408,
			pos = {35, 51},
			dir = 3,
		},
	},
}
