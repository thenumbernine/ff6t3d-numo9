-- generated with ff6t3d/scripts/build-stages.lua


-- map 163 - ARMOR SHOP
return {
	{
		class = "World",
		name = "generated maps #163",
		originalName = "ARMOR SHOP",
		originalIndex = 163,
		size = {64, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[163].npcs[0] = {script=0x267cf, palette=0x1, flag=0x353, vramAddr=0x4f, hflip=true, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x32, y=0x0d, speed=0x0, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {50, 50, -1},
		animIndex = 28,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 851,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map163_npc0',
	},

	-- maps[163].treasures[0] = {pos={x=51, y=12}, flag=61, item="Elixir"}
	{
		class = "Treasure",
		standPos = {51, 51, -1},
		treasureFlagIndex = 61,
		items = {'Elixir'},
	},

	-- maps[163].touchTriggers[0] = {pos={x=50, y=17}, script={lo=20634, hi=2}}
	{
		class = "TouchTrigger",
		pos = {50, 46, 0},
		size = {1, 1, 1},
		touchID = 'map163_touch0',
	},

	-- maps[163].doors[0] = {pos={x=43, y=22}, mapIndex=165, destFacingDir=3, unknown_3_6=0, dest={x=16, y=41}}
	{
		class = "Door",
		pos = {43, 41, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 165,
			pos = {16, 41},
			dir = 3,
		},
	},
}
