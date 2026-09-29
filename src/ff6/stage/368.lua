-- generated with ff6t3d/scripts/build-stages.lua


-- map 368
return {
	{
		class = "World",
		name = "generated maps #368",
		originalIndex = 368,
		size = {16, 16},
		palette = 51,
		paletteOffset = 0,
		randomBattleIndex = 156,
	},

	-- maps[368].npcs[0] = {script=0x2558b, palette=0x2, flag=0x394, vramAddr=0x0b, hflip=true, masterNPC=0x15, masterOffset=0x2, isSlave=true, x=0x05, y=0x09, speed=0x0, graphics=57, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {5, 6, -1},
		animIndex = 58,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 916,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map368_npc0',
	},

	-- maps[368].treasures[0] = {pos={x=7, y=6}, flag=182, item="🔪Stunner"}
	{
		class = "Treasure",
		standPos = {7, 9, -1},
		treasureFlagIndex = 182,
		items = {'🔪Stunner'},
	},

	-- maps[368].doors[0] = {pos={x=7, y=13}, mapIndex=360, destFacingDir=2, unknown_3_6=0, dest={x=10, y=11}}
	{
		class = "Door",
		pos = {7, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 360,
			pos = {10, 11},
			dir = 2,
		},
	},
}
