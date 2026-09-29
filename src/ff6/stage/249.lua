-- generated with ff6t3d/scripts/build-stages.lua


-- map 249
return {
	{
		class = "World",
		name = "generated maps #249",
		originalIndex = 249,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
		allowWarp = true,
	},

	-- maps[249].npcs[0] = {script=0x29371, palette=0x3, flag=0x33c, vramAddr=0x71, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x14, y=0x1d, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {20, 34, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 828,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map249_npc0',
	},

	-- maps[249].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x32b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x1e, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {18, 33, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 811,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map249_npc1',
	},

	-- maps[249].npcs[2] = {script=0x05eb3, palette=0x3, flag=0x32b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x1e, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {22, 33, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 811,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map249_npc2',
	},

	-- maps[249].touchTriggers[0] = {pos={x=20, y=33}, script={lo=37641, hi=2}}
	{
		class = "TouchTrigger",
		pos = {20, 30, 0},
		size = {1, 1, 1},
		touchID = 'map249_touch0',
	},
}
