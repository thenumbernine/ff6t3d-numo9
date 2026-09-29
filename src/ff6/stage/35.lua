-- generated with ff6t3d/scripts/build-stages.lua


-- map 35
return {
	{
		class = "World",
		name = "generated maps #35",
		originalIndex = 35,
		size = {32, 32},
		palette = 47,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 191,
	},

	-- maps[35].npcs[0] = {script=0x08000, palette=0x2, flag=0x38c, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x08, showRider_or_specialGraphics=true, y=0x0b, speed=0x3, graphics=153, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 20, -1},
		animIndex = 154,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 908,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map35_npc0',
	},

	-- maps[35].npcs[1] = {script=0x05eb3, palette=0x2, flag=0x38a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, y=0x0b, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
	{
		class = "NPC",
		standPos = {9, 20, -1},
		animIndex = 92,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 906,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map35_npc1',
	},

	-- maps[35].touchTriggers[0] = {pos={x=9, y=14}, script={lo=14105, hi=2}}
	{
		class = "TouchTrigger",
		pos = {9, 17, 0},
		size = {1, 1, 1},
		touchID = 'map35_touch0',
	},

	-- maps[35].touchTriggers[1] = {pos={x=9, y=12}, script={lo=14311, hi=2}}
	{
		class = "TouchTrigger",
		pos = {9, 19, 0},
		size = {1, 1, 1},
		touchID = 'map35_touch1',
	},

	-- maps[35].bigdoors[0] = {pos={x=23, y=32}, length=0x04, mapIndex=0x022, destFacingDir=0x2, unknown_3_6=0x0, dest={x=20, y=2}}
	{
		class = "Door",
		pos = {23, -1, 0},
		size = {5, 1, 1},
		doorInfo = {
			mapIndex = 34,
			pos = {20, 2},
			dir = 2,
		},
	},
}
