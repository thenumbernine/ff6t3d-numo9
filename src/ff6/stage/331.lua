-- generated with ff6t3d/scripts/build-stages.lua


-- map 331
return {
	{
		class = "World",
		name = "generated maps #331",
		originalIndex = 331,
		size = {128, 64},
		palette = 56,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 215,
	},

	-- maps[331].npcs[0] = {script=0x218b4, palette=0x3, flag=0x3bd, vramAddr=0x34, hflip=true, masterNPC=0x18, masterOffset=0x0, isSlave=true, x=0x4c, y=0x33, speed=0x2, graphics=86, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
	{
		class = "NPC",
		standPos = {76, 12, -1},
		animIndex = 87,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 957,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map331_npc0',
	},

	-- maps[331].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x3be, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4c, y=0x33, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {76, 12, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 958,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map331_npc1',
	},

	-- maps[331].touchTriggers[0] = {pos={x=81, y=60}, script={lo=4956, hi=2}}
	{
		class = "TouchTrigger",
		pos = {81, 3, 0},
		size = {1, 1, 1},
		touchID = 'map331_touch0',
	},

	-- maps[331].touchTriggers[1] = {pos={x=76, y=51}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {76, 12, 0},
		size = {1, 1, 1},
		touchID = 'map331_touch1',
	},

	-- maps[331].doors[0] = {pos={x=86, y=48}, mapIndex=338, destFacingDir=0, unknown_3_6=0, dest={x=5, y=59}}
	{
		class = "Door",
		pos = {86, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 338,
			pos = {5, 59},
			dir = 0,
		},
	},
}
