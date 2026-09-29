-- generated with ff6t3d/scripts/build-stages.lua


-- map 3
return {
	{
		class = "World",
		name = "generated maps #3",
		originalIndex = 3,
		size = {16, 16},
		palette = 48,
		paletteOffset = 128,
		randomBattleIndex = 0,
	},

	-- maps[3].npcs[0] = {script=0x00000, palette=0x7, flag=0x0a0, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x04, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {4, 11, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 160,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map3_npc0',
	},

	-- maps[3].npcs[1] = {script=0x00002, palette=0x7, flag=0x0a0, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x04, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 11, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 160,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map3_npc1',
	},

	-- maps[3].npcs[2] = {script=0x00020, palette=0x7, flag=0x0a0, vramAddr=0x20, masterNPC=0x00, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {4, 9, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 160,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map3_npc2',
	},

	-- maps[3].npcs[3] = {script=0x00022, palette=0x7, flag=0x0a0, vramAddr=0x22, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
	{
		class = "NPC",
		standPos = {6, 9, -1},
		animIndex = 102,
		palette = 18,
		paletteOffset = 112,
		npcFlag = 160,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map3_npc3',
	},

	-- maps[3].touchTriggers[0] = {pos={x=8, y=8}, script={lo=350, hi=0}}
	{
		class = "TouchTrigger",
		pos = {8, 7, 0},
		size = {1, 1, 1},
		touchID = 'map3_touch0',
	},

	-- maps[3].touchTriggers[1] = {pos={x=8, y=9}, script={lo=23262, hi=0}}
	{
		class = "TouchTrigger",
		pos = {8, 6, 0},
		size = {1, 1, 1},
		touchID = 'map3_touch1',
	},
}
