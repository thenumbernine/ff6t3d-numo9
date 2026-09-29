-- generated with ff6t3d/scripts/build-stages.lua


-- map 272
return {
	{
		class = "World",
		name = "generated maps #272",
		originalIndex = 272,
		size = {64, 64},
		palette = 53,
		paletteOffset = 0,
	},

	-- maps[272].npcs[0] = {script=0x28022, palette=0x3, flag=0x344, vramAddr=0x22, masterNPC=0x00, masterOffset=0x4, isSlave=true, x=0x09, y=0x33, speed=0x1, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {9, 12, -1},
		animIndex = 48,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 836,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map272_npc0',
	},

	-- maps[272].npcs[1] = {script=0x00080, palette=0x7, flag=0x344, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x08, showRider_or_specialGraphics=true, y=0x32, speed=0x1, graphics=120, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 13, -1},
		animIndex = 121,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 836,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map272_npc1',
	},

	-- maps[272].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x03, y=0x37, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
	{
		class = "NPC",
		standPos = {3, 8, -1},
		animIndex = 112,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 818,
		ff6DirIndex = 3,
		ff6WalkSpeed = 2,
		npcID = 'map272_npc2',
	},

	-- maps[272].npcs[3] = {script=0x18302, palette=0x7, flag=0x344, vramAddr=0x02, masterNPC=0x03, masterOffset=0x4, masterOffsetAxis=true, x=0x0b, showRider_or_specialGraphics=true, y=0x34, speed=0x1, graphics=139, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 11, -1},
		animIndex = 140,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 836,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map272_npc3',
	},

	-- maps[272].npcs[4] = {script=0x18303, palette=0x7, flag=0x344, vramAddr=0x03, masterNPC=0x03, masterOffset=0x4, masterOffsetAxis=true, x=0x0b, showRider_or_specialGraphics=true, y=0x35, speed=0x1, graphics=141, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {11, 10, -1},
		animIndex = 142,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 836,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map272_npc4',
	},

	-- maps[272].npcs[5] = {script=0x18504, palette=0x7, flag=0x344, vramAddr=0x04, masterNPC=0x05, masterOffset=0x4, masterOffsetAxis=true, x=0x0c, showRider_or_specialGraphics=true, y=0x34, speed=0x1, graphics=140, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 11, -1},
		animIndex = 141,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 836,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map272_npc5',
	},

	-- maps[272].npcs[6] = {script=0x18505, palette=0x7, flag=0x344, vramAddr=0x05, masterNPC=0x05, masterOffset=0x4, masterOffsetAxis=true, x=0x0c, showRider_or_specialGraphics=true, y=0x35, speed=0x1, graphics=142, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {12, 10, -1},
		animIndex = 143,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 836,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map272_npc6',
	},

	-- maps[272].touchTriggers[0] = {pos={x=3, y=55}, script={lo=39659, hi=2}}
	{
		class = "TouchTrigger",
		pos = {3, 8, 0},
		size = {1, 1, 1},
		touchID = 'map272_touch0',
	},
}
