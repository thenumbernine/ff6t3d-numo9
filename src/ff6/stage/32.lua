-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 32 - NARSHE
return {
	name = "generated maps #32",
	originalName = "NARSHE",
	originalIndex = 32,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x600 >> 8),
	paletteOffset = 0x600 & 0xff,
	allowWarp = true,
	randomBattleIndex = 189,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[32].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x38a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x2e, speed=0x2, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(39, 17, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 906,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map32_npc0", ...)
		}
		-- maps[32].npcs[1] = {script=0x20a9e, palette=0x5, flag=0x3c0, vramAddr=0x1e, hflip=true, masterNPC=0x0a, masterOffset=0x0, isSlave=true, x=0x29, y=0x25, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(41, 26, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 960,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map32_npc1", ...)
		}
		-- maps[32].npcs[2] = {script=0x20aae, palette=0x5, flag=0x3c1, vramAddr=0x2e, hflip=true, masterNPC=0x0a, masterOffset=0x0, isSlave=true, x=0x20, y=0x1f, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(32, 32, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 961,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map32_npc2", ...)
		}
		-- maps[32].npcs[3] = {script=0x20abe, palette=0x5, flag=0x3c2, vramAddr=0x3e, hflip=true, masterNPC=0x0a, masterOffset=0x0, isSlave=true, x=0x1d, y=0x1a, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(29, 37, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 962,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map32_npc3", ...)
		}
		-- maps[32].npcs[4] = {script=0x20ace, palette=0x5, flag=0x3c3, vramAddr=0x4e, hflip=true, masterNPC=0x0a, masterOffset=0x0, isSlave=true, x=0x34, y=0x26, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(52, 25, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 963,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map32_npc4", ...)
		}
		-- maps[32].npcs[5] = {script=0x20ade, palette=0x5, flag=0x3c4, vramAddr=0x5e, hflip=true, masterNPC=0x0a, masterOffset=0x0, isSlave=true, x=0x20, y=0x11, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(32, 46, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 964,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map32_npc5", ...)
		}
		-- maps[32].npcs[6] = {script=0x20aee, palette=0x5, flag=0x3c5, vramAddr=0x6e, hflip=true, masterNPC=0x0a, masterOffset=0x0, isSlave=true, x=0x29, y=0x17, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(41, 40, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 965,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map32_npc6", ...)
		}

		-- maps[32].touchTriggers[0] = {pos={x=37, y=50}, script={lo=14066, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map32_touch0", ...),
		})

		-- maps[32].touchTriggers[1] = {pos={x=38, y=50}, script={lo=14066, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map32_touch1", ...),
		})

		-- maps[32].touchTriggers[2] = {pos={x=39, y=50}, script={lo=14066, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map32_touch2", ...),
		})

		-- maps[32].touchTriggers[3] = {pos={x=15, y=57}, script={lo=14479, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map32_touch3", ...),
		})

		-- maps[32].doors[0] = {pos={x=41, y=36}, mapIndex=28, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 28,
				pos = {8, 45},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[32].doors[1] = {pos={x=52, y=37}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=79, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {79, 17},
				dir = 0,
			},
		})

		-- maps[32].doors[2] = {pos={x=32, y=30}, mapIndex=24, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=25, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 24,
				pos = {25, 13},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[32].doors[3] = {pos={x=29, y=25}, mapIndex=27, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=64, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 27,
				pos = {64, 13},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[32].doors[4] = {pos={x=18, y=22}, mapIndex=30, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=110, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {110, 25},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[32].doors[5] = {pos={x=32, y=16}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=80, y=35}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {80, 35},
				dir = 0,
			},
		})

		-- maps[32].doors[6] = {pos={x=41, y=22}, mapIndex=26, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 26,
				pos = {44, 13},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[32].doors[7] = {pos={x=43, y=11}, mapIndex=25, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=6, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 25,
				pos = {6, 14},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[32].doors[8] = {pos={x=46, y=10}, mapIndex=25, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=11, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 25,
				pos = {11, 11},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[32].doors[9] = {pos={x=49, y=12}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=55, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {55, 34},
				dir = 0,
			},
		})

		-- maps[32].doors[10] = {pos={x=53, y=9}, mapIndex=30, destFacingDir=2, unknown_3_6=0, dest={x=67, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {67, 28},
				dir = 2,
			},
		})

		-- maps[32].doors[11] = {pos={x=15, y=56}, mapIndex=36, destFacingDir=0, unknown_3_6=0, dest={x=7, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {7, 33},
				dir = 0,
			},
		})

		-- maps[32].doors[12] = {pos={x=22, y=44}, mapIndex=36, destFacingDir=3, unknown_3_6=0, dest={x=20, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {20, 9},
				dir = 3,
			},
		})

		-- maps[32].doors[13] = {pos={x=10, y=36}, mapIndex=38, destFacingDir=0, unknown_3_6=0, dest={x=87, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 38,
				pos = {87, 31},
				dir = 0,
			},
		})

		-- maps[32].doors[14] = {pos={x=26, y=8}, mapIndex=38, destFacingDir=3, unknown_3_6=0, dest={x=78, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 38,
				pos = {78, 58},
				dir = 3,
			},
		})

		-- maps[32].doors[15] = {pos={x=33, y=54}, mapIndex=104, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=108, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 104,
				pos = {108, 52},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[32].bigdoors[0] = {pos={x=15, y=62}, length=0x1c, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=83, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 1, 0),
			size = vec3(29, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {83, 36},
				dir = 2,
			},
		})

		-- maps[32].bigdoors[1] = {pos={x=35, y=1}, length=0x04, mapIndex=0x021, destFacingDir=0x0, unknown_3_6=0x0, dest={x=26, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 62, 0),
			size = vec3(5, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 33,
				pos = {26, 50},
				dir = 0,
			},
		})
	end,
}
