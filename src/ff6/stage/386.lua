-- generated with ff6t3d/scripts/build-stages.lua


-- map 386 - BASEMENT 4
return {
	{
		class = "World",
		name = "generated maps #386",
		originalName = "BASEMENT 4",
		originalIndex = 386,
		size = {128, 64},
		palette = 57,
		paletteOffset = 0,
		allowWarp = true,
	},

	-- maps[386].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4a, y=0x35, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {74, 10, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map386_npc0',
	},

	-- maps[386].treasures[0] = {pos={x=77, y=52}, flag=68, item="Tent"}
	{
		class = "Treasure",
		standPos = {77, 11, -1},
		treasureFlagIndex = 68,
		items = {'Tent'},
	},

	-- maps[386].touchTriggers[0] = {pos={x=74, y=53}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {74, 10, 0},
		size = {1, 1, 1},
		touchID = 'map386_touch0',
	},

	-- maps[386].doors[0] = {pos={x=73, y=59}, mapIndex=384, destFacingDir=2, unknown_3_6=0, dest={x=64, y=12}}
	{
		class = "Door",
		pos = {73, 4, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 384,
			pos = {64, 12},
			dir = 2,
		},
	},
}
