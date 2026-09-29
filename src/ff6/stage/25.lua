-- generated with ff6t3d/scripts/build-stages.lua


-- map 25 - ARMOR SHOP
return {
	{
		class = "World",
		name = "generated maps #25",
		originalName = "ARMOR SHOP",
		originalIndex = 25,
		size = {128, 64},
		palette = 59,
		paletteOffset = 128,
	},

	-- maps[25].npcs[0] = {script=0x2d262, palette=0x1, flag=0x300, vramAddr=0x62, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x06, y=0x07, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 56, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 768,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map25_npc0',
	},

	-- maps[25].touchTriggers[0] = {pos={x=11, y=12}, script={lo=14539, hi=2}}
	{
		class = "TouchTrigger",
		pos = {11, 51, 0},
		size = {1, 1, 1},
		touchID = 'map25_touch0',
	},

	-- maps[25].touchTriggers[1] = {pos={x=6, y=15}, script={lo=14552, hi=2}}
	{
		class = "TouchTrigger",
		pos = {6, 48, 0},
		size = {1, 1, 1},
		touchID = 'map25_touch1',
	},

	-- maps[25].doors[0] = {pos={x=6, y=15}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=43, y=13}}
	{
		class = "Door",
		pos = {6, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {43, 13},
			dir = 2,
		},
	},

	-- maps[25].doors[1] = {pos={x=11, y=12}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=46, y=12}}
	{
		class = "Door",
		pos = {11, 51, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {46, 12},
			dir = 2,
		},
	},
}
