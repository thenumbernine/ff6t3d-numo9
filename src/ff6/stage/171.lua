-- generated with ff6t3d/scripts/build-stages.lua


-- map 171 - INN
return {
	{
		class = "World",
		name = "generated maps #171",
		originalName = "INN",
		originalIndex = 171,
		size = {64, 64},
		palette = 46,
		paletteOffset = 0,
	},

	-- maps[171].npcs[0] = {script=0x08ee5, palette=0x1, flag=0x000, vramAddr=0x65, hflip=true, masterNPC=0x0e, masterOffset=0x4, x=0x2e, y=0x30, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {46, 15, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 0,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map171_npc0',
	},

	-- maps[171].treasures[0] = {pos={x=57, y=37}, flag=62, item="Elixir"}
	{
		class = "Treasure",
		standPos = {57, 26, -1},
		treasureFlagIndex = 62,
		items = {'Elixir'},
	},

	-- maps[171].doors[0] = {pos={x=44, y=53}, mapIndex=169, destFacingDir=2, unknown_3_6=0, dest={x=19, y=33}}
	{
		class = "Door",
		pos = {44, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 169,
			pos = {19, 33},
			dir = 2,
		},
	},
}
