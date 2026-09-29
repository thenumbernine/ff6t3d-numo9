-- generated with ff6t3d/scripts/build-stages.lua


-- map 164 - ITEM SHOP
return {
	{
		class = "World",
		name = "generated maps #164",
		originalName = "ITEM SHOP",
		originalIndex = 164,
		size = {64, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[164].npcs[0] = {script=0x2668d, palette=0x1, flag=0x353, vramAddr=0x0d, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x1d, y=0x30, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {29, 15, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 851,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map164_npc0',
	},

	-- maps[164].doors[0] = {pos={x=29, y=53}, mapIndex=157, destFacingDir=2, unknown_3_6=0, dest={x=26, y=23}}
	{
		class = "Door",
		pos = {29, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 157,
			pos = {26, 23},
			dir = 2,
		},
	},
}
