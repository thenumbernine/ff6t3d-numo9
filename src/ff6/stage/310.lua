-- generated with ff6t3d/scripts/build-stages.lua


-- map 310 - ARMOR SHOP
return {
	{
		class = "World",
		name = "generated maps #310",
		originalName = "ARMOR SHOP",
		originalIndex = 310,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
		showTimer = true,
	},

	-- maps[310].npcs[0] = {script=0x25cee, palette=0x3, flag=0x362, vramAddr=0x6e, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x3a, y=0x2d, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 18, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 866,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map310_npc0',
	},

	-- maps[310].touchTriggers[0] = {pos={x=56, y=52}, script={lo=23621, hi=2}}
	{
		class = "TouchTrigger",
		pos = {56, 11, 0},
		size = {1, 1, 1},
		touchID = 'map310_touch0',
	},
}
