-- generated with ff6t3d/scripts/build-stages.lua


-- map 104 - CLASSROOM
return {
	{
		class = "World",
		name = "generated maps #104",
		originalName = "CLASSROOM",
		originalIndex = 104,
		size = {128, 64},
		palette = 59,
		paletteOffset = 128,
	},

	-- maps[104].npcs[0] = {script=0x2339c, palette=0x1, flag=0x390, vramAddr=0x1c, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x68, y=0x2f, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {104, 16, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map104_npc0',
	},

	-- maps[104].npcs[1] = {script=0x233aa, palette=0x1, flag=0x390, vramAddr=0x2a, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x6b, y=0x2f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {107, 16, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map104_npc1',
	},

	-- maps[104].npcs[2] = {script=0x233ae, palette=0x5, flag=0x390, vramAddr=0x2e, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x6a, y=0x2f, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {106, 16, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 912,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map104_npc2',
	},

	-- maps[104].npcs[3] = {script=0x2369e, palette=0x1, flag=0x390, vramAddr=0x1e, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x5e, y=0x2f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {94, 16, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map104_npc3',
	},

	-- maps[104].npcs[4] = {script=0x236a6, palette=0x0, flag=0x391, vramAddr=0x26, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x6d, y=0x31, speed=0x1, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {109, 14, -1},
		animIndex = 21,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 913,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map104_npc4',
	},

	-- maps[104].npcs[5] = {script=0x23403, palette=0x1, flag=0x390, vramAddr=0x03, masterNPC=0x14, masterOffset=0x1, isSlave=true, x=0x62, y=0x2f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {98, 16, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map104_npc5',
	},

	-- maps[104].touchTriggers[0] = {pos={x=108, y=53}, script={lo=14656, hi=2}}
	{
		class = "TouchTrigger",
		pos = {108, 10, 0},
		size = {1, 1, 1},
		touchID = 'map104_touch0',
	},

	-- maps[104].doors[0] = {pos={x=108, y=53}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=33, y=56}}
	{
		class = "Door",
		pos = {108, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {33, 56},
			dir = 2,
		},
	},

	-- maps[104].doors[1] = {pos={x=93, y=45}, mapIndex=105, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=57, y=35}}
	{
		class = "Door",
		pos = {93, 18, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 105,
			pos = {57, 35},
			dir = 0,
			showDestName = true,
		},
	},

	-- maps[104].doors[2] = {pos={x=99, y=45}, mapIndex=106, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=57, y=35}}
	{
		class = "Door",
		pos = {99, 18, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 106,
			pos = {57, 35},
			dir = 0,
			showDestName = true,
		},
	},

	-- maps[104].doors[3] = {pos={x=108, y=45}, mapIndex=107, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=57, y=35}}
	{
		class = "Door",
		pos = {108, 18, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 107,
			pos = {57, 35},
			dir = 0,
			showDestName = true,
		},
	},
}
