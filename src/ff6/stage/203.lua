-- generated with ff6t3d/scripts/build-stages.lua


-- map 203 - ARMOR SHOP
return {
	{
		class = "World",
		name = "generated maps #203",
		originalName = "ARMOR SHOP",
		originalIndex = 203,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[203].npcs[0] = {script=0x14478, palette=0x1, flag=0x000, vramAddr=0x78, masterNPC=0x04, masterOffset=0x2, masterOffsetAxis=true, x=0x3a, y=0x2d, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 18, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map203_npc0',
	},

	-- maps[203].doors[0] = {pos={x=56, y=52}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=6, y=58}}
	{
		class = "Door",
		pos = {56, 11, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 198,
			pos = {6, 58},
			dir = 2,
		},
	},
}
