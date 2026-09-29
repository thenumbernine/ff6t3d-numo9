-- generated with ff6t3d/scripts/build-stages.lua


-- map 383 - BASEMENT 1
return {
	{
		class = "World",
		name = "generated maps #383",
		originalName = "BASEMENT 1",
		originalIndex = 383,
		size = {128, 64},
		palette = 43,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 93,
	},

	-- maps[383].treasures[0] = {pos={x=48, y=56}, flag=123, item="🔱Tempest"}
	{
		class = "Treasure",
		standPos = {48, 7, -1},
		treasureFlagIndex = 123,
		items = {'🔱Tempest'},
	},

	-- maps[383].doors[0] = {pos={x=50, y=42}, mapIndex=382, destFacingDir=0, unknown_3_6=0, dest={x=31, y=42}}
	{
		class = "Door",
		pos = {50, 21, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 382,
			pos = {31, 42},
			dir = 0,
		},
	},

	-- maps[383].doors[1] = {pos={x=53, y=58}, mapIndex=385, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=1, y=2}}
	{
		class = "Door",
		pos = {53, 5, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 385,
			pos = {1, 2},
			dir = 2,
			showDestName = true,
		},
	},
}
