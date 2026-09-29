-- generated with ff6t3d/scripts/build-stages.lua


-- map 260
return {
	{
		class = "World",
		name = "generated maps #260",
		originalIndex = 260,
		size = {16, 16},
		palette = 55,
		paletteOffset = 128,
	},

	-- maps[260].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x08, speed=0x2, graphics=100, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {5, 7, -1},
		animIndex = 101,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map260_npc0',
	},

	-- maps[260].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x08, speed=0x3, graphics=18, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 7, -1},
		animIndex = 19,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map260_npc1',
	},
}
