-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 344 - THAMASA
return {
	name = "generated maps #344",
	originalName = "THAMASA",
	originalIndex = 344,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb00 >> 8),
	paletteOffset = 0xb00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[344].npcs[0] = {script=0x00f80, palette=0x4, flag=0x200, vramAddr=0x00, hflip=true, masterNPC=0x0f, masterOffset=0x0, x=0x36, showRider_or_specialGraphics=true, y=0x0e, speed=0x2, graphics=138, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(54, 49, -1),
			anim = anims[1+138],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map344_npc0", ...)
		}
		-- maps[344].npcs[1] = {script=0x1755e, palette=0x5, flag=0x200, vramAddr=0x5e, masterNPC=0x15, masterOffset=0x3, masterOffsetAxis=true, x=0x29, y=0x13, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(41, 44, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map344_npc1", ...)
		}
		-- maps[344].npcs[2] = {script=0x20983, palette=0x3, flag=0x259, vramAddr=0x03, hflip=true, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x1e, y=0x1d, speed=0x0, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(30, 34, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 601,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map344_npc2", ...)
		}
		-- maps[344].npcs[3] = {script=0x2098d, palette=0x3, flag=0x259, vramAddr=0x0d, hflip=true, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x29, y=0x18, speed=0x2, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(41, 39, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 601,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map344_npc3", ...)
		}
		-- maps[344].npcs[4] = {script=0x20997, palette=0x1, flag=0x259, vramAddr=0x17, hflip=true, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x12, y=0x15, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(18, 42, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 601,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map344_npc4", ...)
		}
		-- maps[344].npcs[5] = {script=0x173fe, palette=0x1, flag=0x261, vramAddr=0x7e, hflip=true, masterNPC=0x13, masterOffset=0x3, masterOffsetAxis=true, x=0x21, y=0x13, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(33, 44, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 609,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map344_npc5", ...)
		}
		-- maps[344].npcs[6] = {script=0x1756e, palette=0x1, flag=0x264, vramAddr=0x6e, masterNPC=0x15, masterOffset=0x3, masterOffsetAxis=true, x=0x0a, y=0x15, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(10, 42, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 612,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map344_npc6", ...)
		}
		-- maps[344].npcs[7] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x27, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(23, 24, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map344_npc7", ...)
		}
		-- maps[344].npcs[8] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x27, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(23, 24, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map344_npc8", ...)
		}
		-- maps[344].npcs[9] = {script=0x16abf, palette=0x4, flag=0x270, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x15, y=0x11, speed=0x1, graphics=25, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(21, 46, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 624,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map344_npc9", ...)
		}

		-- maps[344].touchTriggers[0] = {pos={x=54, y=18}, script={lo=2423, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch0", ...),
		})

		-- maps[344].touchTriggers[1] = {pos={x=22, y=39}, script={lo=30143, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch1", ...),
		})

		-- maps[344].touchTriggers[2] = {pos={x=23, y=39}, script={lo=30165, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch2", ...),
		})

		-- maps[344].touchTriggers[3] = {pos={x=20, y=48}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch3", ...),
		})

		-- maps[344].touchTriggers[4] = {pos={x=21, y=48}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch4", ...),
		})

		-- maps[344].touchTriggers[5] = {pos={x=22, y=48}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch5", ...),
		})

		-- maps[344].touchTriggers[6] = {pos={x=23, y=48}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch6", ...),
		})

		-- maps[344].touchTriggers[7] = {pos={x=24, y=48}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch7", ...),
		})

		-- maps[344].touchTriggers[8] = {pos={x=25, y=48}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch8", ...),
		})

		-- maps[344].touchTriggers[9] = {pos={x=0, y=28}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch9", ...),
		})

		-- maps[344].touchTriggers[10] = {pos={x=0, y=29}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch10", ...),
		})

		-- maps[344].touchTriggers[11] = {pos={x=0, y=30}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch11", ...),
		})

		-- maps[344].touchTriggers[12] = {pos={x=0, y=31}, script={lo=32105, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch12", ...),
		})

		-- maps[344].touchTriggers[13] = {pos={x=22, y=46}, script={lo=32092, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch13", ...),
		})

		-- maps[344].touchTriggers[14] = {pos={x=24, y=46}, script={lo=32092, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch14", ...),
		})

		-- maps[344].touchTriggers[15] = {pos={x=23, y=45}, script={lo=32092, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map344_touch15", ...),
		})

		-- maps[344].doors[0] = {pos={x=14, y=37}, mapIndex=345, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=10, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 345,
				pos = {10, 47},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[344].doors[1] = {pos={x=20, y=37}, mapIndex=345, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 345,
				pos = {23, 47},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[344].doors[2] = {pos={x=26, y=37}, mapIndex=347, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=36, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 347,
				pos = {36, 44},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[344].doors[3] = {pos={x=40, y=30}, mapIndex=350, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 350,
				pos = {44, 13},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[344].doors[4] = {pos={x=29, y=13}, mapIndex=349, destFacingDir=0, unknown_3_6=0, dest={x=37, y=24}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 349,
				pos = {37, 24},
				dir = 0,
			},
		})

		-- maps[344].doors[5] = {pos={x=16, y=7}, mapIndex=348, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=60, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 348,
				pos = {60, 42},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[344].doors[6] = {pos={x=12, y=19}, mapIndex=346, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 346,
				pos = {23, 23},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[344].bigdoors[0] = {pos={x=24, y=1}, length=0x08, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=250, y=127}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 62, 0),
			size = vec3(9, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {250, 127},
				dir = 0,
			},
		})

		-- maps[344].bigdoors[1] = {pos={x=0, y=0}, length=0x1f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=249, y=128}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 32, 0),
			size = vec3(1, 32, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {249, 128},
				dir = 3,
			},
		})

		-- maps[344].bigdoors[2] = {pos={x=19, y=48}, length=0x06, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=250, y=129}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 15, 0),
			size = vec3(7, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {250, 129},
				dir = 2,
			},
		})
	end,
}
