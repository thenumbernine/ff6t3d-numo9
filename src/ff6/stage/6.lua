-- generated with ff6t3d/scripts/build-stages.lua


-- map 6
return {
	{
		class = "World",
		name = "generated maps #6",
		originalIndex = 6,
		size = {32, 32},
		palette = 53,
		paletteOffset = 128,
	},

	-- maps[6].npcs[0] = {script=0x0f47b, palette=0x4, flag=0x159, vramAddr=0x7b, masterNPC=0x14, masterOffset=0x7, x=0x0e, y=0x04, speed=0x1, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 27, -1},
		animIndex = 10,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 345,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map6_npc0',
	},

	-- maps[6].npcs[1] = {script=0x0a6c0, palette=0x0, flag=0x15c, vramAddr=0x40, hflip=true, masterNPC=0x06, masterOffset=0x5, x=0x0f, y=0x06, speed=0x1, graphics=92, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {15, 25, -1},
		animIndex = 93,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 348,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map6_npc1',
	},

	-- maps[6].touchTriggers[0] = {pos={x=14, y=6}, script={lo=62770, hi=0}}
	{
		class = "TouchTrigger",
		pos = {14, 25, 0},
		size = {1, 1, 1},
		touchID = 'map6_touch0',
	},

	-- maps[6].doors[0] = {pos={x=20, y=6}, mapIndex=7, destFacingDir=0, unknown_3_6=0, dest={x=40, y=11}}
	{
		class = "Door",
		pos = {20, 25, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 7,
			pos = {40, 11},
			dir = 0,
		},
	},
}
