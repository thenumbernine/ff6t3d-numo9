-- generated with ff6t3d/scripts/build-stages.lua


-- map 111 - INN
return {
	{
		class = "World",
		name = "generated maps #111",
		originalName = "INN",
		originalIndex = 111,
		size = {128, 64},
		palette = 50,
		paletteOffset = 0,
	},

	-- maps[111].npcs[0] = {script=0x0f64e, palette=0x1, flag=0x13b, vramAddr=0x4e, masterNPC=0x16, masterOffset=0x7, x=0x2b, y=0x37, speed=0x1, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {43, 8, -1},
		animIndex = 31,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 315,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map111_npc0',
	},

	-- maps[111].doors[0] = {pos={x=42, y=48}, mapIndex=109, destFacingDir=0, unknown_3_6=0, dest={x=22, y=33}}
	{
		class = "Door",
		pos = {42, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 109,
			pos = {22, 33},
			dir = 0,
		},
	},
}
