-- generated with ff6t3d/scripts/build-stages.lua


-- map 312 - RELICS
return {
	{
		class = "World",
		name = "generated maps #312",
		originalName = "RELICS",
		originalIndex = 312,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
		showTimer = true,
	},

	-- maps[312].npcs[0] = {script=0x25cfa, palette=0x3, flag=0x362, vramAddr=0x7a, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x50, y=0x10, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {80, 47, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 866,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map312_npc0',
	},

	-- maps[312].touchTriggers[0] = {pos={x=81, y=22}, script={lo=23661, hi=2}}
	{
		class = "TouchTrigger",
		pos = {81, 41, 0},
		size = {1, 1, 1},
		touchID = 'map312_touch0',
	},
}
