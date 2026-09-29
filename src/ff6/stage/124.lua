-- generated with ff6t3d/scripts/build-stages.lua


-- map 124
return {
	{
		class = "World",
		name = "generated maps #124",
		originalIndex = 124,
		size = {64, 64},
		palette = 44,
		paletteOffset = 0,
	},

	-- maps[124].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x1d, speed=0x0, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {32, 34, -1},
		animIndex = 38,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 529,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map124_npc0',
	},

	-- maps[124].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x1f, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {34, 32, -1},
		animIndex = 39,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 529,
		ff6DirIndex = 1,
		ff6WalkSpeed = 0,
		npcID = 'map124_npc1',
	},

	-- maps[124].treasures[0] = {pos={x=33, y=34}, flag=96, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {33, 29, -1},
		treasureFlagIndex = 96,
		items = {'X-Potion'},
	},

	-- maps[124].touchTriggers[0] = {pos={x=28, y=36}, script={lo=4739, hi=1}}
	{
		class = "TouchTrigger",
		pos = {28, 27, 0},
		size = {1, 1, 1},
		touchID = 'map124_touch0',
	},

	-- maps[124].doors[0] = {pos={x=28, y=37}, mapIndex=123, destFacingDir=2, unknown_3_6=0, dest={x=16, y=34}}
	{
		class = "Door",
		pos = {28, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 123,
			pos = {16, 34},
			dir = 2,
		},
	},
}
