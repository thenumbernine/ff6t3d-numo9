-- generated with ff6t3d/scripts/build-stages.lua


-- map 400
return {
	{
		class = "World",
		name = "generated maps #400",
		originalIndex = 400,
		size = {16, 16},
		palette = 56,
		paletteOffset = 0,
	},

	-- maps[400].npcs[0] = {script=0x05eb3, palette=0x7, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x0a, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 5, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		eventVehicle = 3,
		vehicleHideRider = true,
		npcID = 'map400_npc0',
	},

	-- maps[400].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x02, speed=0x1, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 13, -1},
		animIndex = 48,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map400_npc1',
	},

	-- maps[400].npcs[2] = {script=0x05eb3, palette=0x4, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x05, speed=0x3, graphics=102, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {16, 10, -1},
		animIndex = 103,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map400_npc2',
	},

	-- maps[400].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x09, speed=0x2, graphics=98, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {8, 6, -1},
		animIndex = 99,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map400_npc3',
	},

	-- maps[400].npcs[4] = {script=0x05eb3, palette=0x4, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x0d, speed=0x3, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {16, 2, -1},
		animIndex = 104,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map400_npc4',
	},

	-- maps[400].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x08, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {10, 7, -1},
		animIndex = 95,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map400_npc5',
	},

	-- maps[400].bigdoors[0] = {pos={x=0, y=1}, length=0x07, mapIndex=0x18c, destFacingDir=0x0, unknown_3_6=0x0, dest={x=8, y=12}}
	{
		class = "Door",
		pos = {0, 14, 0},
		size = {8, 1, 1},
		doorInfo = {
			mapIndex = 396,
			pos = {8, 12},
			dir = 0,
		},
	},
}
