-- generated with ff6t3d/scripts/build-stages.lua


-- map 278
return {
	{
		class = "World",
		name = "generated maps #278",
		originalIndex = 278,
		size = {16, 16},
		palette = 45,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 171,
	},

	-- maps[278].npcs[0] = {script=0x181c6, palette=0x3, flag=0x24b, vramAddr=0x46, hflip=true, masterNPC=0x01, masterOffset=0x4, masterOffsetAxis=true, x=0x08, y=0x05, speed=0x0, graphics=12, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 10, -1},
		animIndex = 13,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 587,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map278_npc0',
	},

	-- maps[278].doors[0] = {pos={x=8, y=13}, mapIndex=280, destFacingDir=2, unknown_3_6=0, dest={x=5, y=44}}
	{
		class = "Door",
		pos = {8, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 280,
			pos = {5, 44},
			dir = 2,
		},
	},
}
