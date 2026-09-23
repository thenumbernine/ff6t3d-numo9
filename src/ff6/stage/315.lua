-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 315 - PHOENIX CAVE
return {
	name = "generated maps #315",
	originalName = "PHOENIX CAVE",
	originalIndex = 315,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	wavyLayer3 = true,
	randomBattleIndex = 174,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[315].npcs[0] = {script=0x22048, palette=0x2, flag=0x39c, vramAddr=0x48, masterNPC=0x00, masterOffset=0x1, isSlave=true, x=0x14, y=0x2e, speed=0x0, graphics=57, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(20, 17, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 924,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map315_npc0", ...)
		}
		-- maps[315].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x25, y=0x1c, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(37, 35, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map315_npc1", ...)
		}

		-- maps[315].treasures[0] = {pos={x=24, y=43}, flag=172, item="♦Wing Edge"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(24, 20, -1),
			treasureFlagIndex = 172,
			items = {items['♦Wing Edge']},
		})

		-- maps[315].treasures[1] = {pos={x=50, y=36}, flag=173, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(50, 27, -1),
			treasureFlagIndex = 173,
			treasureEmpty = true,
		})

		-- maps[315].treasures[2] = {pos={x=20, y=40}, flag=177, item="💍Dragon Horn"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(20, 23, -1),
			treasureFlagIndex = 177,
			items = {items['💍Dragon Horn']},
		})

		-- maps[315].treasures[3] = {pos={x=55, y=53}, flag=195, item="Warp Stone"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(55, 10, -1),
			treasureFlagIndex = 195,
			items = {items['Warp Stone']},
		})

		-- maps[315].touchTriggers[0] = {pos={x=35, y=55}, script={lo=9989, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch0", ...),
		})

		-- maps[315].touchTriggers[1] = {pos={x=34, y=55}, script={lo=10025, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch1", ...),
		})

		-- maps[315].touchTriggers[2] = {pos={x=36, y=55}, script={lo=10025, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch2", ...),
		})

		-- maps[315].touchTriggers[3] = {pos={x=35, y=56}, script={lo=10025, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch3", ...),
		})

		-- maps[315].touchTriggers[4] = {pos={x=35, y=52}, script={lo=10061, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch4", ...),
		})

		-- maps[315].touchTriggers[5] = {pos={x=35, y=51}, script={lo=10097, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch5", ...),
		})

		-- maps[315].touchTriggers[6] = {pos={x=36, y=40}, script={lo=10133, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch6", ...),
		})

		-- maps[315].touchTriggers[7] = {pos={x=36, y=39}, script={lo=10148, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch7", ...),
		})

		-- maps[315].touchTriggers[8] = {pos={x=36, y=41}, script={lo=10148, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch8", ...),
		})

		-- maps[315].touchTriggers[9] = {pos={x=37, y=40}, script={lo=10148, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch9", ...),
		})

		-- maps[315].touchTriggers[10] = {pos={x=33, y=42}, script={lo=10163, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch10", ...),
		})

		-- maps[315].touchTriggers[11] = {pos={x=34, y=41}, script={lo=10163, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch11", ...),
		})

		-- maps[315].touchTriggers[12] = {pos={x=33, y=40}, script={lo=10163, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch12", ...),
		})

		-- maps[315].touchTriggers[13] = {pos={x=34, y=39}, script={lo=10163, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch13", ...),
		})

		-- maps[315].touchTriggers[14] = {pos={x=33, y=38}, script={lo=10163, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch14", ...),
		})

		-- maps[315].touchTriggers[15] = {pos={x=34, y=37}, script={lo=10163, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch15", ...),
		})

		-- maps[315].touchTriggers[16] = {pos={x=24, y=44}, script={lo=10254, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch16", ...),
		})

		-- maps[315].touchTriggers[17] = {pos={x=23, y=49}, script={lo=10315, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch17", ...),
		})

		-- maps[315].touchTriggers[18] = {pos={x=43, y=41}, script={lo=10471, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch18", ...),
		})

		-- maps[315].touchTriggers[19] = {pos={x=43, y=43}, script={lo=10471, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch19", ...),
		})

		-- maps[315].touchTriggers[20] = {pos={x=43, y=45}, script={lo=10471, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch20", ...),
		})

		-- maps[315].touchTriggers[21] = {pos={x=42, y=42}, script={lo=10471, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch21", ...),
		})

		-- maps[315].touchTriggers[22] = {pos={x=42, y=44}, script={lo=10471, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch22", ...),
		})

		-- maps[315].touchTriggers[23] = {pos={x=49, y=38}, script={lo=10471, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch23", ...),
		})

		-- maps[315].touchTriggers[24] = {pos={x=50, y=39}, script={lo=10471, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch24", ...),
		})

		-- maps[315].touchTriggers[25] = {pos={x=51, y=38}, script={lo=10471, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(51, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch25", ...),
		})

		-- maps[315].touchTriggers[26] = {pos={x=46, y=43}, script={lo=10441, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch26", ...),
		})

		-- maps[315].touchTriggers[27] = {pos={x=45, y=43}, script={lo=10456, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch27", ...),
		})

		-- maps[315].touchTriggers[28] = {pos={x=47, y=43}, script={lo=10456, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch28", ...),
		})

		-- maps[315].touchTriggers[29] = {pos={x=46, y=42}, script={lo=10456, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch29", ...),
		})

		-- maps[315].touchTriggers[30] = {pos={x=46, y=44}, script={lo=10456, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch30", ...),
		})

		-- maps[315].touchTriggers[31] = {pos={x=39, y=15}, script={lo=10565, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch31", ...),
		})

		-- maps[315].touchTriggers[32] = {pos={x=39, y=14}, script={lo=10580, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch32", ...),
		})

		-- maps[315].touchTriggers[33] = {pos={x=39, y=16}, script={lo=10580, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch33", ...),
		})

		-- maps[315].touchTriggers[34] = {pos={x=38, y=15}, script={lo=10580, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch34", ...),
		})

		-- maps[315].touchTriggers[35] = {pos={x=40, y=15}, script={lo=10580, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch35", ...),
		})

		-- maps[315].touchTriggers[36] = {pos={x=37, y=9}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch36", ...),
		})

		-- maps[315].touchTriggers[37] = {pos={x=39, y=9}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch37", ...),
		})

		-- maps[315].touchTriggers[38] = {pos={x=41, y=9}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch38", ...),
		})

		-- maps[315].touchTriggers[39] = {pos={x=43, y=9}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch39", ...),
		})

		-- maps[315].touchTriggers[40] = {pos={x=36, y=10}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch40", ...),
		})

		-- maps[315].touchTriggers[41] = {pos={x=38, y=10}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch41", ...),
		})

		-- maps[315].touchTriggers[42] = {pos={x=40, y=10}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch42", ...),
		})

		-- maps[315].touchTriggers[43] = {pos={x=42, y=10}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch43", ...),
		})

		-- maps[315].touchTriggers[44] = {pos={x=44, y=10}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch44", ...),
		})

		-- maps[315].touchTriggers[45] = {pos={x=37, y=11}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch45", ...),
		})

		-- maps[315].touchTriggers[46] = {pos={x=39, y=11}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch46", ...),
		})

		-- maps[315].touchTriggers[47] = {pos={x=41, y=11}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch47", ...),
		})

		-- maps[315].touchTriggers[48] = {pos={x=43, y=11}, script={lo=10595, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch48", ...),
		})

		-- maps[315].touchTriggers[49] = {pos={x=23, y=19}, script={lo=10631, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch49", ...),
		})

		-- maps[315].touchTriggers[50] = {pos={x=23, y=18}, script={lo=10667, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch50", ...),
		})

		-- maps[315].touchTriggers[51] = {pos={x=23, y=20}, script={lo=10667, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch51", ...),
		})

		-- maps[315].touchTriggers[52] = {pos={x=22, y=19}, script={lo=10667, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch52", ...),
		})

		-- maps[315].touchTriggers[53] = {pos={x=24, y=19}, script={lo=10667, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch53", ...),
		})

		-- maps[315].touchTriggers[54] = {pos={x=12, y=23}, script={lo=10703, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch54", ...),
		})

		-- maps[315].touchTriggers[55] = {pos={x=12, y=22}, script={lo=10743, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch55", ...),
		})

		-- maps[315].touchTriggers[56] = {pos={x=12, y=24}, script={lo=10743, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch56", ...),
		})

		-- maps[315].touchTriggers[57] = {pos={x=11, y=23}, script={lo=10743, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch57", ...),
		})

		-- maps[315].touchTriggers[58] = {pos={x=19, y=10}, script={lo=10783, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch58", ...),
		})

		-- maps[315].touchTriggers[59] = {pos={x=4, y=23}, script={lo=8973, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch59", ...),
		})

		-- maps[315].touchTriggers[60] = {pos={x=10, y=23}, script={lo=9037, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch60", ...),
		})

		-- maps[315].touchTriggers[61] = {pos={x=10, y=32}, script={lo=10924, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch61", ...),
		})

		-- maps[315].touchTriggers[62] = {pos={x=12, y=32}, script={lo=10992, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch62", ...),
		})

		-- maps[315].touchTriggers[63] = {pos={x=37, y=28}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch63", ...),
		})

		-- maps[315].touchTriggers[64] = {pos={x=19, y=22}, script={lo=9169, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch64", ...),
		})

		-- maps[315].touchTriggers[65] = {pos={x=19, y=24}, script={lo=9180, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map315_touch65", ...),
		})

		-- maps[315].doors[0] = {pos={x=35, y=59}, mapIndex=318, destFacingDir=2, unknown_3_6=0, dest={x=8, y=6}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 318,
				pos = {8, 6},
				dir = 2,
			},
		})

		-- maps[315].doors[1] = {pos={x=24, y=55}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=24, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {24, 51},
				dir = 2,
			},
		})

		-- maps[315].doors[2] = {pos={x=29, y=38}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=29, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {29, 34},
				dir = 2,
			},
		})

		-- maps[315].doors[3] = {pos={x=45, y=52}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=46, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {46, 47},
				dir = 2,
			},
		})

		-- maps[315].doors[4] = {pos={x=42, y=24}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=43, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {43, 13},
				dir = 2,
			},
		})

		-- maps[315].doors[5] = {pos={x=46, y=23}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=46, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {46, 11},
				dir = 2,
			},
		})

		-- maps[315].doors[6] = {pos={x=50, y=24}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=49, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {49, 13},
				dir = 2,
			},
		})

		-- maps[315].doors[7] = {pos={x=29, y=18}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=29, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {29, 13},
				dir = 2,
			},
		})

		-- maps[315].doors[8] = {pos={x=23, y=13}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=23, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {23, 8},
				dir = 2,
			},
		})

		-- maps[315].doors[9] = {pos={x=11, y=14}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=13, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {13, 9},
				dir = 2,
			},
		})

		-- maps[315].doors[10] = {pos={x=16, y=52}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=18, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {18, 52},
				dir = 2,
			},
		})

		-- maps[315].doors[11] = {pos={x=6, y=13}, mapIndex=313, destFacingDir=2, unknown_3_6=0, dest={x=6, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 313,
				pos = {6, 8},
				dir = 2,
			},
		})

		-- maps[315].doors[12] = {pos={x=13, y=6}, mapIndex=314, destFacingDir=0, unknown_3_6=0, dest={x=73, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 314,
				pos = {73, 58},
				dir = 0,
			},
		})

		-- maps[315].doors[13] = {pos={x=47, y=8}, mapIndex=316, destFacingDir=0, unknown_3_6=0, dest={x=73, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 316,
				pos = {73, 58},
				dir = 0,
			},
		})
	end,
}
