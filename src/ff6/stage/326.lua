-- generated with ff6t3d/scripts/build-stages.lua


-- map 326 - WEAPON SHOP
return {
	{
		class = "World",
		name = "generated maps #326",
		originalName = "WEAPON SHOP",
		originalIndex = 326,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[326].npcs[0] = {script=0x260a2, palette=0x1, flag=0x35e, vramAddr=0x22, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x03, y=0x33, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {3, 12, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 862,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map326_npc0',
	},

	-- maps[326].npcs[1] = {script=0x25c05, palette=0x1, flag=0x35e, vramAddr=0x05, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x09, y=0x33, speed=0x0, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {9, 12, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 862,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 0,
		npcID = 'map326_npc1',
	},

	-- maps[326].treasures[0] = {pos={x=11, y=49}, flag=100, item="Tincture"}
	{
		class = "Treasure",
		standPos = {11, 14, -1},
		treasureFlagIndex = 100,
		items = {'Tincture'},
	},

	-- maps[326].touchTriggers[0] = {pos={x=4, y=56}, script={lo=24806, hi=2}}
	{
		class = "TouchTrigger",
		pos = {4, 7, 0},
		size = {1, 1, 1},
		touchID = 'map326_touch0',
	},
}
