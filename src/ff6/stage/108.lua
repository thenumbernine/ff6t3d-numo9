-- generated with ff6t3d/scripts/build-stages.lua


-- map 108
return {
	{
		class = "World",
		name = "generated maps #108",
		originalIndex = 108,
		size = {64, 64},
		palette = 52,
		paletteOffset = 128,
	},

	-- maps[108].npcs[0] = {script=0x0fab8, palette=0x3, flag=0x121, vramAddr=0x38, hflip=true, masterNPC=0x1a, masterOffset=0x7, x=0x0e, y=0x31, speed=0x1, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 14, -1},
		animIndex = 18,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 289,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map108_npc0',
	},

	-- maps[108].bigdoors[0] = {pos={x=10, y=48}, length=0x01, mapIndex=0x06d, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=9, y=29}}
	{
		class = "Door",
		pos = {10, 15, 0},
		size = {2, 1, 1},
		doorInfo = {
			mapIndex = 109,
			pos = {9, 29},
			dir = 0,
			showDestName = true,
		},
	},

	-- maps[108].bigdoors[1] = {pos={x=6, y=57}, length=0x11, mapIndex=0x000, showDestName=true, destFacingDir=0x2, unknown_3_6=0x0, dest={x=104, y=65}}
	{
		class = "Door",
		pos = {6, 6, 0},
		size = {18, 1, 1},
		doorInfo = {
			mapIndex = 0,
			pos = {104, 65},
			dir = 2,
			showDestName = true,
		},
	},
}
