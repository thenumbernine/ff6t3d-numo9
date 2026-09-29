-- generated with ff6t3d/scripts/build-stages.lua


-- map 77 - ARSENAL
return {
	{
		class = "World",
		name = "generated maps #77",
		originalName = "ARSENAL",
		originalIndex = 77,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[77].npcs[0] = {script=0x07eef, palette=0x1, flag=0x00c, vramAddr=0x6f, hflip=true, masterNPC=0x1e, masterOffset=0x3, x=0x6d, y=0x0b, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {109, 52, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 12,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map77_npc0',
	},

	-- maps[77].npcs[1] = {script=0x07ef9, palette=0x0, flag=0x00c, vramAddr=0x79, hflip=true, masterNPC=0x1e, masterOffset=0x3, x=0x66, y=0x0c, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {102, 51, -1},
		animIndex = 39,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 12,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map77_npc1',
	},

	-- maps[77].npcs[2] = {script=0x07860, palette=0x1, flag=0x000, vramAddr=0x60, masterNPC=0x18, masterOffset=0x3, x=0x67, y=0x09, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {103, 54, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map77_npc2',
	},

	-- maps[77].npcs[3] = {script=0x0786c, palette=0x1, flag=0x000, vramAddr=0x6c, masterNPC=0x18, masterOffset=0x3, x=0x72, y=0x0a, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {114, 53, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map77_npc3',
	},

	-- maps[77].touchTriggers[0] = {pos={x=103, y=17}, script={lo=32710, hi=0}}
	{
		class = "TouchTrigger",
		pos = {103, 46, 0},
		size = {1, 1, 1},
		touchID = 'map77_touch0',
	},

	-- maps[77].touchTriggers[1] = {pos={x=114, y=17}, script={lo=32723, hi=0}}
	{
		class = "TouchTrigger",
		pos = {114, 46, 0},
		size = {1, 1, 1},
		touchID = 'map77_touch1',
	},

	-- maps[77].doors[0] = {pos={x=103, y=17}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=29, y=19}}
	{
		class = "Door",
		pos = {103, 46, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {29, 19},
			dir = 2,
		},
	},

	-- maps[77].doors[1] = {pos={x=114, y=17}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=35, y=19}}
	{
		class = "Door",
		pos = {114, 46, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {35, 19},
			dir = 2,
		},
	},
}
