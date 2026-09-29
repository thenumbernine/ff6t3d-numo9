-- generated with ff6t3d/scripts/build-stages.lua


-- map 89 - BASEMENT 2
return {
	{
		class = "World",
		name = "generated maps #89",
		originalName = "BASEMENT 2",
		originalIndex = 89,
		size = {128, 64},
		palette = 44,
		paletteOffset = 0,
	},

	-- maps[89].treasures[0] = {pos={x=110, y=49}, flag=252, item="💍Hyper Wrist"}
	{
		class = "Treasure",
		standPos = {110, 14, -1},
		treasureFlagIndex = 252,
		items = {'💍Hyper Wrist'},
	},

	-- maps[89].treasures[1] = {pos={x=101, y=39}, flag=253, item="X-Potion"}
	{
		class = "Treasure",
		standPos = {101, 24, -1},
		treasureFlagIndex = 253,
		items = {'X-Potion'},
	},

	-- maps[89].treasures[2] = {pos={x=101, y=43}, flag=254, item="💍Ribbon"}
	{
		class = "Treasure",
		standPos = {101, 20, -1},
		treasureFlagIndex = 254,
		items = {'💍Ribbon'},
	},

	-- maps[89].treasures[3] = {pos={x=92, y=53}, flag=255, item="Ether"}
	{
		class = "Treasure",
		standPos = {92, 10, -1},
		treasureFlagIndex = 255,
		items = {'Ether'},
	},

	-- maps[89].treasures[4] = {pos={x=120, y=53}, flag=256, item="💍RunningShoes"}
	{
		class = "Treasure",
		standPos = {120, 10, -1},
		treasureFlagIndex = 256,
		items = {'💍RunningShoes'},
	},

	-- maps[89].doors[0] = {pos={x=97, y=41}, mapIndex=87, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=34, y=50}}
	{
		class = "Door",
		pos = {97, 22, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 87,
			pos = {34, 50},
			dir = 1,
			showDestName = true,
		},
	},

	-- maps[89].doors[1] = {pos={x=105, y=53}, mapIndex=83, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=31, y=17}}
	{
		class = "Door",
		pos = {105, 10, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 83,
			pos = {31, 17},
			dir = 3,
			showDestName = true,
		},
	},
}
