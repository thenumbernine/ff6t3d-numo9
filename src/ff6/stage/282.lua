-- generated with ff6t3d/scripts/build-stages.lua


-- map 282
return {
	{
		class = "World",
		name = "generated maps #282",
		originalIndex = 282,
		size = {64, 64},
		palette = 51,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 167,
	},

	-- maps[282].treasures[0] = {pos={x=14, y=25}, flag=168, item="X-Ether"}
	{
		class = "Treasure",
		standPos = {14, 38, -1},
		treasureFlagIndex = 168,
		items = {'X-Ether'},
	},

	-- maps[282].treasures[1] = {pos={x=13, y=34}, flag=170, monsterBattle="#255:Pugs x3"}
	{
		class = "Treasure",
		standPos = {13, 29, -1},
		treasureFlagIndex = 170,
		eventBattleOptionsIndex = 152,
	},

	-- maps[282].touchTriggers[0] = {pos={x=14, y=30}, script={lo=55542, hi=2}}
	{
		class = "TouchTrigger",
		pos = {14, 33, 0},
		size = {1, 1, 1},
		touchID = 'map282_touch0',
	},

	-- maps[282].touchTriggers[1] = {pos={x=33, y=26}, script={lo=55576, hi=2}}
	{
		class = "TouchTrigger",
		pos = {33, 37, 0},
		size = {1, 1, 1},
		touchID = 'map282_touch1',
	},

	-- maps[282].doors[0] = {pos={x=17, y=32}, mapIndex=281, destFacingDir=1, unknown_3_6=0, dest={x=10, y=52}}
	{
		class = "Door",
		pos = {17, 31, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 281,
			pos = {10, 52},
			dir = 1,
		},
	},

	-- maps[282].doors[1] = {pos={x=23, y=31}, mapIndex=281, destFacingDir=1, unknown_3_6=0, dest={x=16, y=51}}
	{
		class = "Door",
		pos = {23, 32, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 281,
			pos = {16, 51},
			dir = 1,
		},
	},

	-- maps[282].doors[2] = {pos={x=29, y=30}, mapIndex=281, destFacingDir=3, unknown_3_6=0, dest={x=23, y=51}}
	{
		class = "Door",
		pos = {29, 33, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 281,
			pos = {23, 51},
			dir = 3,
		},
	},

	-- maps[282].doors[3] = {pos={x=26, y=25}, mapIndex=281, destFacingDir=2, unknown_3_6=0, dest={x=52, y=48}}
	{
		class = "Door",
		pos = {26, 38, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 281,
			pos = {52, 48},
			dir = 2,
		},
	},
}
