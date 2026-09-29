-- generated with ff6t3d/scripts/build-stages.lua


-- map 115
return {
	{
		class = "World",
		name = "generated maps #115",
		originalIndex = 115,
		size = {16, 16},
		palette = 41,
		paletteOffset = 128,
	},

	-- maps[115].npcs[0] = {script=0x10a5f, palette=0x4, flag=0x126, vramAddr=0x5f, masterNPC=0x0a, masterOffset=0x0, masterOffsetAxis=true, x=0x04, y=0x0c, speed=0x1, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {4, 3, -1},
		animIndex = 4,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 294,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map115_npc0',
	},

	-- maps[115].npcs[1] = {script=0x10b10, palette=0x4, flag=0x127, vramAddr=0x10, masterNPC=0x0b, masterOffset=0x0, masterOffsetAxis=true, x=0x03, y=0x0c, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {3, 3, -1},
		animIndex = 26,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 295,
		ff6DirIndex = 1,
		ff6WalkSpeed = 3,
		npcID = 'map115_npc1',
	},

	-- maps[115].npcs[2] = {script=0x10b7e, palette=0x0, flag=0x134, vramAddr=0x7e, masterNPC=0x0b, masterOffset=0x0, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x0c, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {16, 3, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 308,
		ff6DirIndex = 3,
		ff6WalkSpeed = 3,
		eventVehicle = 1,
		npcID = 'map115_npc2',
	},

	-- maps[115].doors[0] = {pos={x=7, y=6}, mapIndex=116, destFacingDir=0, unknown_3_6=0, dest={x=116, y=14}}
	{
		class = "Door",
		pos = {7, 9, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 116,
			pos = {116, 14},
			dir = 0,
		},
	},

	-- maps[115].bigdoors[0] = {pos={x=0, y=15}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=165, y=36}}
	{
		class = "Door",
		pos = {0, 0, 0},
		size = {16, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {165, 36},
			dir = 2,
		},
	},
}
