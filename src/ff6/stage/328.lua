-- generated with ff6t3d/scripts/build-stages.lua


-- map 328 - ITEM SHOP
return {
	{
		class = "World",
		name = "generated maps #328",
		originalName = "ITEM SHOP",
		originalIndex = 328,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[328].npcs[0] = {script=0x260ba, palette=0x1, flag=0x35e, vramAddr=0x3a, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x25, y=0x2f, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {37, 16, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 862,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map328_npc0',
	},

	-- maps[328].touchTriggers[0] = {pos={x=37, y=55}, script={lo=24846, hi=2}}
	{
		class = "TouchTrigger",
		pos = {37, 8, 0},
		size = {1, 1, 1},
		touchID = 'map328_touch0',
	},
}
