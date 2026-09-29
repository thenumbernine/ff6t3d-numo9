-- generated with ff6t3d/scripts/build-stages.lua


-- map 34
return {
	{
		class = "World",
		name = "generated maps #34",
		originalIndex = 34,
		size = {64, 64},
		palette = 47,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 191,
	},

	-- maps[34].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x05, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {25, 58, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map34_npc0',
	},

	-- maps[34].npcs[1] = {script=0x236df, palette=0x3, flag=0x395, vramAddr=0x5f, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x16, y=0x14, speed=0x3, graphics=57, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {22, 43, -1},
		animIndex = 58,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 917,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 3,
		npcID = 'map34_npc1',
	},

	-- maps[34].touchTriggers[0] = {pos={x=25, y=5}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {25, 58, 0},
		size = {1, 1, 1},
		touchID = 'map34_touch0',
	},

	-- maps[34].bigdoors[0] = {pos={x=16, y=41}, length=0x04, mapIndex=0x021, destFacingDir=0x2, unknown_3_6=0x0, dest={x=36, y=2}}
	{
		class = "Door",
		pos = {16, 22, 0},
		size = {5, 1, 1},
		doorInfo = {
			mapIndex = 33,
			pos = {36, 2},
			dir = 2,
		},
	},

	-- maps[34].bigdoors[1] = {pos={x=18, y=1}, length=0x04, mapIndex=0x023, destFacingDir=0x0, unknown_3_6=0x0, dest={x=25, y=30}}
	{
		class = "Door",
		pos = {18, 62, 0},
		size = {5, 1, 1},
		doorInfo = {
			mapIndex = 35,
			pos = {25, 30},
			dir = 0,
		},
	},
}
