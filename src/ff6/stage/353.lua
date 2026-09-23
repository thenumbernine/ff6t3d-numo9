-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 353 - CAVE IN THE VELDT
return {
	name = "generated maps #353",
	originalName = "CAVE IN THE VELDT",
	originalIndex = 353,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	randomBattleIndex = 132,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[353].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x2c, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(57, 19, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map353_npc0", ...)
		}
		-- maps[353].npcs[1] = {script=0x05eb3, palette=0x4, flag=0x24c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x23, y=0x30, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(35, 15, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 588,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map353_npc1", ...)
		}
		-- maps[353].npcs[2] = {script=0x05eb3, palette=0x4, flag=0x252, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x38, y=0x18, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(56, 39, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 594,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map353_npc2", ...)
		}
		-- maps[353].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x253, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x38, y=0x18, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(56, 39, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 595,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map353_npc3", ...)
		}
		-- maps[353].npcs[4] = {script=0x05eb3, palette=0x2, flag=0x255, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3a, y=0x1b, speed=0x1, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(58, 36, -1),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 597,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map353_npc4", ...)
		}
		-- maps[353].npcs[5] = {script=0x16abf, palette=0x4, flag=0x254, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x37, y=0x19, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(55, 38, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 596,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map353_npc5", ...)
		}
		-- maps[353].npcs[6] = {script=0x25bca, palette=0x6, flag=0x200, vramAddr=0x4a, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x1b, y=0x1a, speed=0x1, graphics=112, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(27, 37, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map353_npc6", ...)
		}
		-- maps[353].npcs[7] = {script=0x17cf8, palette=0x1, flag=0x200, vramAddr=0x78, hflip=true, masterNPC=0x1c, masterOffset=0x3, masterOffsetAxis=true, x=0x1b, y=0x19, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(27, 38, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map353_npc7", ...)
		}
		-- maps[353].npcs[8] = {script=0x17cfc, palette=0x1, flag=0x200, vramAddr=0x7c, hflip=true, masterNPC=0x1c, masterOffset=0x3, masterOffsetAxis=true, x=0x1a, y=0x1a, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(26, 37, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map353_npc8", ...)
		}
		-- maps[353].npcs[9] = {script=0x17d00, palette=0x1, flag=0x200, vramAddr=0x00, masterNPC=0x1d, masterOffset=0x3, masterOffsetAxis=true, x=0x1c, y=0x1a, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(28, 37, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map353_npc9", ...)
		}
		-- maps[353].npcs[10] = {script=0x17d04, palette=0x1, flag=0x200, vramAddr=0x04, masterNPC=0x1d, masterOffset=0x3, masterOffsetAxis=true, x=0x1d, y=0x1b, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(29, 36, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map353_npc10", ...)
		}

		-- maps[353].treasures[0] = {pos={x=18, y=20}, flag=191, item="💍Rage Ring"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(18, 43, -1),
			treasureFlagIndex = 191,
			items = {items['💍Rage Ring']},
		})

		-- maps[353].treasures[1] = {pos={x=6, y=8}, flag=192, monsterBattle="#187:Allo Ver"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(6, 55, -1),
			treasureFlagIndex = 192,
			eventBattleOptionsIndex = 153,
		})

		-- maps[353].treasures[2] = {pos={x=42, y=26}, flag=193, item="🔪Striker"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(42, 37, -1),
			treasureFlagIndex = 193,
			items = {items['🔪Striker']},
		})

		-- maps[353].touchTriggers[0] = {pos={x=57, y=44}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map353_touch0", ...),
		})

		-- maps[353].touchTriggers[1] = {pos={x=35, y=56}, script={lo=31135, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map353_touch1", ...),
		})

		-- maps[353].touchTriggers[2] = {pos={x=43, y=16}, script={lo=31206, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map353_touch2", ...),
		})

		-- maps[353].touchTriggers[3] = {pos={x=59, y=18}, script={lo=31256, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(59, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map353_touch3", ...),
		})

		-- maps[353].doors[0] = {pos={x=33, y=62}, mapIndex=511, destFacingDir=2, unknown_3_6=0, dest={x=207, y=90}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {207, 90},
				dir = 2,
			},
		})

		-- maps[353].doors[1] = {pos={x=41, y=55}, mapIndex=353, destFacingDir=1, unknown_3_6=0, dest={x=13, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {13, 32},
				dir = 1,
			},
		})

		-- maps[353].doors[2] = {pos={x=12, y=32}, mapIndex=353, destFacingDir=3, unknown_3_6=0, dest={x=40, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {40, 55},
				dir = 3,
			},
		})

		-- maps[353].doors[3] = {pos={x=14, y=18}, mapIndex=353, destFacingDir=2, unknown_3_6=0, dest={x=7, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {7, 48},
				dir = 2,
			},
		})

		-- maps[353].doors[4] = {pos={x=7, y=47}, mapIndex=353, destFacingDir=0, unknown_3_6=0, dest={x=14, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {14, 17},
				dir = 0,
			},
		})

		-- maps[353].doors[5] = {pos={x=8, y=55}, mapIndex=353, destFacingDir=2, unknown_3_6=0, dest={x=17, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {17, 25},
				dir = 2,
			},
		})

		-- maps[353].doors[6] = {pos={x=17, y=24}, mapIndex=353, destFacingDir=0, unknown_3_6=0, dest={x=8, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {8, 54},
				dir = 0,
			},
		})

		-- maps[353].doors[7] = {pos={x=40, y=45}, mapIndex=353, destFacingDir=1, unknown_3_6=0, dest={x=13, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {13, 25},
				dir = 1,
			},
		})

		-- maps[353].doors[8] = {pos={x=12, y=25}, mapIndex=353, destFacingDir=3, unknown_3_6=0, dest={x=39, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {39, 45},
				dir = 3,
			},
		})

		-- maps[353].doors[9] = {pos={x=23, y=52}, mapIndex=353, destFacingDir=2, unknown_3_6=0, dest={x=42, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {42, 7},
				dir = 2,
			},
		})

		-- maps[353].doors[10] = {pos={x=42, y=6}, mapIndex=353, destFacingDir=0, unknown_3_6=0, dest={x=23, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {23, 51},
				dir = 0,
			},
		})

		-- maps[353].doors[11] = {pos={x=55, y=8}, mapIndex=353, destFacingDir=0, unknown_3_6=0, dest={x=50, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {50, 47},
				dir = 0,
			},
		})

		-- maps[353].doors[12] = {pos={x=50, y=48}, mapIndex=353, destFacingDir=2, unknown_3_6=0, dest={x=55, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {55, 9},
				dir = 2,
			},
		})

		-- maps[353].doors[13] = {pos={x=60, y=18}, mapIndex=353, destFacingDir=1, unknown_3_6=0, dest={x=52, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {52, 53},
				dir = 1,
			},
		})

		-- maps[353].doors[14] = {pos={x=51, y=53}, mapIndex=353, destFacingDir=3, unknown_3_6=0, dest={x=59, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(51, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 353,
				pos = {59, 18},
				dir = 3,
			},
		})
	end,
}
