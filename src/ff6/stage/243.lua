-- generated with ff6t3d/scripts/build-stages.lua


-- map 243 - IMPERIAL CASTLE
return {
	{
		class = "World",
		name = "generated maps #243",
		originalName = "IMPERIAL CASTLE",
		originalIndex = 243,
		size = {32, 32},
		palette = 55,
		paletteOffset = 128,
		showTimer = true,
	},

	-- maps[243].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x15, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {0, 10, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 812,
		ff6DirIndex = 1,
		ff6WalkSpeed = 3,
		npcID = 'map243_npc0',
	},

	-- maps[243].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x0d, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {18, 18, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 812,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map243_npc1',
	},

	-- maps[243].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0d, speed=0x3, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {15, 18, -1},
		animIndex = 63,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 812,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map243_npc2',
	},

	-- maps[243].npcs[3] = {script=0x2873b, palette=0x1, flag=0x32b, vramAddr=0x3b, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x0c, showRider_or_specialGraphics=true, y=0x0e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 17, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 811,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		eventVehicle = 2,
		npcID = 'map243_npc3',
	},

	-- maps[243].npcs[4] = {script=0x28782, palette=0x1, flag=0x32b, vramAddr=0x02, hflip=true, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x12, showRider_or_specialGraphics=true, y=0x0e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {18, 17, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 811,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		eventVehicle = 2,
		npcID = 'map243_npc4',
	},

	-- maps[243].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x0d, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 18, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 812,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		npcID = 'map243_npc5',
	},

	-- maps[243].npcs[6] = {script=0x28796, palette=0x1, flag=0x334, vramAddr=0x16, hflip=true, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x08, y=0x12, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 13, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 820,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map243_npc6',
	},

	-- maps[243].npcs[7] = {script=0x2873b, palette=0x1, flag=0x334, vramAddr=0x3b, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x0c, showRider_or_specialGraphics=true, y=0x0e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 17, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 820,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		eventVehicle = 2,
		npcID = 'map243_npc7',
	},

	-- maps[243].npcs[8] = {script=0x28782, palette=0x1, flag=0x334, vramAddr=0x02, hflip=true, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x12, showRider_or_specialGraphics=true, y=0x0e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {18, 17, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 820,
		ff6DirIndex = 2,
		ff6WalkSpeed = 3,
		eventVehicle = 2,
		npcID = 'map243_npc8',
	},

	-- maps[243].touchTriggers[0] = {pos={x=11, y=25}, script={lo=38700, hi=2}}
	{
		class = "TouchTrigger",
		pos = {11, 6, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch0',
	},

	-- maps[243].touchTriggers[1] = {pos={x=15, y=26}, script={lo=38779, hi=2}}
	{
		class = "TouchTrigger",
		pos = {15, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch1',
	},

	-- maps[243].touchTriggers[2] = {pos={x=15, y=27}, script={lo=38785, hi=2}}
	{
		class = "TouchTrigger",
		pos = {15, 4, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch2',
	},

	-- maps[243].touchTriggers[3] = {pos={x=15, y=28}, script={lo=38785, hi=2}}
	{
		class = "TouchTrigger",
		pos = {15, 3, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch3',
	},

	-- maps[243].touchTriggers[4] = {pos={x=16, y=28}, script={lo=38785, hi=2}}
	{
		class = "TouchTrigger",
		pos = {16, 3, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch4',
	},

	-- maps[243].touchTriggers[5] = {pos={x=17, y=28}, script={lo=38785, hi=2}}
	{
		class = "TouchTrigger",
		pos = {17, 3, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch5',
	},

	-- maps[243].touchTriggers[6] = {pos={x=18, y=28}, script={lo=38785, hi=2}}
	{
		class = "TouchTrigger",
		pos = {18, 3, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch6',
	},

	-- maps[243].touchTriggers[7] = {pos={x=19, y=28}, script={lo=38785, hi=2}}
	{
		class = "TouchTrigger",
		pos = {19, 3, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch7',
	},

	-- maps[243].touchTriggers[8] = {pos={x=11, y=26}, script={lo=38986, hi=2}}
	{
		class = "TouchTrigger",
		pos = {11, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch8',
	},

	-- maps[243].touchTriggers[9] = {pos={x=12, y=26}, script={lo=38986, hi=2}}
	{
		class = "TouchTrigger",
		pos = {12, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch9',
	},

	-- maps[243].touchTriggers[10] = {pos={x=13, y=26}, script={lo=38986, hi=2}}
	{
		class = "TouchTrigger",
		pos = {13, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch10',
	},

	-- maps[243].touchTriggers[11] = {pos={x=14, y=26}, script={lo=38986, hi=2}}
	{
		class = "TouchTrigger",
		pos = {14, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch11',
	},

	-- maps[243].touchTriggers[12] = {pos={x=16, y=26}, script={lo=38986, hi=2}}
	{
		class = "TouchTrigger",
		pos = {16, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch12',
	},

	-- maps[243].touchTriggers[13] = {pos={x=17, y=26}, script={lo=38986, hi=2}}
	{
		class = "TouchTrigger",
		pos = {17, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch13',
	},

	-- maps[243].touchTriggers[14] = {pos={x=18, y=26}, script={lo=38986, hi=2}}
	{
		class = "TouchTrigger",
		pos = {18, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch14',
	},

	-- maps[243].touchTriggers[15] = {pos={x=19, y=26}, script={lo=38986, hi=2}}
	{
		class = "TouchTrigger",
		pos = {19, 5, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch15',
	},

	-- maps[243].touchTriggers[16] = {pos={x=8, y=18}, script={lo=33628, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 13, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch16',
	},

	-- maps[243].touchTriggers[17] = {pos={x=11, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {11, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch17',
	},

	-- maps[243].touchTriggers[18] = {pos={x=12, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {12, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch18',
	},

	-- maps[243].touchTriggers[19] = {pos={x=13, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {13, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch19',
	},

	-- maps[243].touchTriggers[20] = {pos={x=14, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {14, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch20',
	},

	-- maps[243].touchTriggers[21] = {pos={x=15, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {15, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch21',
	},

	-- maps[243].touchTriggers[22] = {pos={x=16, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {16, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch22',
	},

	-- maps[243].touchTriggers[23] = {pos={x=17, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {17, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch23',
	},

	-- maps[243].touchTriggers[24] = {pos={x=18, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {18, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch24',
	},

	-- maps[243].touchTriggers[25] = {pos={x=19, y=31}, script={lo=37721, hi=2}}
	{
		class = "TouchTrigger",
		pos = {19, 0, 0},
		size = {1, 1, 1},
		touchID = 'map243_touch25',
	},

	-- maps[243].doors[0] = {pos={x=15, y=8}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=23, y=33}}
	{
		class = "Door",
		pos = {15, 23, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 250,
			pos = {23, 33},
			dir = 0,
		},
	},
}
