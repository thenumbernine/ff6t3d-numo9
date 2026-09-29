-- generated with ff6t3d/scripts/build-stages.lua


-- map 8 - WEAPON SHOP
return {
	{
		class = "World",
		name = "generated maps #8",
		originalName = "WEAPON SHOP",
		originalIndex = 8,
		size = {128, 64},
		palette = 54,
		paletteOffset = 0,
	},

	-- maps[8].npcs[0] = {script=0x11b0e, palette=0x4, flag=0x158, vramAddr=0x0e, masterNPC=0x1b, masterOffset=0x0, masterOffsetAxis=true, x=0x6d, y=0x28, speed=0x2, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {109, 23, -1},
		animIndex = 10,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 344,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map8_npc0',
	},

	-- maps[8].doors[0] = {pos={x=109, y=40}, mapIndex=7, destFacingDir=0, unknown_3_6=0, dest={x=50, y=8}}
	{
		class = "Door",
		pos = {109, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 7,
			pos = {50, 8},
			dir = 0,
		},
	},
}
