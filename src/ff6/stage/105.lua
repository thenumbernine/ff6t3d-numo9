-- generated with ff6t3d/scripts/build-stages.lua


-- map 105 - ADV. BATTLE TACTICS
return {
	{
		class = "World",
		name = "generated maps #105",
		originalName = "ADV. BATTLE TACTICS",
		originalIndex = 105,
		size = {64, 64},
		palette = 59,
		paletteOffset = 128,
	},

	-- maps[105].npcs[0] = {script=0x23677, palette=0x1, flag=0x390, vramAddr=0x77, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x38, y=0x21, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {56, 30, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc0',
	},

	-- maps[105].npcs[1] = {script=0x23686, palette=0x1, flag=0x390, vramAddr=0x06, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x3a, y=0x21, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 30, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc1',
	},

	-- maps[105].npcs[2] = {script=0x2368a, palette=0x1, flag=0x390, vramAddr=0x0a, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x3b, y=0x20, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {59, 31, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc2',
	},

	-- maps[105].npcs[3] = {script=0x2368e, palette=0x1, flag=0x390, vramAddr=0x0e, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x38, y=0x1f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {56, 32, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc3',
	},

	-- maps[105].npcs[4] = {script=0x23692, palette=0x1, flag=0x390, vramAddr=0x12, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x39, y=0x1f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {57, 32, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc4',
	},

	-- maps[105].npcs[5] = {script=0x23696, palette=0x1, flag=0x390, vramAddr=0x16, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x3a, y=0x1f, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 32, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc5',
	},

	-- maps[105].npcs[6] = {script=0x2369a, palette=0x1, flag=0x390, vramAddr=0x1a, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x37, y=0x20, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {55, 31, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 1,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc6',
	},

	-- maps[105].npcs[7] = {script=0x236a2, palette=0x1, flag=0x390, vramAddr=0x22, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x3a, y=0x1d, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {58, 34, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 3,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc7',
	},

	-- maps[105].npcs[8] = {script=0x236b5, palette=0x1, flag=0x390, vramAddr=0x35, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x36, y=0x1e, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {54, 33, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 2,
		wanderIdle = true,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc8',
	},

	-- maps[105].npcs[9] = {script=0x236b9, palette=0x1, flag=0x390, vramAddr=0x39, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x3b, y=0x1d, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {59, 34, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 912,
		ff6DirIndex = 0,
		ff6WalkSpeed = 1,
		npcID = 'map105_npc9',
	},

	-- maps[105].treasures[0] = {pos={x=54, y=28}, flag=140, item="Tonic"}
	{
		class = "Treasure",
		standPos = {54, 35, -1},
		treasureFlagIndex = 140,
		items = {'Tonic'},
	},

	-- maps[105].doors[0] = {pos={x=57, y=36}, mapIndex=104, destFacingDir=2, unknown_3_6=0, dest={x=93, y=47}}
	{
		class = "Door",
		pos = {57, 27, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 104,
			pos = {93, 47},
			dir = 2,
		},
	},
}
