-- generated with ff6t3d/scripts/build-stages.lua


-- map 11
return {
	{
		class = "World",
		name = "generated maps #11",
		originalIndex = 11,
		size = {64, 32},
		palette = 63,
		paletteOffset = 128,
	},

	-- maps[11].npcs[0] = {script=0x05eb3, palette=0x2, flag=0x0f3, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x08, speed=0x2, graphics=60, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 23, -1},
		animIndex = 61,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 243,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map11_npc0',
	},

	-- maps[11].touchTriggers[0] = {pos={x=15, y=8}, script={lo=62770, hi=0}}
	{
		class = "TouchTrigger",
		pos = {15, 23, 0},
		size = {1, 1, 1},
		touchID = 'map11_touch0',
	},

	-- maps[11].doors[0] = {pos={x=24, y=8}, mapIndex=12, destFacingDir=0, unknown_3_6=0, dest={x=17, y=44}}
	{
		class = "Door",
		pos = {24, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 12,
			pos = {17, 44},
			dir = 0,
		},
	},
}
