-- generated with ff6t3d/scripts/build-stages.lua


-- map 93
return {
	{
		class = "World",
		name = "generated maps #93",
		originalIndex = 93,
		size = {16, 16},
		palette = 41,
		paletteOffset = 128,
	},

	-- maps[93].npcs[0] = {script=0x08198, palette=0x0, flag=0x006, vramAddr=0x18, hflip=true, masterNPC=0x01, masterOffset=0x4, x=0x04, y=0x0b, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {4, 4, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 6,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map93_npc0',
	},

	-- maps[93].doors[0] = {pos={x=7, y=1}, mapIndex=511, destFacingDir=0, unknown_3_6=0, dest={x=90, y=98}}
	{
		class = "Door",
		pos = {7, 14, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {90, 98},
			dir = 0,
		},
	},

	-- maps[93].doors[1] = {pos={x=7, y=9}, mapIndex=94, destFacingDir=0, unknown_3_6=0, dest={x=80, y=36}}
	{
		class = "Door",
		pos = {7, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 94,
			pos = {80, 36},
			dir = 0,
		},
	},

	-- maps[93].bigdoors[0] = {pos={x=0, y=15}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=90, y=100}}
	{
		class = "Door",
		pos = {0, 0, 0},
		size = {16, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {90, 100},
			dir = 2,
		},
	},
}
