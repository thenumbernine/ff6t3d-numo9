-- generated with ff6t3d/scripts/build-stages.lua


-- map 245 - INN
return {
	{
		class = "World",
		name = "generated maps #245",
		originalName = "INN",
		originalIndex = 245,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
		allowWarp = true,
	},

	-- maps[245].npcs[0] = {script=0x29455, palette=0x1, flag=0x32b, vramAddr=0x55, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x10, y=0x32, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {16, 13, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 811,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map245_npc0',
	},

	-- maps[245].npcs[1] = {script=0x29459, palette=0x0, flag=0x32b, vramAddr=0x59, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x11, y=0x32, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {17, 13, -1},
		animIndex = 38,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 811,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map245_npc1',
	},

	-- maps[245].npcs[2] = {script=0x2945d, palette=0x3, flag=0x32b, vramAddr=0x5d, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x07, y=0x35, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 10, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 811,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map245_npc2',
	},

	-- maps[245].touchTriggers[0] = {pos={x=7, y=58}, script={lo=37621, hi=2}}
	{
		class = "TouchTrigger",
		pos = {7, 5, 0},
		size = {1, 1, 1},
		touchID = 'map245_touch0',
	},
}
