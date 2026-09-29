-- generated with ff6t3d/scripts/build-stages.lua


-- map 342 - THAMASA
return {
	{
		class = "World",
		name = "generated maps #342",
		originalName = "THAMASA",
		originalIndex = 342,
		size = {64, 64},
		palette = 41,
		paletteOffset = 128,
	},

	-- maps[342].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x174, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x14, speed=0x1, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 43, -1},
		animIndex = 36,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 372,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map342_npc0',
	},

	-- maps[342].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x175, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x0f, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 48, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 373,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map342_npc1',
	},
}
