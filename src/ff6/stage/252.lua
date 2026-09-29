-- generated with ff6t3d/scripts/build-stages.lua


-- map 252
return {
	{
		class = "World",
		name = "generated maps #252",
		originalIndex = 252,
		size = {128, 64},
		palette = 56,
		paletteOffset = 128,
		showTimer = true,
	},

	-- maps[252].npcs[0] = {script=0x28687, palette=0x1, flag=0x32f, vramAddr=0x07, hflip=true, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x28, y=0x38, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {40, 7, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 815,
		ff6DirIndex = 1,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map252_npc0',
	},

	-- maps[252].npcs[1] = {script=0x2869b, palette=0x1, flag=0x32f, vramAddr=0x1b, hflip=true, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x2a, y=0x34, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {42, 11, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 815,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map252_npc1',
	},

	-- maps[252].npcs[2] = {script=0x286af, palette=0x1, flag=0x32f, vramAddr=0x2f, hflip=true, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x2a, y=0x38, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {42, 7, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 815,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map252_npc2',
	},

	-- maps[252].npcs[3] = {script=0x286c3, palette=0x1, flag=0x32f, vramAddr=0x43, hflip=true, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x25, y=0x39, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {37, 6, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 815,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map252_npc3',
	},

	-- maps[252].npcs[4] = {script=0x2886c, palette=0x1, flag=0x334, vramAddr=0x6c, masterNPC=0x08, masterOffset=0x4, isSlave=true, x=0x2a, y=0x39, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {42, 6, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 820,
		ff6DirIndex = 0,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map252_npc4',
	},

	-- maps[252].npcs[5] = {script=0x288af, palette=0x1, flag=0x334, vramAddr=0x2f, hflip=true, masterNPC=0x08, masterOffset=0x4, isSlave=true, x=0x28, y=0x36, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {40, 9, -1},
		animIndex = 15,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 820,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map252_npc5',
	},

	-- maps[252].treasures[0] = {pos={x=42, y=55}, flag=81, item="Tincture"}
	{
		class = "Treasure",
		standPos = {42, 8, -1},
		treasureFlagIndex = 81,
		items = {'Tincture'},
	},

	-- maps[252].doors[0] = {pos={x=35, y=48}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=51, y=52}}
	{
		class = "Door",
		pos = {35, 15, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 250,
			pos = {51, 52},
			dir = 0,
		},
	},

	-- maps[252].doors[1] = {pos={x=35, y=60}, mapIndex=250, destFacingDir=2, unknown_3_6=0, dest={x=9, y=16}}
	{
		class = "Door",
		pos = {35, 3, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 250,
			pos = {9, 16},
			dir = 2,
		},
	},
}
