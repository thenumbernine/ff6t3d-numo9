-- generated with ff6t3d/scripts/build-stages.lua


-- map 204 - WEAPON SHOP
return {
	{
		class = "World",
		name = "generated maps #204",
		originalName = "WEAPON SHOP",
		originalIndex = 204,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[204].npcs[0] = {script=0x1446c, palette=0x1, flag=0x000, vramAddr=0x6c, masterNPC=0x04, masterOffset=0x2, masterOffsetAxis=true, x=0x27, y=0x2b, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {39, 20, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map204_npc0',
	},

	-- maps[204].doors[0] = {pos={x=39, y=51}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=16, y=43}}
	{
		class = "Door",
		pos = {39, 12, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 198,
			pos = {16, 43},
			dir = 2,
		},
	},
}
