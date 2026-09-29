-- generated with ff6t3d/scripts/build-stages.lua


-- map 60
return {
	{
		class = "World",
		name = "generated maps #60",
		originalIndex = 60,
		size = {128, 64},
		palette = 44,
		paletteOffset = 0,
	},

	-- maps[60].npcs[0] = {script=0x06c46, palette=0x1, flag=0x00f, vramAddr=0x46, masterNPC=0x0c, masterOffset=0x3, x=0x64, y=0x0c, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {100, 51, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 15,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map60_npc0',
	},

	-- maps[60].npcs[1] = {script=0x06c5e, palette=0x1, flag=0x00f, vramAddr=0x5e, masterNPC=0x0c, masterOffset=0x3, x=0x68, y=0x10, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {104, 47, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 15,
		ff6DirIndex = 0,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map60_npc1',
	},

	-- maps[60].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x67, y=0x1a, speed=0x2, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {103, 37, -1},
		animIndex = 2,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map60_npc2',
	},

	-- maps[60].npcs[3] = {script=0x05eb3, palette=0x0, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x67, y=0x1d, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {103, 34, -1},
		animIndex = 6,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 254,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map60_npc3',
	},

	-- maps[60].doors[0] = {pos={x=96, y=26}, mapIndex=59, destFacingDir=3, unknown_3_6=0, dest={x=81, y=11}}
	{
		class = "Door",
		pos = {96, 37, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 59,
			pos = {81, 11},
			dir = 3,
		},
	},

	-- maps[60].doors[1] = {pos={x=103, y=30}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=33, y=26}}
	{
		class = "Door",
		pos = {103, 33, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 55,
			pos = {33, 26},
			dir = 2,
		},
	},
}
