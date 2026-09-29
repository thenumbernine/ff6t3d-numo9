-- generated with ff6t3d/scripts/build-stages.lua


-- map 137
return {
	{
		class = "World",
		name = "generated maps #137",
		originalIndex = 137,
		size = {32, 16},
		palette = 48,
		paletteOffset = 0,
	},

	-- maps[137].npcs[0] = {script=0x1be99, palette=0x4, flag=0x201, vramAddr=0x19, hflip=true, masterNPC=0x1e, masterOffset=0x5, masterOffsetAxis=true, x=0x04, y=0x0b, speed=0x0, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {4, 4, -1},
		animIndex = 3,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 513,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map137_npc0',
	},

	-- maps[137].npcs[1] = {script=0x1be9f, palette=0x4, flag=0x2f7, vramAddr=0x1f, hflip=true, masterNPC=0x1e, masterOffset=0x5, masterOffsetAxis=true, x=0x0f, y=0x0b, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 4, -1},
		animIndex = 4,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 759,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map137_npc1',
	},
}
