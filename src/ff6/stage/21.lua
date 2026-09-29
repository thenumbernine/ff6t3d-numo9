-- generated with ff6t3d/scripts/build-stages.lua


-- map 21
return {
	{
		class = "World",
		name = "generated maps #21",
		originalIndex = 21,
		size = {64, 64},
		palette = 47,
		paletteOffset = 0,
	},

	-- maps[21].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x33f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x25, y=0x19, speed=0x2, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {37, 38, -1},
		animIndex = 57,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 831,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map21_npc0',
	},

	-- maps[21].npcs[1] = {script=0x05eb3, palette=0x5, flag=0x300, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x23, y=0x10, speed=0x3, graphics=13, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {35, 47, -1},
		animIndex = 14,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 768,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map21_npc1',
	},

	-- maps[21].touchTriggers[0] = {pos={x=30, y=22}, script={lo=54410, hi=2}}
	{
		class = "TouchTrigger",
		pos = {30, 41, 0},
		size = {1, 1, 1},
		touchID = 'map21_touch0',
	},

	-- maps[21].touchTriggers[1] = {pos={x=31, y=22}, script={lo=54410, hi=2}}
	{
		class = "TouchTrigger",
		pos = {31, 41, 0},
		size = {1, 1, 1},
		touchID = 'map21_touch1',
	},

	-- maps[21].touchTriggers[2] = {pos={x=32, y=22}, script={lo=54410, hi=2}}
	{
		class = "TouchTrigger",
		pos = {32, 41, 0},
		size = {1, 1, 1},
		touchID = 'map21_touch2',
	},

	-- maps[21].doors[0] = {pos={x=37, y=25}, mapIndex=41, destFacingDir=1, unknown_3_6=0, dest={x=19, y=51}}
	{
		class = "Door",
		pos = {37, 38, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 41,
			pos = {19, 51},
			dir = 1,
		},
	},

	-- maps[21].doors[1] = {pos={x=24, y=10}, mapIndex=41, destFacingDir=1, unknown_3_6=0, dest={x=108, y=12}}
	{
		class = "Door",
		pos = {24, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 41,
			pos = {108, 12},
			dir = 1,
		},
	},

	-- maps[21].doors[2] = {pos={x=31, y=10}, mapIndex=41, destFacingDir=3, unknown_3_6=0, dest={x=116, y=12}}
	{
		class = "Door",
		pos = {31, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 41,
			pos = {116, 12},
			dir = 3,
		},
	},

	-- maps[21].bigdoors[0] = {pos={x=23, y=52}, length=0x06, mapIndex=0x014, destFacingDir=0x2, unknown_3_6=0x0, dest={x=38, y=2}}
	{
		class = "Door",
		pos = {23, 11, 0},
		size = {7, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {38, 2},
			dir = 2,
		},
	},

	-- maps[21].bigdoors[1] = {pos={x=30, y=20}, length=0x02, mapIndex=0x02b, destFacingDir=0x0, unknown_3_6=0x0, dest={x=108, y=59}}
	{
		class = "Door",
		pos = {30, 43, 0},
		size = {3, 1, 1},
		doorInfo = {
			mapIndex = 43,
			pos = {108, 59},
			dir = 0,
		},
	},

	-- maps[21].bigdoors[2] = {pos={x=34, y=1}, length=0x04, mapIndex=0x016, destFacingDir=0x0, unknown_3_6=0x0, dest={x=19, y=39}}
	{
		class = "Door",
		pos = {34, 62, 0},
		size = {5, 1, 1},
		doorInfo = {
			mapIndex = 22,
			pos = {19, 39},
			dir = 0,
		},
	},
}
