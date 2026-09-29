-- generated with ff6t3d/scripts/build-stages.lua


-- map 325 - INN
return {
	{
		class = "World",
		name = "generated maps #325",
		originalName = "INN",
		originalIndex = 325,
		size = {128, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[325].npcs[0] = {script=0x2614a, palette=0x1, flag=0x35e, vramAddr=0x4a, masterNPC=0x01, masterOffset=0x3, isSlave=true, x=0x38, y=0x33, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {56, 12, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 862,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map325_npc0',
	},

	-- maps[325].touchTriggers[0] = {pos={x=58, y=57}, script={lo=24786, hi=2}}
	{
		class = "TouchTrigger",
		pos = {58, 6, 0},
		size = {1, 1, 1},
		touchID = 'map325_touch0',
	},
}
