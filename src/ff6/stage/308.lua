-- generated with ff6t3d/scripts/build-stages.lua


-- map 308 - INN
return {
	{
		class = "World",
		name = "generated maps #308",
		originalName = "INN",
		originalIndex = 308,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
		showTimer = true,
	},

	-- maps[308].npcs[0] = {script=0x25c8d, palette=0x3, flag=0x362, vramAddr=0x0d, hflip=true, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x0e, y=0x35, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {14, 10, -1},
		animIndex = 37,
		palette = 18,
		paletteOffset = 48,
		npcFlag = 866,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map308_npc0',
	},

	-- maps[308].touchTriggers[0] = {pos={x=18, y=58}, script={lo=23581, hi=2}}
	{
		class = "TouchTrigger",
		pos = {18, 5, 0},
		size = {1, 1, 1},
		touchID = 'map308_touch0',
	},
}
