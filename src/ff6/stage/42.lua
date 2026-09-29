-- generated with ff6t3d/scripts/build-stages.lua


-- map 42
return {
	{
		class = "World",
		name = "generated maps #42",
		originalIndex = 42,
		size = {128, 64},
		palette = 51,
		paletteOffset = 128,
		randomBattleIndex = 58,
	},

	-- maps[42].npcs[0] = {script=0x08000, palette=0x2, flag=0x305, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x56, showRider_or_specialGraphics=true, y=0x07, speed=0x3, graphics=153, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {86, 56, -1},
		animIndex = 154,
		palette = 18,
		paletteOffset = 32,
		npcFlag = 773,
		ff6DirIndex = 0,
		ff6WalkSpeed = 3,
		npcID = 'map42_npc0',
	},

	-- maps[42].touchTriggers[0] = {pos={x=87, y=12}, script={lo=40813, hi=2}}
	{
		class = "TouchTrigger",
		pos = {87, 51, 0},
		size = {1, 1, 1},
		touchID = 'map42_touch0',
	},

	-- maps[42].doors[0] = {pos={x=86, y=29}, mapIndex=41, destFacingDir=2, unknown_3_6=0, dest={x=42, y=6}}
	{
		class = "Door",
		pos = {86, 34, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 41,
			pos = {42, 6},
			dir = 2,
		},
	},
}
