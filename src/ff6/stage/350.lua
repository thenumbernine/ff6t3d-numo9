-- generated with ff6t3d/scripts/build-stages.lua


-- map 350 - RELICS
return {
	{
		class = "World",
		name = "generated maps #350",
		originalName = "RELICS",
		originalIndex = 350,
		size = {128, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[350].npcs[0] = {script=0x1d79d, palette=0x1, flag=0x200, vramAddr=0x1d, hflip=true, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x2b, y=0x08, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {43, 55, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 512,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map350_npc0',
	},

	-- maps[350].touchTriggers[0] = {pos={x=44, y=14}, script={lo=54259, hi=1}}
	{
		class = "TouchTrigger",
		pos = {44, 49, 0},
		size = {1, 1, 1},
		touchID = 'map350_touch0',
	},

	-- maps[350].doors[0] = {pos={x=44, y=14}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=40, y=32}}
	{
		class = "Door",
		pos = {44, 49, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 343,
			pos = {40, 32},
			dir = 2,
		},
	},
}
