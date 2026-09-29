-- generated with ff6t3d/scripts/build-stages.lua


-- map 26 - ITEM SHOP
return {
	{
		class = "World",
		name = "generated maps #26",
		originalName = "ITEM SHOP",
		originalIndex = 26,
		size = {128, 64},
		palette = 59,
		paletteOffset = 128,
	},

	-- maps[26].npcs[0] = {script=0x2d28c, palette=0x1, flag=0x300, vramAddr=0x0c, hflip=true, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x2c, y=0x08, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {44, 55, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 768,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map26_npc0',
	},

	-- maps[26].touchTriggers[0] = {pos={x=44, y=14}, script={lo=14565, hi=2}}
	{
		class = "TouchTrigger",
		pos = {44, 49, 0},
		size = {1, 1, 1},
		touchID = 'map26_touch0',
	},

	-- maps[26].doors[0] = {pos={x=44, y=14}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=41, y=24}}
	{
		class = "Door",
		pos = {44, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {41, 24},
			dir = 2,
		},
	},
}
