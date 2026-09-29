-- generated with ff6t3d/scripts/build-stages.lua


-- map 181
return {
	{
		class = "World",
		name = "generated maps #181",
		originalIndex = 181,
		size = {32, 32},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
	},

	-- maps[181].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x382, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x0a, speed=0x2, graphics=40, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {13, 21, -1},
		animIndex = 41,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 898,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map181_npc0',
	},

	-- maps[181].npcs[1] = {script=0x05eb3, palette=0x4, flag=0x383, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x09, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {13, 22, -1},
		animIndex = 104,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 899,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map181_npc1',
	},

	-- maps[181].npcs[2] = {script=0x23b11, palette=0x4, flag=0x382, vramAddr=0x11, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x0e, y=0x0a, speed=0x2, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 21, -1},
		animIndex = 3,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 898,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map181_npc2',
	},

	-- maps[181].npcs[3] = {script=0x24355, palette=0x6, flag=0x385, vramAddr=0x55, masterNPC=0x03, masterOffset=0x2, isSlave=true, x=0x09, y=0x0b, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {9, 20, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 901,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map181_npc3',
	},

	-- maps[181].bigdoors[0] = {pos={x=8, y=21}, length=0x0e, mapIndex=0x0b4, destFacingDir=0x3, unknown_3_6=0x0, dest={x=43, y=55}}
	{
		class = "Door",
		pos = {8, 10, 0},
		size = {15, 1, 1},
		doorInfo = {
			mapIndex = 180,
			pos = {43, 55},
			dir = 3,
		},
	},
}
