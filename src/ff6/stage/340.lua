-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 340 - THAMASA
return {
	name = "generated maps #340",
	originalName = "THAMASA",
	originalIndex = 340,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x80 >> 8),
	paletteOffset = 0x80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[340].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x1d, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(22, 34, -1),
			anim = anims[1+94],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc0", ...)
		}
		-- maps[340].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x220, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x37, y=0x14, speed=0x0, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(55, 43, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 544,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc1", ...)
		}
		-- maps[340].npcs[2] = {script=0x16abf, palette=0x4, flag=0x220, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x2d, y=0x16, speed=0x0, graphics=25, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(45, 41, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 544,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc2", ...)
		}
		-- maps[340].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x220, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x1c, speed=0x0, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(14, 35, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 544,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc3", ...)
		}
		-- maps[340].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x220, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x1c, speed=0x0, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(12, 35, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 544,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc4", ...)
		}
		-- maps[340].npcs[5] = {script=0x05eb3, palette=0x4, flag=0x220, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x1b, speed=0x0, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(12, 36, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 544,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc5", ...)
		}
		-- maps[340].npcs[6] = {script=0x05eb3, palette=0x0, flag=0x220, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x1d, speed=0x1, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(12, 34, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 544,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map340_npc6", ...)
		}
		-- maps[340].npcs[7] = {script=0x00f80, palette=0x4, flag=0x200, vramAddr=0x00, hflip=true, masterNPC=0x0f, masterOffset=0x0, x=0x36, showRider_or_specialGraphics=true, y=0x0e, speed=0x2, graphics=138, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(54, 49, -1),
			anim = anims[1+138],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map340_npc7", ...)
		}
		-- maps[340].npcs[8] = {script=0x1755e, palette=0x5, flag=0x200, vramAddr=0x5e, masterNPC=0x15, masterOffset=0x3, masterOffsetAxis=true, x=0x29, y=0x13, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(41, 44, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map340_npc8", ...)
		}
		-- maps[340].npcs[9] = {script=0x20983, palette=0x3, flag=0x259, vramAddr=0x03, hflip=true, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x12, y=0x15, speed=0x0, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(18, 42, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 601,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc9", ...)
		}
		-- maps[340].npcs[10] = {script=0x2098d, palette=0x3, flag=0x259, vramAddr=0x0d, hflip=true, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x29, y=0x18, speed=0x2, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(41, 39, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 601,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map340_npc10", ...)
		}
		-- maps[340].npcs[11] = {script=0x20997, palette=0x1, flag=0x259, vramAddr=0x17, hflip=true, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x1e, y=0x1d, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(30, 34, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 601,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc11", ...)
		}
		-- maps[340].npcs[12] = {script=0x177c8, palette=0x1, flag=0x25a, vramAddr=0x48, hflip=true, masterNPC=0x17, masterOffset=0x3, masterOffsetAxis=true, x=0x12, y=0x12, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(18, 45, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 602,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc12", ...)
		}
		-- maps[340].npcs[13] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x27, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(23, 24, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map340_npc13", ...)
		}
		-- maps[340].npcs[14] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x27, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(23, 24, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map340_npc14", ...)
		}
		-- maps[340].npcs[15] = {script=0x05eb3, palette=0x3, flag=0x260, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x14, speed=0x1, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(26, 43, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 608,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map340_npc15", ...)
		}
		-- maps[340].npcs[16] = {script=0x05eb3, palette=0x1, flag=0x260, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x0e, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(29, 49, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 608,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc16", ...)
		}
		-- maps[340].npcs[17] = {script=0x173fe, palette=0x1, flag=0x261, vramAddr=0x7e, hflip=true, masterNPC=0x13, masterOffset=0x3, masterOffsetAxis=true, x=0x21, y=0x13, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(33, 44, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 609,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc17", ...)
		}
		-- maps[340].npcs[18] = {script=0x1756e, palette=0x1, flag=0x264, vramAddr=0x6e, masterNPC=0x15, masterOffset=0x3, masterOffsetAxis=true, x=0x0a, y=0x15, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(10, 42, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 612,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map340_npc18", ...)
		}
		-- maps[340].npcs[19] = {script=0x16abf, palette=0x4, flag=0x268, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x30, y=0x12, speed=0x1, graphics=25, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(48, 45, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 616,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map340_npc19", ...)
		}

		-- maps[340].touchTriggers[0] = {pos={x=54, y=18}, script={lo=2423, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map340_touch0", ...),
		})

		-- maps[340].doors[0] = {pos={x=14, y=37}, mapIndex=345, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=10, y=47}}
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

		-- maps[340].doors[1] = {pos={x=20, y=37}, mapIndex=345, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=47}}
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

		-- maps[340].doors[2] = {pos={x=26, y=37}, mapIndex=347, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=36, y=44}}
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

		-- maps[340].doors[3] = {pos={x=40, y=30}, mapIndex=350, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=13}}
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

		-- maps[340].doors[4] = {pos={x=29, y=13}, mapIndex=349, destFacingDir=0, unknown_3_6=0, dest={x=37, y=24}}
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

		-- maps[340].doors[5] = {pos={x=16, y=7}, mapIndex=348, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=60, y=42}}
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

		-- maps[340].doors[6] = {pos={x=12, y=19}, mapIndex=346, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=23}}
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

		-- maps[340].bigdoors[0] = {pos={x=24, y=1}, length=0x08, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=250, y=127}}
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

		-- maps[340].bigdoors[1] = {pos={x=0, y=0}, length=0x1f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=249, y=128}}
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

		-- maps[340].bigdoors[2] = {pos={x=19, y=48}, length=0x06, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=250, y=129}}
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
