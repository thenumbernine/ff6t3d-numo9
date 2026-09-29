-- generated with ff6t3d/scripts/build-stages.lua


-- map 97
return {
	{
		class = "World",
		name = "generated maps #97",
		originalIndex = 97,
		size = {64, 64},
		palette = 52,
		paletteOffset = 128,
		allowWarp = true,
		randomBattleIndex = 61,
	},

	-- maps[97].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x02e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x28, y=0x12, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {40, 45, -1},
		animIndex = 6,
		palette = 18,
		paletteOffset = 96,
		npcFlag = 46,
		ff6DirIndex = 2,
		ff6WalkSpeed = 2,
		npcID = 'map97_npc0',
	},

	-- maps[97].treasures[0] = {pos={x=27, y=14}, flag=37, item="Tent"}
	{
		class = "Treasure",
		standPos = {27, 49, -1},
		treasureFlagIndex = 37,
		items = {'Tent'},
	},

	-- maps[97].treasures[1] = {pos={x=28, y=27}, flag=38, item="🔪Guardian"}
	{
		class = "Treasure",
		standPos = {28, 36, -1},
		treasureFlagIndex = 38,
		items = {'🔪Guardian'},
	},

	-- maps[97].touchTriggers[0] = {pos={x=34, y=24}, script={lo=33328, hi=0}}
	{
		class = "TouchTrigger",
		pos = {34, 39, 0},
		size = {1, 1, 1},
		touchID = 'map97_touch0',
	},

	-- maps[97].doors[0] = {pos={x=33, y=24}, mapIndex=100, destFacingDir=2, unknown_3_6=0, dest={x=58, y=46}}
	{
		class = "Door",
		pos = {33, 39, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 100,
			pos = {58, 46},
			dir = 2,
		},
	},

	-- maps[97].doors[1] = {pos={x=55, y=10}, mapIndex=103, destFacingDir=1, unknown_3_6=0, dest={x=54, y=9}}
	{
		class = "Door",
		pos = {55, 53, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 103,
			pos = {54, 9},
			dir = 1,
		},
	},
}
