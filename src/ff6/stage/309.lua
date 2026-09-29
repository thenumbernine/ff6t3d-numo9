-- generated with ff6t3d/scripts/build-stages.lua


-- map 309 - WEAPON SHOP
return {
	{
		class = "World",
		name = "generated maps #309",
		originalName = "WEAPON SHOP",
		originalIndex = 309,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
		showTimer = true,
	},

	-- maps[309].npcs[0] = {script=0x25ce2, palette=0x0, flag=0x362, vramAddr=0x62, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x26, y=0x2b, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {38, 20, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 866,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map309_npc0',
	},

	-- maps[309].touchTriggers[0] = {pos={x=39, y=51}, script={lo=23601, hi=2}}
	{
		class = "TouchTrigger",
		pos = {39, 12, 0},
		size = {1, 1, 1},
		touchID = 'map309_touch0',
	},
}
