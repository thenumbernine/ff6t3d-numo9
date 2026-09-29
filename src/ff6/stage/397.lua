-- generated with ff6t3d/scripts/build-stages.lua


-- map 397
return {
	{
		class = "World",
		name = "generated maps #397",
		originalIndex = 397,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[397].npcs[0] = {script=0x05370, palette=0x3, flag=0x067, vramAddr=0x70, masterNPC=0x13, masterOffset=0x2, x=0x64, y=0x26, speed=0x1, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {100, 25, -1},
		animIndex = 48,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 103,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map397_npc0',
	},

	-- maps[397].npcs[1] = {script=0x05370, palette=0x3, flag=0x06e, vramAddr=0x70, masterNPC=0x13, masterOffset=0x2, x=0x63, y=0x28, speed=0x1, graphics=47, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {99, 23, -1},
		animIndex = 48,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 110,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map397_npc1',
	},

	-- maps[397].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x068, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x5e, y=0x27, speed=0x1, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {94, 24, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 104,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map397_npc2',
	},

	-- maps[397].npcs[3] = {script=0x055fe, palette=0x7, flag=0x06d, vramAddr=0x7e, hflip=true, masterNPC=0x15, masterOffset=0x2, x=0x55, y=0x33, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {85, 12, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 109,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		eventVehicle = 3,
		vehicleHideRider = true,
		npcID = 'map397_npc3',
	},

	-- maps[397].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x64, y=0x27, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {100, 24, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map397_npc4',
	},

	-- maps[397].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x64, y=0x27, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {100, 24, -1},
		animIndex = 107,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map397_npc5',
	},

	-- maps[397].npcs[6] = {script=0x055e5, palette=0x3, flag=0x072, vramAddr=0x65, hflip=true, masterNPC=0x15, masterOffset=0x2, x=0x65, y=0x27, speed=0x2, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {101, 24, -1},
		animIndex = 90,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 114,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map397_npc6',
	},

	-- maps[397].doors[0] = {pos={x=100, y=46}, mapIndex=396, destFacingDir=2, unknown_3_6=0, dest={x=8, y=7}}
	{
		class = "Door",
		pos = {100, 17, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 396,
			pos = {8, 7},
			dir = 2,
		},
	},
}
