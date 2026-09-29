-- generated with ff6t3d/scripts/build-stages.lua


-- map 327 - ARMOR SHOP
return {
	{
		class = "World",
		name = "generated maps #327",
		originalName = "ARMOR SHOP",
		originalIndex = 327,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[327].npcs[0] = {script=0x260c6, palette=0x1, flag=0x35e, vramAddr=0x46, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x66, y=0x12, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {102, 45, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 862,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map327_npc0',
	},

	-- maps[327].npcs[1] = {script=0x25faf, palette=0x0, flag=0x35e, vramAddr=0x2f, hflip=true, masterNPC=0x1f, masterOffset=0x2, isSlave=true, x=0x54, y=0x08, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {84, 55, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 862,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map327_npc1',
	},

	-- maps[327].treasures[0] = {pos={x=94, y=20}, flag=101, empty=true}
	{
		class = "Treasure",
		standPos = {94, 43, -1},
		treasureFlagIndex = 101,
		treasureEmpty = true,
	},

	-- maps[327].treasures[1] = {pos={x=95, y=20}, flag=102, empty=true}
	{
		class = "Treasure",
		standPos = {95, 43, -1},
		treasureFlagIndex = 102,
		treasureEmpty = true,
	},

	-- maps[327].touchTriggers[0] = {pos={x=101, y=24}, script={lo=24826, hi=2}}
	{
		class = "TouchTrigger",
		pos = {101, 39, 0},
		size = {1, 1, 1},
		touchID = 'map327_touch0',
	},
}
