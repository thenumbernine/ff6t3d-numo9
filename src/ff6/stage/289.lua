-- generated with ff6t3d/scripts/build-stages.lua


-- map 289 - WEAPON SHOP
return {
	{
		class = "World",
		name = "generated maps #289",
		originalName = "WEAPON SHOP",
		originalIndex = 289,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[289].npcs[0] = {script=0x2656f, palette=0x1, flag=0x356, vramAddr=0x6f, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x36, y=0x10, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {54, 47, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 854,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map289_npc0',
	},

	-- maps[289].doors[0] = {pos={x=54, y=23}, mapIndex=284, destFacingDir=2, unknown_3_6=0, dest={x=18, y=11}}
	{
		class = "Door",
		pos = {54, 40, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 284,
			pos = {18, 11},
			dir = 2,
		},
	},
}
