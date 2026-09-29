-- generated with ff6t3d/scripts/build-stages.lua


-- map 53
return {
	{
		class = "World",
		name = "generated maps #53",
		originalIndex = 53,
		size = {64, 64},
		palette = 43,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 137,
	},

	-- maps[53].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x099, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1f, y=0x2a, speed=0x3, graphics=46, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {31, 21, -1},
		animIndex = 47,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 153,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map53_npc0',
	},

	-- maps[53].touchTriggers[0] = {pos={x=32, y=44}, script={lo=30594, hi=0}}
	{
		class = "TouchTrigger",
		pos = {32, 19, 0},
		size = {1, 1, 1},
		touchID = 'map53_touch0',
	},

	-- maps[53].doors[0] = {pos={x=44, y=54}, mapIndex=92, destFacingDir=1, unknown_3_6=0, dest={x=48, y=11}}
	{
		class = "Door",
		pos = {44, 9, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 92,
			pos = {48, 11},
			dir = 1,
		},
	},

	-- maps[53].doors[1] = {pos={x=21, y=56}, mapIndex=61, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=35, y=37}}
	{
		class = "Door",
		pos = {21, 7, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 61,
			pos = {35, 37},
			dir = 2,
			showDestName = true,
		},
	},
}
