-- generated with ff6t3d/scripts/build-stages.lua


-- map 355
return {
	{
		class = "World",
		name = "generated maps #355",
		originalIndex = 355,
		size = {128, 64},
		palette = 53,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 220,
	},

	-- maps[355].npcs[0] = {script=0x14004, palette=0x4, flag=0x3a4, vramAddr=0x04, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x23, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {35, 57, -1},
		animIndex = 118,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 932,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map355_npc0',
	},

	-- maps[355].npcs[1] = {script=0x14004, palette=0x4, flag=0x3a4, vramAddr=0x04, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x27, showRider_or_specialGraphics=true, y=0x09, speed=0x0, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {39, 54, -1},
		animIndex = 118,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 932,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map355_npc1',
	},

	-- maps[355].npcs[2] = {script=0x14004, palette=0x4, flag=0x3a4, vramAddr=0x04, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x2b, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {43, 57, -1},
		animIndex = 118,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 932,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map355_npc2',
	},

	-- maps[355].npcs[3] = {script=0x08000, palette=0x7, flag=0x3b0, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x3f, showRider_or_specialGraphics=true, y=0x09, speed=0x0, graphics=156, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {63, 54, -1},
		animIndex = 157,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 944,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map355_npc3',
	},

	-- maps[355].npcs[4] = {script=0x08082, palette=0x7, flag=0x3b0, vramAddr=0x02, hflip=true, masterNPC=0x00, masterOffset=0x4, x=0x40, showRider_or_specialGraphics=true, y=0x0b, speed=0x0, graphics=160, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {64, 52, -1},
		animIndex = 161,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 944,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map355_npc4',
	},

	-- maps[355].npcs[5] = {script=0x08092, palette=0x7, flag=0x3b0, vramAddr=0x12, hflip=true, masterNPC=0x00, masterOffset=0x4, x=0x3f, showRider_or_specialGraphics=true, y=0x0b, speed=0x0, graphics=161, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {63, 52, -1},
		animIndex = 162,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 944,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map355_npc5',
	},

	-- maps[355].npcs[6] = {script=0x05eb3, palette=0x6, flag=0x3b8, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x40, y=0x0b, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {64, 52, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 952,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map355_npc6',
	},

	-- maps[355].touchTriggers[0] = {pos={x=35, y=9}, script={lo=5528, hi=2}}
	{
		class = "TouchTrigger",
		pos = {35, 54, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch0',
	},

	-- maps[355].touchTriggers[1] = {pos={x=43, y=9}, script={lo=5554, hi=2}}
	{
		class = "TouchTrigger",
		pos = {43, 54, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch1',
	},

	-- maps[355].touchTriggers[2] = {pos={x=39, y=9}, script={lo=5580, hi=2}}
	{
		class = "TouchTrigger",
		pos = {39, 54, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch2',
	},

	-- maps[355].touchTriggers[3] = {pos={x=35, y=6}, script={lo=5580, hi=2}}
	{
		class = "TouchTrigger",
		pos = {35, 57, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch3',
	},

	-- maps[355].touchTriggers[4] = {pos={x=43, y=6}, script={lo=5580, hi=2}}
	{
		class = "TouchTrigger",
		pos = {43, 57, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch4',
	},

	-- maps[355].touchTriggers[5] = {pos={x=39, y=20}, script={lo=5784, hi=2}}
	{
		class = "TouchTrigger",
		pos = {39, 43, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch5',
	},

	-- maps[355].touchTriggers[6] = {pos={x=64, y=12}, script={lo=5846, hi=2}}
	{
		class = "TouchTrigger",
		pos = {64, 51, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch6',
	},

	-- maps[355].touchTriggers[7] = {pos={x=64, y=11}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {64, 52, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch7',
	},

	-- maps[355].touchTriggers[8] = {pos={x=64, y=10}, script={lo=6147, hi=2}}
	{
		class = "TouchTrigger",
		pos = {64, 53, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch8',
	},

	-- maps[355].touchTriggers[9] = {pos={x=64, y=8}, script={lo=6165, hi=2}}
	{
		class = "TouchTrigger",
		pos = {64, 55, 0},
		size = {1, 1, 1},
		touchID = 'map355_touch9',
	},

	-- maps[355].doors[0] = {pos={x=64, y=21}, mapIndex=291, destFacingDir=2, unknown_3_6=0, dest={x=6, y=11}}
	{
		class = "Door",
		pos = {64, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 291,
			pos = {6, 11},
			dir = 2,
		},
	},

	-- maps[355].doors[1] = {pos={x=31, y=8}, mapIndex=291, destFacingDir=0, unknown_3_6=0, dest={x=6, y=15}}
	{
		class = "Door",
		pos = {31, 55, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 291,
			pos = {6, 15},
			dir = 0,
		},
	},

	-- maps[355].doors[2] = {pos={x=47, y=8}, mapIndex=291, destFacingDir=0, unknown_3_6=0, dest={x=18, y=15}}
	{
		class = "Door",
		pos = {47, 55, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 291,
			pos = {18, 15},
			dir = 0,
		},
	},

	-- maps[355].doors[3] = {pos={x=31, y=18}, mapIndex=337, destFacingDir=2, unknown_3_6=0, dest={x=2, y=6}}
	{
		class = "Door",
		pos = {31, 45, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 337,
			pos = {2, 6},
			dir = 2,
		},
	},

	-- maps[355].doors[4] = {pos={x=35, y=18}, mapIndex=337, destFacingDir=2, unknown_3_6=0, dest={x=4, y=6}}
	{
		class = "Door",
		pos = {35, 45, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 337,
			pos = {4, 6},
			dir = 2,
		},
	},

	-- maps[355].doors[5] = {pos={x=47, y=18}, mapIndex=337, destFacingDir=2, unknown_3_6=0, dest={x=14, y=6}}
	{
		class = "Door",
		pos = {47, 45, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 337,
			pos = {14, 6},
			dir = 2,
		},
	},

	-- maps[355].doors[6] = {pos={x=43, y=18}, mapIndex=337, destFacingDir=2, unknown_3_6=0, dest={x=12, y=6}}
	{
		class = "Door",
		pos = {43, 45, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 337,
			pos = {12, 6},
			dir = 2,
		},
	},

	-- maps[355].doors[7] = {pos={x=39, y=4}, mapIndex=291, destFacingDir=0, unknown_3_6=0, dest={x=12, y=16}}
	{
		class = "Door",
		pos = {39, 59, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 291,
			pos = {12, 16},
			dir = 0,
		},
	},

	-- maps[355].doors[8] = {pos={x=64, y=6}, mapIndex=411, destFacingDir=0, unknown_3_6=0, dest={x=103, y=48}}
	{
		class = "Door",
		pos = {64, 57, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 411,
			pos = {103, 48},
			dir = 0,
		},
	},
}
