-- generated with ff6t3d/scripts/build-stages.lua


-- map 170
return {
	{
		class = "World",
		name = "generated maps #170",
		originalIndex = 170,
		size = {16, 16},
		palette = 41,
		paletteOffset = 128,
	},

	-- maps[170].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x0c, speed=0x2, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 3, -1},
		animIndex = 36,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map170_npc0',
	},

	-- maps[170].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x08, speed=0x2, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 7, -1},
		animIndex = 31,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map170_npc1',
	},
}
