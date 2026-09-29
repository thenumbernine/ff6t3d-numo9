-- generated with ff6t3d/scripts/build-stages.lua


-- map 28 - INN
return {
	{
		class = "World",
		name = "generated maps #28",
		originalName = "INN",
		originalIndex = 28,
		size = {128, 64},
		palette = 59,
		paletteOffset = 128,
	},

	-- maps[28].npcs[0] = {script=0x2d2a7, palette=0x1, flag=0x300, vramAddr=0x27, hflip=true, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x08, y=0x26, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {8, 25, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 768,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map28_npc0',
	},

	-- maps[28].touchTriggers[0] = {pos={x=8, y=46}, script={lo=14591, hi=2}}
	{
		class = "TouchTrigger",
		pos = {8, 17, 0},
		size = {1, 1, 1},
		touchID = 'map28_touch0',
	},

	-- maps[28].doors[0] = {pos={x=8, y=46}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=41, y=38}}
	{
		class = "Door",
		pos = {8, 17, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 20,
			pos = {41, 38},
			dir = 2,
		},
	},
}
