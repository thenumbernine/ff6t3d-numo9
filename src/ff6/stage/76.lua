-- generated with ff6t3d/scripts/build-stages.lua


-- map 76 - INN
return {
	{
		class = "World",
		name = "generated maps #76",
		originalName = "INN",
		originalIndex = 76,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[76].npcs[0] = {script=0x085e6, palette=0x1, flag=0x00c, vramAddr=0x66, hflip=true, masterNPC=0x05, masterOffset=0x4, x=0x57, y=0x0a, speed=0x1, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {87, 53, -1},
		animIndex = 20,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 12,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map76_npc0',
	},

	-- maps[76].npcs[1] = {script=0x07890, palette=0x1, flag=0x079, vramAddr=0x10, hflip=true, masterNPC=0x18, masterOffset=0x3, x=0x59, y=0x07, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {89, 56, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 121,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map76_npc1',
	},

	-- maps[76].npcs[2] = {script=0x07878, palette=0x1, flag=0x000, vramAddr=0x78, masterNPC=0x18, masterOffset=0x3, x=0x33, y=0x09, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {51, 54, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map76_npc2',
	},

	-- maps[76].npcs[3] = {script=0x07894, palette=0x1, flag=0x000, vramAddr=0x14, hflip=true, masterNPC=0x18, masterOffset=0x3, x=0x51, y=0x11, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {81, 46, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map76_npc3',
	},

	-- maps[76].npcs[4] = {script=0x078dc, palette=0x1, flag=0x058, vramAddr=0x5c, hflip=true, masterNPC=0x18, masterOffset=0x3, x=0x33, y=0x0b, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {51, 52, -1},
		animIndex = 20,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 88,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map76_npc4',
	},

	-- maps[76].npcs[5] = {script=0x0808d, palette=0x1, flag=0x07e, vramAddr=0x0d, hflip=true, masterNPC=0x00, masterOffset=0x4, x=0x58, y=0x0b, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {88, 52, -1},
		animIndex = 5,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 126,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map76_npc5',
	},

	-- maps[76].npcs[6] = {script=0x05eb3, palette=0x3, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x57, y=0x14, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {87, 43, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 255,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map76_npc6',
	},

	-- maps[76].touchTriggers[0] = {pos={x=52, y=15}, script={lo=32658, hi=0}}
	{
		class = "TouchTrigger",
		pos = {52, 48, 0},
		size = {1, 1, 1},
		touchID = 'map76_touch0',
	},

	-- maps[76].doors[0] = {pos={x=52, y=15}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=15, y=39}}
	{
		class = "Door",
		pos = {52, 48, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 75,
			pos = {15, 39},
			dir = 2,
		},
	},

	-- maps[76].doors[1] = {pos={x=48, y=3}, mapIndex=76, destFacingDir=3, unknown_3_6=0, dest={x=69, y=10}}
	{
		class = "Door",
		pos = {48, 60, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 76,
			pos = {69, 10},
			dir = 3,
		},
	},

	-- maps[76].doors[2] = {pos={x=70, y=11}, mapIndex=76, destFacingDir=1, unknown_3_6=0, dest={x=49, y=4}}
	{
		class = "Door",
		pos = {70, 52, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 76,
			pos = {49, 4},
			dir = 1,
		},
	},

	-- maps[76].doors[3] = {pos={x=87, y=21}, mapIndex=78, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=28, y=38}}
	{
		class = "Door",
		pos = {87, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 78,
			pos = {28, 38},
			dir = 2,
			showDestName = true,
		},
	},
}
