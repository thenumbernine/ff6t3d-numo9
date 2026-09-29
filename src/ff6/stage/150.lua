-- generated with ff6t3d/scripts/build-stages.lua


-- map 150
return {
	{
		class = "World",
		name = "generated maps #150",
		originalIndex = 150,
		size = {64, 64},
		palette = 50,
		paletteOffset = 0,
	},

	-- maps[150].npcs[0] = {script=0x24c0b, palette=0x2, flag=0x374, vramAddr=0x0b, masterNPC=0x0c, masterOffset=0x2, isSlave=true, x=0x24, y=0x37, speed=0x1, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {36, 8, -1},
		animIndex = 1,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 884,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map150_npc0',
	},

	-- maps[150].npcs[1] = {script=0x24c13, palette=0x4, flag=0x374, vramAddr=0x13, masterNPC=0x0c, masterOffset=0x2, isSlave=true, x=0x23, y=0x37, speed=0x1, graphics=42, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {35, 8, -1},
		animIndex = 43,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 884,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map150_npc1',
	},

	-- maps[150].npcs[2] = {script=0x24c0f, palette=0x1, flag=0x36e, vramAddr=0x0f, masterNPC=0x0c, masterOffset=0x2, isSlave=true, x=0x28, y=0x31, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {40, 14, -1},
		animIndex = 25,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 878,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map150_npc2',
	},

	-- maps[150].npcs[3] = {script=0x24c17, palette=0x0, flag=0x36e, vramAddr=0x17, masterNPC=0x0c, masterOffset=0x2, isSlave=true, x=0x28, y=0x31, speed=0x1, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {40, 14, -1},
		animIndex = 39,
		palette = 18,
		paletteOffset = 0,
		npcFlag = 878,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map150_npc3',
	},

	-- maps[150].npcs[4] = {script=0x2707f, palette=0x4, flag=0x374, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x21, y=0x39, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {33, 6, -1},
		animIndex = 26,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 884,
		ff6DirIndex = 1,
		ff6WalkSpeed = 2,
		npcID = 'map150_npc4',
	},

	-- maps[150].treasures[0] = {pos={x=34, y=49}, flag=167, item="Ether"}
	{
		class = "Treasure",
		standPos = {34, 14, -1},
		treasureFlagIndex = 167,
		items = {'Ether'},
	},

	-- maps[150].touchTriggers[0] = {pos={x=40, y=52}, script={lo=19275, hi=2}}
	{
		class = "TouchTrigger",
		pos = {40, 11, 0},
		size = {1, 1, 1},
		touchID = 'map150_touch0',
	},

	-- maps[150].touchTriggers[1] = {pos={x=40, y=50}, script={lo=19483, hi=2}}
	{
		class = "TouchTrigger",
		pos = {40, 13, 0},
		size = {1, 1, 1},
		touchID = 'map150_touch1',
	},

	-- maps[150].doors[0] = {pos={x=40, y=49}, mapIndex=165, destFacingDir=0, unknown_3_6=0, dest={x=7, y=16}}
	{
		class = "Door",
		pos = {40, 14, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 165,
			pos = {7, 16},
			dir = 0,
		},
	},
}
