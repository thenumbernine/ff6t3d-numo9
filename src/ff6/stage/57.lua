-- generated with ff6t3d/scripts/build-stages.lua


-- map 57
return {
	{
		class = "World",
		name = "generated maps #57",
		originalIndex = 57,
		size = {128, 64},
		palette = 44,
		paletteOffset = 0,
	},

	-- maps[57].npcs[0] = {script=0x06c76, palette=0x1, flag=0x00f, vramAddr=0x76, masterNPC=0x0c, masterOffset=0x3, x=0x40, y=0x13, speed=0x2, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {64, 44, -1},
		animIndex = 40,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 15,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 2,
		npcID = 'map57_npc0',
	},

	-- maps[57].npcs[1] = {script=0x06c85, palette=0x4, flag=0x00f, vramAddr=0x05, hflip=true, masterNPC=0x0c, masterOffset=0x3, x=0x3a, y=0x15, speed=0x2, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 42, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 15,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map57_npc1',
	},

	-- maps[57].npcs[2] = {script=0x05eb3, palette=0x0, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3b, y=0x16, speed=0x3, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {59, 41, -1},
		animIndex = 6,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 254,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map57_npc2',
	},

	-- maps[57].npcs[3] = {script=0x05eb3, palette=0x2, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3e, y=0x0f, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {62, 48, -1},
		animIndex = 60,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 254,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map57_npc3',
	},

	-- maps[57].doors[0] = {pos={x=65, y=13}, mapIndex=55, destFacingDir=1, unknown_3_6=0, dest={x=13, y=19}}
	{
		class = "Door",
		pos = {65, 50, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 55,
			pos = {13, 19},
			dir = 1,
		},
	},

	-- maps[57].doors[1] = {pos={x=67, y=28}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=12, y=28}}
	{
		class = "Door",
		pos = {67, 35, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 55,
			pos = {12, 28},
			dir = 2,
		},
	},
}
