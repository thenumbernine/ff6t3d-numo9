-- generated with ff6t3d/scripts/build-stages.lua


-- map 307 - ITEM SHOP
return {
	{
		class = "World",
		name = "generated maps #307",
		originalName = "ITEM SHOP",
		originalIndex = 307,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
		showTimer = true,
	},

	-- maps[307].npcs[0] = {script=0x25c81, palette=0x0, flag=0x362, vramAddr=0x01, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x22, y=0x0f, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {34, 48, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 866,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map307_npc0',
	},

	-- maps[307].touchTriggers[0] = {pos={x=34, y=21}, script={lo=23561, hi=2}}
	{
		class = "TouchTrigger",
		pos = {34, 42, 0},
		size = {1, 1, 1},
		touchID = 'map307_touch0',
	},
}
