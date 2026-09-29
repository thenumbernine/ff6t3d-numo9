-- generated with ff6t3d/scripts/build-stages.lua


-- map 174
return {
	{
		class = "World",
		name = "generated maps #174",
		originalIndex = 174,
		size = {32, 16},
		palette = 55,
		paletteOffset = 0,
		randomBattleIndex = 0,
	},

	-- maps[174].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x07, speed=0x2, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {23, 8, -1},
		animIndex = 36,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map174_npc0',
	},

	-- maps[174].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x07, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {23, 8, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 255,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map174_npc1',
	},
}
