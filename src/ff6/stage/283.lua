-- generated with ff6t3d/scripts/build-stages.lua


-- map 283
return {
	{
		class = "World",
		name = "generated maps #283",
		originalIndex = 283,
		size = {64, 64},
		palette = 51,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 168,
	},

	-- maps[283].npcs[0] = {script=0x2d6eb, palette=0x4, flag=0x359, vramAddr=0x6b, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x39, y=0x0f, speed=0x2, graphics=71, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
	{
		class = "NPC",
		standPos = {57, 48, -1},
		animIndex = 72,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 857,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map283_npc0',
	},

	-- maps[283].npcs[1] = {script=0x2d793, palette=0x5, flag=0x35b, vramAddr=0x13, hflip=true, masterNPC=0x17, masterOffset=0x6, isSlave=true, x=0x3b, y=0x0d, speed=0x2, graphics=13, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {59, 50, -1},
		animIndex = 14,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 859,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map283_npc1',
	},

	-- maps[283].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x35a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x0f, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {57, 48, -1},
		animIndex = 92,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 858,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map283_npc2',
	},

	-- maps[283].touchTriggers[0] = {pos={x=57, y=7}, script={lo=14393, hi=2}}
	{
		class = "TouchTrigger",
		pos = {57, 56, 0},
		size = {1, 1, 1},
		touchID = 'map283_touch0',
	},
}
