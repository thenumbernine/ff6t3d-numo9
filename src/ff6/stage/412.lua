-- generated with ff6t3d/scripts/build-stages.lua


-- map 412
return {
	{
		class = "World",
		name = "generated maps #412",
		originalIndex = 412,
		size = {128, 64},
		palette = 56,
		paletteOffset = 128,
		allowWarp = true,
	},

	-- maps[412].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x52, y=0x2f, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {82, 16, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map412_npc0',
	},

	-- maps[412].touchTriggers[0] = {pos={x=82, y=45}, script={lo=4902, hi=2}}
	{
		class = "TouchTrigger",
		pos = {82, 18, 0},
		size = {1, 1, 1},
		touchID = 'map412_touch0',
	},

	-- maps[412].touchTriggers[1] = {pos={x=82, y=47}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {82, 16, 0},
		size = {1, 1, 1},
		touchID = 'map412_touch1',
	},

	-- maps[412].doors[0] = {pos={x=82, y=50}, mapIndex=334, destFacingDir=0, unknown_3_6=0, dest={x=30, y=13}}
	{
		class = "Door",
		pos = {82, 13, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 334,
			pos = {30, 13},
			dir = 0,
		},
	},
}
