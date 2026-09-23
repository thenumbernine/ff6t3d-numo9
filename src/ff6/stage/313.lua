-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 313
return {
	name = "generated maps #313",
	originalName = nil,
	originalIndex = 313,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1000 >> 8),
	paletteOffset = 0x1000 & 0xff,
	wavyLayer3 = true,
	randomBattleIndex = 175,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[313].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x398, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x30, speed=0x2, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(6, 15, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 920,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map313_npc0", ...)
		}
		-- maps[313].npcs[1] = {script=0x05eb3, palette=0x2, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x31, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 14, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map313_npc1", ...)
		}
		-- maps[313].npcs[2] = {script=0x05eb3, palette=0x5, flag=0x393, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x2f, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(14, 16, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 915,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map313_npc2", ...)
		}

		-- maps[313].treasures[0] = {pos={x=13, y=20}, flag=171, item="💍Ribbon"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(13, 43, -1),
			treasureFlagIndex = 171,
			items = {items['💍Ribbon']},
		})

		-- maps[313].treasures[1] = {pos={x=18, y=13}, flag=176, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(18, 50, -1),
			treasureFlagIndex = 176,
			treasureEmpty = true,
		})

		-- maps[313].treasures[2] = {pos={x=51, y=37}, flag=174, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(51, 26, -1),
			treasureFlagIndex = 174,
			treasureEmpty = true,
		})

		-- maps[313].treasures[3] = {pos={x=32, y=42}, flag=175, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(32, 21, -1),
			treasureFlagIndex = 175,
			treasureEmpty = true,
		})

		-- maps[313].treasures[4] = {pos={x=34, y=20}, flag=190, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(34, 43, -1),
			treasureFlagIndex = 190,
			treasureEmpty = true,
		})

		-- maps[313].touchTriggers[0] = {pos={x=25, y=44}, script={lo=10346, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch0", ...),
		})

		-- maps[313].touchTriggers[1] = {pos={x=40, y=38}, script={lo=10378, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch1", ...),
		})

		-- maps[313].touchTriggers[2] = {pos={x=36, y=34}, script={lo=8559, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch2", ...),
		})

		-- maps[313].touchTriggers[3] = {pos={x=36, y=31}, script={lo=8593, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch3", ...),
		})

		-- maps[313].touchTriggers[4] = {pos={x=44, y=31}, script={lo=8625, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch4", ...),
		})

		-- maps[313].touchTriggers[5] = {pos={x=44, y=34}, script={lo=8625, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch5", ...),
		})

		-- maps[313].touchTriggers[6] = {pos={x=34, y=21}, script={lo=10346, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch6", ...),
		})

		-- maps[313].touchTriggers[7] = {pos={x=41, y=27}, script={lo=10507, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch7", ...),
		})

		-- maps[313].touchTriggers[8] = {pos={x=46, y=16}, script={lo=10548, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch8", ...),
		})

		-- maps[313].touchTriggers[9] = {pos={x=25, y=17}, script={lo=8657, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch9", ...),
		})

		-- maps[313].touchTriggers[10] = {pos={x=9, y=17}, script={lo=8699, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch10", ...),
		})

		-- maps[313].touchTriggers[11] = {pos={x=6, y=19}, script={lo=8741, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch11", ...),
		})

		-- maps[313].touchTriggers[12] = {pos={x=6, y=23}, script={lo=8767, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch12", ...),
		})

		-- maps[313].touchTriggers[13] = {pos={x=8, y=25}, script={lo=8793, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch13", ...),
		})

		-- maps[313].touchTriggers[14] = {pos={x=16, y=25}, script={lo=8825, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch14", ...),
		})

		-- maps[313].touchTriggers[15] = {pos={x=18, y=23}, script={lo=8857, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch15", ...),
		})

		-- maps[313].touchTriggers[16] = {pos={x=18, y=15}, script={lo=8887, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch16", ...),
		})

		-- maps[313].touchTriggers[17] = {pos={x=23, y=20}, script={lo=8917, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch17", ...),
		})

		-- maps[313].touchTriggers[18] = {pos={x=23, y=14}, script={lo=8945, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch18", ...),
		})

		-- maps[313].touchTriggers[19] = {pos={x=18, y=54}, script={lo=11060, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch19", ...),
		})

		-- maps[313].touchTriggers[20] = {pos={x=6, y=53}, script={lo=11075, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch20", ...),
		})

		-- maps[313].touchTriggers[21] = {pos={x=8, y=50}, script={lo=9101, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch21", ...),
		})

		-- maps[313].touchTriggers[22] = {pos={x=14, y=50}, script={lo=9135, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch22", ...),
		})

		-- maps[313].touchTriggers[23] = {pos={x=14, y=47}, script={lo=8542, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map313_touch23", ...),
		})

		-- maps[313].doors[0] = {pos={x=24, y=50}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=24, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {24, 54},
				dir = 0,
			},
		})

		-- maps[313].doors[1] = {pos={x=29, y=33}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=29, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {29, 37},
				dir = 0,
			},
		})

		-- maps[313].doors[2] = {pos={x=46, y=46}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=45, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {45, 51},
				dir = 0,
			},
		})

		-- maps[313].doors[3] = {pos={x=43, y=12}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=42, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {42, 23},
				dir = 0,
			},
		})

		-- maps[313].doors[4] = {pos={x=46, y=10}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=46, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {46, 22},
				dir = 0,
			},
		})

		-- maps[313].doors[5] = {pos={x=49, y=12}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=50, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {50, 23},
				dir = 0,
			},
		})

		-- maps[313].doors[6] = {pos={x=18, y=51}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=16, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {16, 51},
				dir = 0,
			},
		})

		-- maps[313].doors[7] = {pos={x=29, y=12}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=29, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {29, 17},
				dir = 0,
			},
		})

		-- maps[313].doors[8] = {pos={x=23, y=7}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=23, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {23, 12},
				dir = 0,
			},
		})

		-- maps[313].doors[9] = {pos={x=13, y=8}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=11, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {11, 13},
				dir = 0,
			},
		})

		-- maps[313].doors[10] = {pos={x=6, y=7}, mapIndex=315, destFacingDir=0, unknown_3_6=0, dest={x=6, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 315,
				pos = {6, 12},
				dir = 0,
			},
		})
	end,
}
