-- generated with ff6t3d/scripts/build-stages.lua


-- map 162 - RELICS
return {
	{
		class = "World",
		name = "generated maps #162",
		originalName = "RELICS",
		originalIndex = 162,
		size = {64, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[162].npcs[0] = {script=0x26694, palette=0x1, flag=0x353, vramAddr=0x14, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x1d, y=0x15, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {29, 42, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 851,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map162_npc0',
	},

	-- maps[162].touchTriggers[0] = {pos={x=29, y=26}, script={lo=20610, hi=2}}
	{
		class = "TouchTrigger",
		pos = {29, 37, 0},
		size = {1, 1, 1},
		touchID = 'map162_touch0',
	},

	-- maps[162].touchTriggers[1] = {pos={x=29, y=12}, script={lo=52503, hi=0}}
	{
		class = "TouchTrigger",
		pos = {29, 51, 0},
		size = {1, 1, 1},
		touchID = 'map162_touch1',
	},
}
