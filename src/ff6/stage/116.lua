-- generated with ff6t3d/scripts/build-stages.lua


-- map 116
return {
	{
		class = "World",
		name = "generated maps #116",
		originalIndex = 116,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[116].npcs[0] = {script=0x16828, palette=0x0, flag=0x125, vramAddr=0x28, masterNPC=0x08, masterOffset=0x3, masterOffsetAxis=true, x=0x73, y=0x09, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {115, 54, -1},
		animIndex = 24,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 293,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map116_npc0',
	},

	-- maps[116].touchTriggers[0] = {pos={x=118, y=9}, script={lo=26898, hi=1}}
	{
		class = "TouchTrigger",
		pos = {118, 54, 0},
		size = {1, 1, 1},
		touchID = 'map116_touch0',
	},

	-- maps[116].touchTriggers[1] = {pos={x=113, y=9}, script={lo=26964, hi=1}}
	{
		class = "TouchTrigger",
		pos = {113, 54, 0},
		size = {1, 1, 1},
		touchID = 'map116_touch1',
	},

	-- maps[116].touchTriggers[2] = {pos={x=116, y=15}, script={lo=24443, hi=1}}
	{
		class = "TouchTrigger",
		pos = {116, 48, 0},
		size = {1, 1, 1},
		touchID = 'map116_touch2',
	},

	-- maps[116].doors[0] = {pos={x=116, y=15}, mapIndex=115, destFacingDir=2, unknown_3_6=0, dest={x=7, y=7}}
	{
		class = "Door",
		pos = {116, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 115,
			pos = {7, 7},
			dir = 2,
		},
	},
}
