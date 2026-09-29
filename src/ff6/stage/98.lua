-- generated with ff6t3d/scripts/build-stages.lua


-- map 98
return {
	{
		class = "World",
		name = "generated maps #98",
		originalIndex = 98,
		size = {64, 64},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 62,
	},

	-- maps[98].npcs[0] = {script=0x0828f, palette=0x4, flag=0x01c, vramAddr=0x0f, hflip=true, masterNPC=0x02, masterOffset=0x4, x=0x17, y=0x20, speed=0x2, graphics=50, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {23, 31, -1},
		animIndex = 51,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 28,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map98_npc0',
	},

	-- maps[98].touchTriggers[0] = {pos={x=11, y=32}, script={lo=33383, hi=0}}
	{
		class = "TouchTrigger",
		pos = {11, 31, 0},
		size = {1, 1, 1},
		touchID = 'map98_touch0',
	},

	-- maps[98].touchTriggers[1] = {pos={x=10, y=32}, script={lo=33383, hi=0}}
	{
		class = "TouchTrigger",
		pos = {10, 31, 0},
		size = {1, 1, 1},
		touchID = 'map98_touch1',
	},

	-- maps[98].doors[0] = {pos={x=10, y=10}, mapIndex=103, destFacingDir=3, unknown_3_6=0, dest={x=59, y=9}}
	{
		class = "Door",
		pos = {10, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 103,
			pos = {59, 9},
			dir = 3,
		},
	},

	-- maps[98].doors[1] = {pos={x=23, y=32}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=8, y=48}}
	{
		class = "Door",
		pos = {23, 31, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {8, 48},
			dir = 1,
		},
	},
}
