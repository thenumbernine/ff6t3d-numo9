-- generated with ff6t3d/scripts/build-stages.lua


-- map 335
return {
	{
		class = "World",
		name = "generated maps #335",
		originalIndex = 335,
		size = {128, 64},
		palette = 56,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 218,
	},

	-- maps[335].npcs[0] = {script=0x218d9, palette=0x2, flag=0x3b3, vramAddr=0x59, hflip=true, masterNPC=0x18, masterOffset=0x0, isSlave=true, x=0x52, y=0x21, speed=0x3, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {82, 30, -1},
		animIndex = 58,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 947,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map335_npc0',
	},

	-- maps[335].doors[0] = {pos={x=82, y=43}, mapIndex=294, destFacingDir=2, unknown_3_6=0, dest={x=52, y=4}}
	{
		class = "Door",
		pos = {82, 20, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 294,
			pos = {52, 4},
			dir = 2,
		},
	},

	-- maps[335].doors[1] = {pos={x=77, y=31}, mapIndex=354, destFacingDir=0, unknown_3_6=0, dest={x=51, y=44}}
	{
		class = "Door",
		pos = {77, 32, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 354,
			pos = {51, 44},
			dir = 0,
		},
	},
}
