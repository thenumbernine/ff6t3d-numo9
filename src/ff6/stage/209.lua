-- generated with ff6t3d/scripts/build-stages.lua


-- map 209 - OWZER'S HOUSE
return {
	{
		class = "World",
		name = "generated maps #209",
		originalName = "OWZER'S HOUSE",
		originalIndex = 209,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[209].npcs[0] = {script=0x09337, palette=0x4, flag=0x02f, vramAddr=0x37, masterNPC=0x13, masterOffset=0x4, x=0x75, y=0x13, speed=0x2, graphics=43, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {117, 44, -1},
		animIndex = 44,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 47,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map209_npc0',
	},

	-- maps[209].npcs[1] = {script=0x093ef, palette=0x0, flag=0x000, vramAddr=0x6f, hflip=true, masterNPC=0x13, masterOffset=0x4, x=0x7c, y=0x0e, speed=0x3, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {124, 49, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 0,
		ff6DirIndex = 1,
		ff6WalkSpeed = 3,
		npcID = 'map209_npc1',
	},

	-- maps[209].npcs[2] = {script=0x093fa, palette=0x3, flag=0x031, vramAddr=0x7a, hflip=true, masterNPC=0x13, masterOffset=0x4, x=0x76, y=0x19, speed=0x0, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {118, 38, -1},
		animIndex = 90,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 49,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map209_npc2',
	},

	-- maps[209].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x192, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x63, y=0x15, speed=0x0, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {99, 42, -1},
		animIndex = 23,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 402,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map209_npc3',
	},

	-- maps[209].npcs[4] = {script=0x05eb3, palette=0x5, flag=0x1f2, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x63, y=0x15, speed=0x0, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {99, 42, -1},
		animIndex = 32,
		palette = 18,
		paletteOffset = 80,
		npcFlag = 498,
		ff6DirIndex = 2,
		ff6WalkSpeed = 0,
		npcID = 'map209_npc4',
	},

	-- maps[209].treasures[0] = {pos={x=125, y=11}, flag=66, item="Tincture"}
	{
		class = "Treasure",
		standPos = {125, 52, -1},
		treasureFlagIndex = 66,
		items = {'Tincture'},
	},

	-- maps[209].touchTriggers[0] = {pos={x=99, y=30}, script={lo=18350, hi=1}}
	{
		class = "TouchTrigger",
		pos = {99, 33, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch0',
	},

	-- maps[209].touchTriggers[1] = {pos={x=111, y=18}, script={lo=18420, hi=1}}
	{
		class = "TouchTrigger",
		pos = {111, 45, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch1',
	},

	-- maps[209].touchTriggers[2] = {pos={x=111, y=25}, script={lo=18500, hi=1}}
	{
		class = "TouchTrigger",
		pos = {111, 38, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch2',
	},

	-- maps[209].touchTriggers[3] = {pos={x=105, y=29}, script={lo=18512, hi=1}}
	{
		class = "TouchTrigger",
		pos = {105, 34, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch3',
	},

	-- maps[209].touchTriggers[4] = {pos={x=105, y=22}, script={lo=18524, hi=1}}
	{
		class = "TouchTrigger",
		pos = {105, 41, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch4',
	},

	-- maps[209].touchTriggers[5] = {pos={x=99, y=16}, script={lo=18548, hi=1}}
	{
		class = "TouchTrigger",
		pos = {99, 47, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch5',
	},

	-- maps[209].touchTriggers[6] = {pos={x=105, y=15}, script={lo=18536, hi=1}}
	{
		class = "TouchTrigger",
		pos = {105, 48, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch6',
	},

	-- maps[209].touchTriggers[7] = {pos={x=99, y=23}, script={lo=19280, hi=1}}
	{
		class = "TouchTrigger",
		pos = {99, 40, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch7',
	},

	-- maps[209].touchTriggers[8] = {pos={x=114, y=11}, script={lo=18294, hi=1}}
	{
		class = "TouchTrigger",
		pos = {114, 52, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch8',
	},

	-- maps[209].touchTriggers[9] = {pos={x=118, y=14}, script={lo=18736, hi=1}}
	{
		class = "TouchTrigger",
		pos = {118, 49, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch9',
	},

	-- maps[209].touchTriggers[10] = {pos={x=116, y=17}, script={lo=18579, hi=1}}
	{
		class = "TouchTrigger",
		pos = {116, 46, 0},
		size = {1, 1, 1},
		touchID = 'map209_touch10',
	},

	-- maps[209].doors[0] = {pos={x=118, y=29}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=16, y=14}}
	{
		class = "Door",
		pos = {118, 34, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 198,
			pos = {16, 14},
			dir = 2,
		},
	},

	-- maps[209].doors[1] = {pos={x=99, y=29}, mapIndex=207, destFacingDir=0, unknown_3_6=0, dest={x=127, y=51}}
	{
		class = "Door",
		pos = {99, 34, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 207,
			pos = {127, 51},
			dir = 0,
		},
	},
}
