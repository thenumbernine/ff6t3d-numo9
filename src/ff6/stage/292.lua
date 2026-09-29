-- generated with ff6t3d/scripts/build-stages.lua


-- map 292
return {
	{
		class = "World",
		name = "generated maps #292",
		originalIndex = 292,
		size = {128, 64},
		palette = 53,
		paletteOffset = 0,
		allowWarp = true,
		randomBattleIndex = 211,
	},

	-- maps[292].npcs[0] = {script=0x14004, palette=0x4, flag=0x3a4, vramAddr=0x04, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x57, showRider_or_specialGraphics=true, y=0x0c, speed=0x0, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {87, 51, -1},
		animIndex = 118,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 932,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map292_npc0',
	},

	-- maps[292].treasures[0] = {pos={x=89, y=12}, flag=216, item="💍Ribbon"}
	{
		class = "Treasure",
		standPos = {89, 51, -1},
		treasureFlagIndex = 216,
		items = {'💍Ribbon'},
	},

	-- maps[292].touchTriggers[0] = {pos={x=87, y=12}, script={lo=5191, hi=2}}
	{
		class = "TouchTrigger",
		pos = {87, 51, 0},
		size = {1, 1, 1},
		touchID = 'map292_touch0',
	},

	-- maps[292].doors[0] = {pos={x=90, y=7}, mapIndex=334, destFacingDir=1, unknown_3_6=0, dest={x=18, y=50}}
	{
		class = "Door",
		pos = {90, 56, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 334,
			pos = {18, 50},
			dir = 1,
		},
	},

	-- maps[292].doors[1] = {pos={x=80, y=7}, mapIndex=334, destFacingDir=3, unknown_3_6=0, dest={x=6, y=48}}
	{
		class = "Door",
		pos = {80, 56, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 334,
			pos = {6, 48},
			dir = 3,
		},
	},

	-- maps[292].doors[2] = {pos={x=85, y=19}, mapIndex=352, destFacingDir=2, unknown_3_6=0, dest={x=3, y=28}}
	{
		class = "Door",
		pos = {85, 44, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 352,
			pos = {3, 28},
			dir = 2,
		},
	},
}
