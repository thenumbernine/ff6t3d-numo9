-- generated with ff6t3d/scripts/build-stages.lua


-- map 288 - INN
return {
	{
		class = "World",
		name = "generated maps #288",
		originalName = "INN",
		originalIndex = 288,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[288].npcs[0] = {script=0x26587, palette=0x1, flag=0x356, vramAddr=0x07, hflip=true, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x2e, y=0x30, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {46, 15, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 854,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map288_npc0',
	},

	-- maps[288].npcs[1] = {script=0x26567, palette=0x3, flag=0x39a, vramAddr=0x67, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x39, y=0x26, speed=0x3, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {57, 25, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 922,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 3,
		npcID = 'map288_npc1',
	},

	-- maps[288].doors[0] = {pos={x=44, y=53}, mapIndex=284, destFacingDir=2, unknown_3_6=0, dest={x=13, y=23}}
	{
		class = "Door",
		pos = {44, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 284,
			pos = {13, 23},
			dir = 2,
		},
	},
}
