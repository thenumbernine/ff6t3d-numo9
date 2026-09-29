-- generated with ff6t3d/scripts/build-stages.lua


-- map 290 - ARMOR SHOP
return {
	{
		class = "World",
		name = "generated maps #290",
		originalName = "ARMOR SHOP",
		originalIndex = 290,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[290].npcs[0] = {script=0x2657b, palette=0x1, flag=0x356, vramAddr=0x7b, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x2c, y=0x08, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {44, 55, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 854,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map290_npc0',
	},

	-- maps[290].doors[0] = {pos={x=44, y=14}, mapIndex=284, destFacingDir=2, unknown_3_6=0, dest={x=6, y=14}}
	{
		class = "Door",
		pos = {44, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 284,
			pos = {6, 14},
			dir = 2,
		},
	},
}
