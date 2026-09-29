-- generated with ff6t3d/scripts/build-stages.lua


-- map 186
return {
	{
		class = "World",
		name = "generated maps #186",
		originalIndex = 186,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[186].npcs[0] = {script=0x17854, palette=0x0, flag=0x200, vramAddr=0x54, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x75, y=0x1e, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {117, 33, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 512,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map186_npc0',
	},

	-- maps[186].treasures[0] = {pos={x=115, y=34}, flag=229, item="💍Hero Ring"}
	{
		class = "Treasure",
		standPos = {115, 29, -1},
		treasureFlagIndex = 229,
		items = {'💍Hero Ring'},
	},

	-- maps[186].doors[0] = {pos={x=119, y=38}, mapIndex=185, destFacingDir=2, unknown_3_6=0, dest={x=7, y=7}}
	{
		class = "Door",
		pos = {119, 25, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 185,
			pos = {7, 7},
			dir = 2,
		},
	},
}
