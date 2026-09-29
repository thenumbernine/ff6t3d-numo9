-- generated with ff6t3d/scripts/build-stages.lua


-- map 200 - AUCTION HOUSE
return {
	{
		class = "World",
		name = "generated maps #200",
		originalName = "AUCTION HOUSE",
		originalIndex = 200,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[200].npcs[0] = {script=0x145c5, palette=0x1, flag=0x000, vramAddr=0x45, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0f, y=0x14, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 43, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map200_npc0',
	},

	-- maps[200].npcs[1] = {script=0x145c9, palette=0x1, flag=0x000, vramAddr=0x49, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0b, y=0x12, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 45, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map200_npc1',
	},

	-- maps[200].npcs[2] = {script=0x145d7, palette=0x1, flag=0x000, vramAddr=0x57, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0a, y=0x14, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {10, 43, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map200_npc2',
	},

	-- maps[200].npcs[3] = {script=0x145ef, palette=0x0, flag=0x000, vramAddr=0x6f, hflip=true, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, x=0x0d, y=0x12, speed=0x0, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {13, 45, -1},
		animIndex = 38,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 0,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map200_npc3',
	},

	-- maps[200].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x1f9, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x0e, speed=0x0, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 49, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 505,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map200_npc4',
	},

	-- maps[200].npcs[5] = {script=0x14e43, palette=0x3, flag=0x1fa, vramAddr=0x43, masterNPC=0x0e, masterOffset=0x2, masterOffsetAxis=true, x=0x12, y=0x14, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {18, 43, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 506,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map200_npc5',
	},

	-- maps[200].npcs[6] = {script=0x14e35, palette=0x3, flag=0x000, vramAddr=0x35, masterNPC=0x0e, masterOffset=0x2, masterOffsetAxis=true, x=0x0c, y=0x14, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 43, -1},
		animIndex = 38,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 0,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map200_npc6',
	},

	-- maps[200].npcs[7] = {script=0x05eb3, palette=0x0, flag=0x1f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {17, 49, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 503,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		eventVehicle = 1,
		vehicleHideRider = true,
		npcID = 'map200_npc7',
	},

	-- maps[200].npcs[8] = {script=0x05eb3, palette=0x4, flag=0x1f5, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=81, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x1}
	{
		class = "NPC",
		standPos = {17, 49, -1},
		animIndex = 82,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 501,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc8',
	},

	-- maps[200].npcs[9] = {script=0x15ec9, palette=0x4, flag=0x1f6, vramAddr=0x49, hflip=true, masterNPC=0x1e, masterOffset=0x2, masterOffsetAxis=true, x=0x11, y=0x12, speed=0x2, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {17, 45, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 502,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc9',
	},

	-- maps[200].npcs[10] = {script=0x15ed4, palette=0x3, flag=0x1f6, vramAddr=0x54, hflip=true, masterNPC=0x1e, masterOffset=0x2, masterOffsetAxis=true, x=0x10, y=0x12, speed=0x2, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {16, 45, -1},
		animIndex = 39,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 502,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc10',
	},

	-- maps[200].npcs[11] = {script=0x14e47, palette=0x1, flag=0x000, vramAddr=0x47, masterNPC=0x0e, masterOffset=0x2, masterOffsetAxis=true, x=0x13, y=0x18, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {19, 39, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map200_npc11',
	},

	-- maps[200].npcs[12] = {script=0x05eb3, palette=0x2, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x0d, speed=0x2, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
	{
		class = "NPC",
		standPos = {16, 50, -1},
		animIndex = 34,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc12',
	},

	-- maps[200].npcs[13] = {script=0x05eb3, palette=0x2, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x0d, speed=0x2, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
	{
		class = "NPC",
		standPos = {18, 50, -1},
		animIndex = 34,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc13',
	},

	-- maps[200].npcs[14] = {script=0x05eb3, palette=0x2, flag=0x1f4, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0f, speed=0x2, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {17, 48, -1},
		animIndex = 92,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 500,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc14',
	},

	-- maps[200].npcs[15] = {script=0x05eb3, palette=0x0, flag=0x1f3, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=15, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {17, 49, -1},
		animIndex = 16,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 499,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc15',
	},

	-- maps[200].npcs[16] = {script=0x05eb3, palette=0x2, flag=0x1f1, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {17, 49, -1},
		animIndex = 32,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 497,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc16',
	},

	-- maps[200].npcs[17] = {script=0x05eb3, palette=0x7, flag=0x1f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=84, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
	{
		class = "NPC",
		standPos = {17, 49, -1},
		animIndex = 85,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 496,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map200_npc17',
	},

	-- maps[200].doors[0] = {pos={x=18, y=26}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=26, y=29}}
	{
		class = "Door",
		pos = {18, 37, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 198,
			pos = {26, 29},
			dir = 2,
		},
	},
}
