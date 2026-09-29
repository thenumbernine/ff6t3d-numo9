-- generated with ff6t3d/scripts/build-stages.lua


-- map 85 - ITEM SHOP
return {
	{
		class = "World",
		name = "generated maps #85",
		originalName = "ITEM SHOP",
		originalIndex = 85,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[85].npcs[0] = {script=0x085e6, palette=0x1, flag=0x00c, vramAddr=0x66, hflip=true, masterNPC=0x05, masterOffset=0x4, x=0x67, y=0x33, speed=0x1, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {103, 12, -1},
		animIndex = 20,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 12,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map85_npc0',
	},

	-- maps[85].npcs[1] = {script=0x07f03, palette=0x0, flag=0x00c, vramAddr=0x03, masterNPC=0x1f, masterOffset=0x3, x=0x6b, y=0x37, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {107, 8, -1},
		animIndex = 38,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 12,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map85_npc1',
	},

	-- maps[85].npcs[2] = {script=0x07884, palette=0x1, flag=0x000, vramAddr=0x04, hflip=true, masterNPC=0x18, masterOffset=0x3, x=0x6a, y=0x34, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {106, 11, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map85_npc2',
	},

	-- maps[85].touchTriggers[0] = {pos={x=104, y=58}, script={lo=32775, hi=0}}
	{
		class = "TouchTrigger",
		pos = {104, 5, 0},
		size = {1, 1, 1},
		touchID = 'map85_touch0',
	},

	-- maps[85].doors[0] = {pos={x=104, y=58}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=44, y=32}}
	{
		class = "Door",
		pos = {104, 5, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {44, 32},
			dir = 2,
		},
	},
}
