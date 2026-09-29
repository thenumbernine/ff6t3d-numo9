-- generated with ff6t3d/scripts/build-stages.lua


-- map 266
return {
	{
		class = "World",
		name = "generated maps #266",
		originalIndex = 266,
		size = {16, 16},
		palette = 53,
		paletteOffset = 0,
		allowWarp = true,
	},

	-- maps[266].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x344, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x00, speed=0x2, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 15, -1},
		animIndex = 48,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 836,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map266_npc0',
	},

	-- maps[266].npcs[1] = {script=0x00084, palette=0x6, flag=0x344, vramAddr=0x04, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x07, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=120, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 15, -1},
		animIndex = 121,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 836,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map266_npc1',
	},
}
