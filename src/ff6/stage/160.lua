-- generated with ff6t3d/scripts/build-stages.lua


-- map 160 - INN
return {
	{
		class = "World",
		name = "generated maps #160",
		originalName = "INN",
		originalIndex = 160,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[160].npcs[0] = {script=0x26653, palette=0x1, flag=0x353, vramAddr=0x53, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x18, y=0x0f, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {24, 48, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 851,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map160_npc0',
	},

	-- maps[160].doors[0] = {pos={x=23, y=24}, mapIndex=157, destFacingDir=2, unknown_3_6=0, dest={x=22, y=37}}
	{
		class = "Door",
		pos = {23, 39, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 157,
			pos = {22, 37},
			dir = 2,
		},
	},
}
