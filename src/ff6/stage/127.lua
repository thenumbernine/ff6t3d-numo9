-- generated with ff6t3d/scripts/build-stages.lua


-- map 127
return {
	{
		class = "World",
		name = "generated maps #127",
		originalIndex = 127,
		size = {16, 16},
		palette = 52,
		paletteOffset = 0,
	},

	-- maps[127].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x3ac, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x08, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {7, 7, -1},
		animIndex = 18,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 940,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map127_npc0',
	},

	-- maps[127].touchTriggers[0] = {pos={x=7, y=11}, script={lo=3032, hi=2}}
	{
		class = "TouchTrigger",
		pos = {7, 4, 0},
		size = {1, 1, 1},
		touchID = 'map127_touch0',
	},

	-- maps[127].doors[0] = {pos={x=7, y=1}, mapIndex=511, destFacingDir=0, unknown_3_6=0, dest={x=140, y=19}}
	{
		class = "Door",
		pos = {7, 14, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {140, 19},
			dir = 0,
		},
	},

	-- maps[127].doors[1] = {pos={x=7, y=9}, mapIndex=128, destFacingDir=0, unknown_3_6=0, dest={x=80, y=36}}
	{
		class = "Door",
		pos = {7, 6, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 128,
			pos = {80, 36},
			dir = 0,
		},
	},

	-- maps[127].bigdoors[0] = {pos={x=0, y=15}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=140, y=20}}
	{
		class = "Door",
		pos = {0, 0, 0},
		size = {16, 1, 1},
		doorInfo = {
			mapIndex = 511,
			pos = {140, 20},
			dir = 2,
		},
	},
}
