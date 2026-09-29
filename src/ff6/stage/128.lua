-- generated with ff6t3d/scripts/build-stages.lua


-- map 128
return {
	{
		class = "World",
		name = "generated maps #128",
		originalIndex = 128,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[128].npcs[0] = {script=0x20bd4, palette=0x1, flag=0x3b5, vramAddr=0x54, hflip=true, masterNPC=0x0b, masterOffset=0x0, isSlave=true, x=0x50, y=0x1f, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {80, 32, -1},
		animIndex = 18,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 949,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map128_npc0',
	},

	-- maps[128].npcs[1] = {script=0x20f4c, palette=0x1, flag=0x3bf, vramAddr=0x4c, masterNPC=0x0f, masterOffset=0x0, isSlave=true, x=0x50, y=0x21, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {80, 30, -1},
		animIndex = 18,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 959,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map128_npc1',
	},

	-- maps[128].doors[0] = {pos={x=80, y=37}, mapIndex=127, destFacingDir=2, unknown_3_6=0, dest={x=7, y=10}}
	{
		class = "Door",
		pos = {80, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 127,
			pos = {7, 10},
			dir = 2,
		},
	},
}
