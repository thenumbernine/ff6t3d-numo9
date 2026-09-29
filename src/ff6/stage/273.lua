-- generated with ff6t3d/scripts/build-stages.lua


-- map 273
return {
	{
		class = "World",
		name = "generated maps #273",
		originalIndex = 273,
		size = {64, 64},
		palette = 53,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 106,
	},

	-- maps[273].npcs[0] = {script=0x279ed, palette=0x5, flag=0x349, vramAddr=0x6d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x19, y=0x33, speed=0x1, graphics=83, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
	{
		class = "NPC",
		standPos = {25, 12, -1},
		animIndex = 84,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 841,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map273_npc0',
	},

	-- maps[273].doors[0] = {pos={x=30, y=61}, mapIndex=271, destFacingDir=2, unknown_3_6=0, dest={x=3, y=28}}
	{
		class = "Door",
		pos = {30, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 271,
			pos = {3, 28},
			dir = 2,
		},
	},

	-- maps[273].doors[1] = {pos={x=25, y=50}, mapIndex=274, destFacingDir=0, unknown_3_6=0, dest={x=10, y=25}}
	{
		class = "Door",
		pos = {25, 13, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 274,
			pos = {10, 25},
			dir = 0,
		},
	},
}
