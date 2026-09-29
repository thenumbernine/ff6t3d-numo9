-- generated with ff6t3d/scripts/build-stages.lua


-- map 65
return {
	{
		class = "World",
		name = "generated maps #65",
		originalIndex = 65,
		size = {128, 64},
		palette = 44,
		paletteOffset = 0,
	},

	-- maps[65].treasures[0] = {pos={x=68, y=10}, flag=155, item="🗡️Soul Sabre"}
	{
		class = "Treasure",
		standPos = {68, 53, -1},
		treasureFlagIndex = 155,
		items = {'🗡️Soul Sabre'},
	},

	-- maps[65].doors[0] = {pos={x=68, y=17}, mapIndex=64, destFacingDir=2, unknown_3_6=0, dest={x=29, y=7}}
	{
		class = "Door",
		pos = {68, 46, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 64,
			pos = {29, 7},
			dir = 2,
		},
	},
}
