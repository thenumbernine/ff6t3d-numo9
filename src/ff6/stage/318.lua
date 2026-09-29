-- generated with ff6t3d/scripts/build-stages.lua


-- map 318
return {
	{
		class = "World",
		name = "generated maps #318",
		originalIndex = 318,
		size = {16, 16},
		palette = 52,
		paletteOffset = 128,
	},

	-- maps[318].npcs[0] = {script=0x00000, palette=0x6, flag=0x393, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x00, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {4, 15, -1},
		animIndex = 120,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 915,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map318_npc0',
	},

	-- maps[318].npcs[1] = {script=0x32000, palette=0x6, flag=0x393, vramAddr=0x00, masterNPC=0x00, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x11, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {5, -2, -1},
		animIndex = 120,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 915,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map318_npc1',
	},

	-- maps[318].npcs[2] = {script=0x34000, palette=0x6, flag=0x393, vramAddr=0x00, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x12, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {5, -3, -1},
		animIndex = 120,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 915,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map318_npc2',
	},

	-- maps[318].npcs[3] = {script=0x36001, palette=0x6, flag=0x393, vramAddr=0x01, masterNPC=0x00, masterOffset=0x3, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x14, speed=0x1, graphics=128, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {5, -5, -1},
		animIndex = 129,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 915,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map318_npc3',
	},

	-- maps[318].npcs[4] = {script=0x38002, palette=0x6, flag=0x393, vramAddr=0x02, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, isSlave=true, x=0x05, showRider_or_specialGraphics=true, y=0x15, speed=0x1, graphics=132, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {5, -6, -1},
		animIndex = 133,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 915,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map318_npc4',
	},

	-- maps[318].touchTriggers[0] = {pos={x=5, y=6}, script={lo=8421, hi=2}}
	{
		class = "TouchTrigger",
		pos = {5, 9, 0},
		size = {1, 1, 1},
		touchID = 'map318_touch0',
	},

	-- maps[318].doors[0] = {pos={x=8, y=5}, mapIndex=315, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=35, y=58}}
	{
		class = "Door",
		pos = {8, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 315,
			pos = {35, 58},
			dir = 0,
			showDestName = true,
		},
	},
}
