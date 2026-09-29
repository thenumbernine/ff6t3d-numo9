-- generated with ff6t3d/scripts/build-stages.lua


-- map 159
return {
	{
		class = "World",
		name = "generated maps #159",
		originalIndex = 159,
		size = {16, 16},
		palette = 41,
		paletteOffset = 128,
		wavyLayer3 = true,
	},

	-- maps[159].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x20c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0f, speed=0x0, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {4, 0, -1},
		animIndex = 12,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 524,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map159_npc0',
	},

	-- maps[159].bigdoors[0] = {pos={x=0, y=14}, length=0x0f, mapIndex=0x000, destFacingDir=0x2, unknown_3_6=0x0, dest={x=192, y=105}}
	{
		class = "Door",
		pos = {0, 1, 0},
		size = {16, 1, 1},
		doorInfo = {
			mapIndex = 0,
			pos = {192, 105},
			dir = 2,
		},
	},

	-- maps[159].bigdoors[1] = {pos={x=15, y=0}, length=0x0f, vertical=true, mapIndex=0x000, destFacingDir=0x1, unknown_3_6=0x0, dest={x=192, y=105}}
	{
		class = "Door",
		pos = {15, 0, 0},
		size = {1, 16, 1},
		doorInfo = {
			mapIndex = 0,
			pos = {192, 105},
			dir = 1,
		},
	},
}
