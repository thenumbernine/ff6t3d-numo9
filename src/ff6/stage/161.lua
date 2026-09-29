-- generated with ff6t3d/scripts/build-stages.lua


-- map 161 - ARSENAL
return {
	{
		class = "World",
		name = "generated maps #161",
		originalName = "ARSENAL",
		originalIndex = 161,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[161].npcs[0] = {script=0x26645, palette=0x1, flag=0x353, vramAddr=0x45, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x0b, y=0x25, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 26, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 851,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map161_npc0',
	},

	-- maps[161].npcs[1] = {script=0x2664c, palette=0x1, flag=0x353, vramAddr=0x4c, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x16, y=0x25, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {22, 26, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 851,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map161_npc1',
	},

	-- maps[161].doors[0] = {pos={x=10, y=48}, mapIndex=157, destFacingDir=2, unknown_3_6=0, dest={x=8, y=31}}
	{
		class = "Door",
		pos = {10, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 157,
			pos = {8, 31},
			dir = 2,
		},
	},

	-- maps[161].doors[1] = {pos={x=23, y=48}, mapIndex=157, destFacingDir=2, unknown_3_6=0, dest={x=12, y=31}}
	{
		class = "Door",
		pos = {23, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 157,
			pos = {12, 31},
			dir = 2,
		},
	},
}
