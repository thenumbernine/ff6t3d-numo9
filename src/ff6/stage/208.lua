-- generated with ff6t3d/scripts/build-stages.lua


-- map 208 - OWZER'S HOUSE
return {
	{
		class = "World",
		name = "generated maps #208",
		originalName = "OWZER'S HOUSE",
		originalIndex = 208,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[208].npcs[0] = {script=0x08000, palette=0x6, flag=0x18f, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x4a, showRider_or_specialGraphics=true, y=0x08, speed=0x0, graphics=148, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {74, 55, -1},
		animIndex = 149,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 399,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map208_npc0',
	},

	-- maps[208].npcs[1] = {script=0x08102, palette=0x6, flag=0x190, vramAddr=0x02, masterNPC=0x01, masterOffset=0x4, x=0x4a, showRider_or_specialGraphics=true, y=0x0a, speed=0x0, graphics=146, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {74, 53, -1},
		animIndex = 147,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 400,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map208_npc1',
	},

	-- maps[208].npcs[2] = {script=0x08203, palette=0x6, flag=0x191, vramAddr=0x03, masterNPC=0x02, masterOffset=0x4, x=0x4b, showRider_or_specialGraphics=true, y=0x0a, speed=0x0, graphics=147, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {75, 53, -1},
		animIndex = 148,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 401,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map208_npc2',
	},

	-- maps[208].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x187, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4b, y=0x0b, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {75, 52, -1},
		animIndex = 9,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 391,
		ff6DirIndex = 0,
		ff6WalkSpeed = 2,
		npcID = 'map208_npc3',
	},

	-- maps[208].npcs[4] = {script=0x14cfa, palette=0x3, flag=0x188, vramAddr=0x7a, hflip=true, masterNPC=0x0c, masterOffset=0x2, masterOffsetAxis=true, x=0x4b, y=0x0e, speed=0x0, graphics=79, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
	{
		class = "NPC",
		standPos = {75, 49, -1},
		animIndex = 80,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 392,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map208_npc4',
	},

	-- maps[208].npcs[5] = {script=0x05eb3, palette=0x3, flag=0x188, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4c, y=0x0e, speed=0x0, graphics=80, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
	{
		class = "NPC",
		standPos = {76, 49, -1},
		animIndex = 81,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 392,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map208_npc5',
	},

	-- maps[208].touchTriggers[0] = {pos={x=80, y=14}, script={lo=19910, hi=1}}
	{
		class = "TouchTrigger",
		pos = {80, 49, 0},
		size = {1, 1, 1},
		touchID = 'map208_touch0',
	},

	-- maps[208].touchTriggers[1] = {pos={x=75, y=20}, script={lo=19681, hi=1}}
	{
		class = "TouchTrigger",
		pos = {75, 43, 0},
		size = {1, 1, 1},
		touchID = 'map208_touch1',
	},

	-- maps[208].doors[0] = {pos={x=75, y=37}, mapIndex=207, destFacingDir=2, unknown_3_6=0, dest={x=88, y=37}}
	{
		class = "Door",
		pos = {75, 26, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 207,
			pos = {88, 37},
			dir = 2,
		},
	},
}
