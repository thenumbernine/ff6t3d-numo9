-- generated with ff6t3d/scripts/build-stages.lua


-- map 173 - CHOCOBO STABLE
return {
	{
		class = "World",
		name = "generated maps #173",
		originalName = "CHOCOBO STABLE",
		originalIndex = 173,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[173].npcs[0] = {script=0x08fb4, palette=0x1, flag=0x000, vramAddr=0x34, hflip=true, masterNPC=0x0f, masterOffset=0x4, x=0x55, y=0x2d, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
	{
		class = "NPC",
		standPos = {85, 18, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map173_npc0',
	},

	-- maps[173].npcs[1] = {script=0x07a8d, palette=0x1, flag=0x000, vramAddr=0x0d, hflip=true, masterNPC=0x1a, masterOffset=0x3, x=0x58, y=0x27, speed=0x0, graphics=54, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {88, 24, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		eventVehicle = 1,
		vehicleHideRider = true,
		npcID = 'map173_npc1',
	},

	-- maps[173].bigdoors[0] = {pos={x=87, y=47}, length=0x02, mapIndex=0x0a9, destFacingDir=0x2, unknown_3_6=0x0, dest={x=24, y=21}}
	{
		class = "Door",
		pos = {87, 16, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 169,
			pos = {24, 21},
			dir = 2,
		},
	},
}
