-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 276
return {
	name = "generated maps #276",
	originalName = nil,
	originalIndex = 276,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	randomBattleIndex = 170,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[276].npcs[0] = {script=0x18251, palette=0x0, flag=0x200, vramAddr=0x51, masterNPC=0x02, masterOffset=0x4, masterOffsetAxis=true, x=0x26, y=0x1e, speed=0x2, graphics=53, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(38, 33, -1),
			anim = anims[1+53],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map276_npc0", ...)
		}
		-- maps[276].npcs[1] = {script=0x18251, palette=0x0, flag=0x200, vramAddr=0x51, masterNPC=0x02, masterOffset=0x4, masterOffsetAxis=true, x=0x20, y=0x20, speed=0x2, graphics=53, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(32, 31, -1),
			anim = anims[1+53],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map276_npc1", ...)
		}
		-- maps[276].npcs[2] = {script=0x18251, palette=0x0, flag=0x200, vramAddr=0x51, masterNPC=0x02, masterOffset=0x4, masterOffsetAxis=true, x=0x2d, y=0x1e, speed=0x2, graphics=53, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(45, 33, -1),
			anim = anims[1+53],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map276_npc2", ...)
		}

		-- maps[276].treasures[0] = {pos={x=25, y=31}, flag=208, item="💍FakeMustache"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(25, 32, -1),
			treasureFlagIndex = 208,
			items = {items['💍FakeMustache']},
		})

		-- maps[276].treasures[1] = {pos={x=40, y=13}, flag=209, item="🧥Red Jacket"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(40, 50, -1),
			treasureFlagIndex = 209,
			items = {items['🧥Red Jacket']},
		})

		-- maps[276].treasures[2] = {pos={x=35, y=16}, flag=194, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(35, 47, -1),
			treasureFlagIndex = 194,
			items = {items['Ether']},
		})

		-- maps[276].treasures[3] = {pos={x=42, y=32}, flag=236, item="🖌️Magical Brsh"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(42, 31, -1),
			treasureFlagIndex = 236,
			items = {items['🖌️Magical Brsh']},
		})

		-- maps[276].treasures[4] = {pos={x=43, y=32}, flag=237, item="🧥Genji Armor"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(43, 31, -1),
			treasureFlagIndex = 237,
			items = {items['🧥Genji Armor']},
		})

		-- maps[276].touchTriggers[0] = {pos={x=48, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch0", ...),
		})

		-- maps[276].touchTriggers[1] = {pos={x=49, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch1", ...),
		})

		-- maps[276].touchTriggers[2] = {pos={x=47, y=30}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch2", ...),
		})

		-- maps[276].touchTriggers[3] = {pos={x=46, y=30}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch3", ...),
		})

		-- maps[276].touchTriggers[4] = {pos={x=44, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch4", ...),
		})

		-- maps[276].touchTriggers[5] = {pos={x=45, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch5", ...),
		})

		-- maps[276].touchTriggers[6] = {pos={x=41, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch6", ...),
		})

		-- maps[276].touchTriggers[7] = {pos={x=40, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch7", ...),
		})

		-- maps[276].touchTriggers[8] = {pos={x=39, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch8", ...),
		})

		-- maps[276].touchTriggers[9] = {pos={x=38, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch9", ...),
		})

		-- maps[276].touchTriggers[10] = {pos={x=37, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch10", ...),
		})

		-- maps[276].touchTriggers[11] = {pos={x=34, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch11", ...),
		})

		-- maps[276].touchTriggers[12] = {pos={x=33, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch12", ...),
		})

		-- maps[276].touchTriggers[13] = {pos={x=32, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch13", ...),
		})

		-- maps[276].touchTriggers[14] = {pos={x=31, y=32}, script={lo=32332, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch14", ...),
		})

		-- maps[276].touchTriggers[15] = {pos={x=44, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch15", ...),
		})

		-- maps[276].touchTriggers[16] = {pos={x=45, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch16", ...),
		})

		-- maps[276].touchTriggers[17] = {pos={x=46, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch17", ...),
		})

		-- maps[276].touchTriggers[18] = {pos={x=47, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch18", ...),
		})

		-- maps[276].touchTriggers[19] = {pos={x=48, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch19", ...),
		})

		-- maps[276].touchTriggers[20] = {pos={x=49, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch20", ...),
		})

		-- maps[276].touchTriggers[21] = {pos={x=40, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch21", ...),
		})

		-- maps[276].touchTriggers[22] = {pos={x=41, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch22", ...),
		})

		-- maps[276].touchTriggers[23] = {pos={x=39, y=30}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch23", ...),
		})

		-- maps[276].touchTriggers[24] = {pos={x=38, y=30}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch24", ...),
		})

		-- maps[276].touchTriggers[25] = {pos={x=37, y=30}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch25", ...),
		})

		-- maps[276].touchTriggers[26] = {pos={x=31, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch26", ...),
		})

		-- maps[276].touchTriggers[27] = {pos={x=32, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch27", ...),
		})

		-- maps[276].touchTriggers[28] = {pos={x=33, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch28", ...),
		})

		-- maps[276].touchTriggers[29] = {pos={x=34, y=28}, script={lo=32355, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch29", ...),
		})

		-- maps[276].touchTriggers[30] = {pos={x=49, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch30", ...),
		})

		-- maps[276].touchTriggers[31] = {pos={x=48, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch31", ...),
		})

		-- maps[276].touchTriggers[32] = {pos={x=45, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch32", ...),
		})

		-- maps[276].touchTriggers[33] = {pos={x=44, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch33", ...),
		})

		-- maps[276].touchTriggers[34] = {pos={x=40, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch34", ...),
		})

		-- maps[276].touchTriggers[35] = {pos={x=41, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch35", ...),
		})

		-- maps[276].touchTriggers[36] = {pos={x=34, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch36", ...),
		})

		-- maps[276].touchTriggers[37] = {pos={x=33, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch37", ...),
		})

		-- maps[276].touchTriggers[38] = {pos={x=32, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch38", ...),
		})

		-- maps[276].touchTriggers[39] = {pos={x=31, y=30}, script={lo=32424, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch39", ...),
		})

		-- maps[276].touchTriggers[40] = {pos={x=29, y=32}, script={lo=32378, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch40", ...),
		})

		-- maps[276].touchTriggers[41] = {pos={x=27, y=32}, script={lo=32401, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch41", ...),
		})

		-- maps[276].touchTriggers[42] = {pos={x=46, y=17}, script={lo=32866, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch42", ...),
		})

		-- maps[276].touchTriggers[43] = {pos={x=5, y=6}, script={lo=32157, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map276_touch43", ...),
		})

		-- maps[276].doors[0] = {pos={x=6, y=20}, mapIndex=276, destFacingDir=2, unknown_3_6=0, dest={x=60, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 276,
				pos = {60, 26},
				dir = 2,
			},
		})

		-- maps[276].doors[1] = {pos={x=60, y=25}, mapIndex=276, destFacingDir=0, unknown_3_6=0, dest={x=6, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 276,
				pos = {6, 19},
				dir = 0,
			},
		})

		-- maps[276].doors[2] = {pos={x=59, y=33}, mapIndex=276, destFacingDir=2, unknown_3_6=0, dest={x=52, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(59, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 276,
				pos = {52, 14},
				dir = 2,
			},
		})

		-- maps[276].doors[3] = {pos={x=52, y=13}, mapIndex=276, destFacingDir=0, unknown_3_6=0, dest={x=59, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 276,
				pos = {59, 32},
				dir = 0,
			},
		})

		-- maps[276].doors[4] = {pos={x=21, y=33}, mapIndex=279, destFacingDir=2, unknown_3_6=0, dest={x=31, y=3}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 279,
				pos = {31, 3},
				dir = 2,
			},
		})
	end,
}
