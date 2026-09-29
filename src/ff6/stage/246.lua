-- generated with ff6t3d/scripts/build-stages.lua


-- map 246 - WEAPON SHOP
return {
	{
		class = "World",
		name = "generated maps #246",
		originalName = "WEAPON SHOP",
		originalIndex = 246,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
		allowWarp = true,
	},

	-- maps[246].npcs[0] = {script=0x2d2a1, palette=0x1, flag=0x33c, vramAddr=0x21, hflip=true, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x1d, y=0x0a, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {29, 53, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 828,
		ff6DirIndex = 3,
		ff6WalkSpeed = 1,
		npcID = 'map246_npc0',
	},

	-- maps[246].touchTriggers[0] = {pos={x=27, y=16}, script={lo=37661, hi=2}}
	{
		class = "TouchTrigger",
		pos = {27, 47, 0},
		size = {1, 1, 1},
		touchID = 'map246_touch0',
	},
}
