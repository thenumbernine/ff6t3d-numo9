-- generated with ff6t3d/scripts/build-stages.lua


-- map 4
return {
	{
		class = "World",
		name = "generated maps #4",
		originalIndex = 4,
		size = {16, 16},
		palette = 48,
		paletteOffset = 128,
		randomBattleIndex = 0,
	},

	-- maps[4].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x13f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x0b, speed=0x1, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 4, -1},
		animIndex = 36,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 319,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map4_npc0',
	},

	-- maps[4].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x140, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x06, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 9, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 320,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map4_npc1',
	},

	-- maps[4].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x176, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x0f, speed=0x0, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 0, -1},
		animIndex = 2,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 374,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map4_npc2',
	},
}
