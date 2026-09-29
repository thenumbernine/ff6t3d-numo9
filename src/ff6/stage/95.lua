-- generated with ff6t3d/scripts/build-stages.lua


-- map 95 - MT. KOLTS
return {
	{
		class = "World",
		name = "generated maps #95",
		originalName = "MT. KOLTS",
		originalIndex = 95,
		size = {64, 64},
		palette = 52,
		paletteOffset = 128,
	},

	-- maps[95].npcs[0] = {script=0x0847e, palette=0x1, flag=0x01d, vramAddr=0x7e, masterNPC=0x04, masterOffset=0x4, x=0x0b, y=0x1a, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 37, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 29,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map95_npc0',
	},

	-- maps[95].doors[0] = {pos={x=11, y=26}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=8, y=13}}
	{
		class = "Door",
		pos = {11, 37, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {8, 13},
			dir = 1,
		},
	},

	-- maps[95].bigdoors[0] = {pos={x=0, y=37}, length=0x1b, mapIndex=0x000, destFacingDir=0x2, unknown_3_6=0x0, dest={x=102, y=101}}
	{
		class = "Door",
		pos = {0, 26, 0},
		size = {28, 1, 1},
		doorInfo = {
			mapIndex = 0,
			pos = {102, 101},
			dir = 2,
		},
	},
}
