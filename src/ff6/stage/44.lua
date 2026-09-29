-- generated with ff6t3d/scripts/build-stages.lua


-- map 44
return {
	{
		class = "World",
		name = "generated maps #44",
		originalIndex = 44,
		size = {128, 64},
		palette = 43,
		paletteOffset = 128,
		allowWarp = true,
	},

	-- maps[44].npcs[0] = {script=0x2396c, palette=0x5, flag=0x38d, vramAddr=0x6c, masterNPC=0x19, masterOffset=0x1, isSlave=true, x=0x79, y=0x2e, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {121, 17, -1},
		animIndex = 11,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 909,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map44_npc0',
	},

	-- maps[44].treasures[0] = {pos={x=98, y=53}, flag=13, item="💍Ribbon"}
	{
		class = "Treasure",
		standPos = {98, 10, -1},
		treasureFlagIndex = 13,
		items = {'💍Ribbon'},
	},

	-- maps[44].treasures[1] = {pos={x=121, y=45}, flag=207, item="💍Moogle Charm"}
	{
		class = "Treasure",
		standPos = {121, 18, -1},
		treasureFlagIndex = 207,
		items = {'💍Moogle Charm'},
	},

	-- maps[44].doors[0] = {pos={x=121, y=61}, mapIndex=37, destFacingDir=2, unknown_3_6=0, dest={x=14, y=8}}
	{
		class = "Door",
		pos = {121, 2, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 37,
			pos = {14, 8},
			dir = 2,
		},
	},

	-- maps[44].doors[1] = {pos={x=106, y=55}, mapIndex=38, destFacingDir=2, unknown_3_6=0, dest={x=49, y=22}}
	{
		class = "Door",
		pos = {106, 8, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 38,
			pos = {49, 22},
			dir = 2,
		},
	},
}
