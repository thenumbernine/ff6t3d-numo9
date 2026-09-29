-- generated with ff6t3d/scripts/build-stages.lua


-- map 191 - INN
return {
	{
		class = "World",
		name = "generated maps #191",
		originalName = "INN",
		originalIndex = 191,
		size = {64, 64},
		palette = 59,
		paletteOffset = 0,
	},

	-- maps[191].npcs[0] = {script=0x26f84, palette=0x4, flag=0x351, vramAddr=0x04, hflip=true, masterNPC=0x0f, masterOffset=0x3, isSlave=true, x=0x19, y=0x0f, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {25, 48, -1},
		animIndex = 4,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 849,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map191_npc0',
	},

	-- maps[191].npcs[1] = {script=0x2707f, palette=0x4, flag=0x351, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x1a, y=0x10, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {26, 47, -1},
		animIndex = 26,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 849,
		ff6DirIndex = 3,
		ff6WalkSpeed = 0,
		npcID = 'map191_npc1',
	},

	-- maps[191].npcs[2] = {script=0x26f07, palette=0x1, flag=0x34f, vramAddr=0x07, masterNPC=0x0f, masterOffset=0x3, isSlave=true, x=0x19, y=0x0d, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {25, 50, -1},
		animIndex = 50,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 847,
		ff6DirIndex = 0,
		ff6WalkSpeed = 0,
		npcID = 'map191_npc2',
	},

	-- maps[191].npcs[3] = {script=0x269ca, palette=0x1, flag=0x34f, vramAddr=0x4a, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x11, y=0x0b, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {17, 52, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 847,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map191_npc3',
	},

	-- maps[191].npcs[4] = {script=0x26f29, palette=0x1, flag=0x34f, vramAddr=0x29, masterNPC=0x0f, masterOffset=0x3, isSlave=true, x=0x18, y=0x0b, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
	{
		class = "NPC",
		standPos = {24, 52, -1},
		animIndex = 55,
		palette = 18,
		paletteOffset = 16,
		npcFlag = 847,
		ff6DirIndex = 2,
		ff6WalkSpeed = 1,
		npcID = 'map191_npc4',
	},

	-- maps[191].npcs[5] = {script=0x23bf8, palette=0x4, flag=0x37f, vramAddr=0x78, hflip=true, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x17, y=0x0f, speed=0x0, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
	{
		class = "NPC",
		standPos = {23, 48, -1},
		animIndex = 10,
		palette = 18,
		paletteOffset = 64,
		npcFlag = 895,
		ff6DirIndex = 1,
		ff6WalkSpeed = 0,
		npcID = 'map191_npc5',
	},

	-- maps[191].touchTriggers[0] = {pos={x=17, y=21}, script={lo=27033, hi=2}}
	{
		class = "TouchTrigger",
		pos = {17, 42, 0},
		size = {1, 1, 1},
		touchID = 'map191_touch0',
	},

	-- maps[191].doors[0] = {pos={x=17, y=21}, mapIndex=188, destFacingDir=2, unknown_3_6=0, dest={x=16, y=24}}
	{
		class = "Door",
		pos = {17, 42, 0},
		size = {1, 1, 1},
		doorInfo = {
			mapIndex = 188,
			pos = {16, 24},
			dir = 2,
		},
	},
}
