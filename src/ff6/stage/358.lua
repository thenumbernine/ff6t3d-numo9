-- generated with ff6t3d/scripts/build-stages.lua


-- map 358
return {
	{
		class = "World",
		name = "generated maps #358",
		originalIndex = 358,
		size = {16, 16},
		palette = 43,
		paletteOffset = 128,
	},

	-- maps[358].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x0a, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {8, 5, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map358_npc0',
	},

	-- maps[358].touchTriggers[0] = {pos={x=8, y=10}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 5, 0},
		size = {1, 1, 1},
		touchID = 'map358_touch0',
	},

	-- maps[358].touchTriggers[1] = {pos={x=8, y=8}, script={lo=55616, hi=0}}
	{
		class = "TouchTrigger",
		pos = {8, 7, 0},
		size = {1, 1, 1},
		touchID = 'map358_touch1',
	},
}
