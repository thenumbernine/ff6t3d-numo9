-- generated with ff6t3d/scripts/build-stages.lua


-- map 270
return {
	{
		class = "World",
		name = "generated maps #270",
		originalIndex = 270,
		size = {64, 64},
		palette = 53,
		paletteOffset = 0,
		allowWarp = true,
	},

	-- maps[270].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x0a, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {25, 53, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map270_npc0',
	},

	-- maps[270].touchTriggers[0] = {pos={x=25, y=10}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {25, 53, 0},
		size = {1, 1, 1},
		touchID = 'map270_touch0',
	},

	-- maps[270].doors[0] = {pos={x=25, y=15}, mapIndex=264, destFacingDir=2, unknown_3_6=0, dest={x=3, y=6}}
	{
		class = "Door",
		pos = {25, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 264,
			pos = {3, 6},
			dir = 2,
		},
	},
}
