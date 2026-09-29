-- generated with ff6t3d/scripts/build-stages.lua


-- map 346 - INN
return {
	{
		class = "World",
		name = "generated maps #346",
		originalName = "INN",
		originalIndex = 346,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[346].npcs[0] = {script=0x1d73f, palette=0x1, flag=0x200, vramAddr=0x3f, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x18, y=0x0f, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {24, 48, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 512,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map346_npc0',
	},

	-- maps[346].npcs[1] = {script=0x1dcb3, palette=0x3, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1c, masterOffset=0x6, masterOffsetAxis=true, x=0x17, y=0x13, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {23, 44, -1},
		animIndex = 8,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 519,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map346_npc1',
	},

	-- maps[346].npcs[2] = {script=0x16abf, palette=0x4, flag=0x207, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x0d, y=0x10, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {13, 47, -1},
		animIndex = 26,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 519,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map346_npc2',
	},

	-- maps[346].touchTriggers[0] = {pos={x=23, y=24}, script={lo=54109, hi=1}}
	{
		class = "TouchTrigger",
		pos = {23, 39, 0},
		size = {1, 1, 1},
		touchID = 'map346_touch0',
	},

	-- maps[346].doors[0] = {pos={x=23, y=24}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=12, y=21}}
	{
		class = "Door",
		pos = {23, 39, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 343,
			pos = {12, 21},
			dir = 2,
		},
	},
}
