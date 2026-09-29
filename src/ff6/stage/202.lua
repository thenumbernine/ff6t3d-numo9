-- generated with ff6t3d/scripts/build-stages.lua


-- map 202 - RELICS
return {
	{
		class = "World",
		name = "generated maps #202",
		originalName = "RELICS",
		originalIndex = 202,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[202].npcs[0] = {script=0x14484, palette=0x1, flag=0x000, vramAddr=0x04, hflip=true, masterNPC=0x04, masterOffset=0x2, masterOffsetAxis=true, x=0x36, y=0x10, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {54, 47, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map202_npc0',
	},

	-- maps[202].doors[0] = {pos={x=54, y=23}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=5, y=27}}
	{
		class = "Door",
		pos = {54, 40, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 198,
			pos = {5, 27},
			dir = 2,
		},
	},
}
