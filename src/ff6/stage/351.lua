-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 351
return {
	name = "generated maps #351",
	originalName = nil,
	originalIndex = 351,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1180 >> 8),
	paletteOffset = 0x1180 & 0xff,
	wavyLayer2 = true,
	wavyLayer1 = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[351].npcs[0] = {script=0x1e6cb, palette=0x6, flag=0x201, vramAddr=0x4b, hflip=true, masterNPC=0x06, masterOffset=0x7, masterOffsetAxis=true, x=0x02, y=0x1d, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(2, 34, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc0", ...)
		}
		-- maps[351].npcs[1] = {script=0x1e6d8, palette=0x6, flag=0x201, vramAddr=0x58, hflip=true, masterNPC=0x06, masterOffset=0x7, masterOffsetAxis=true, x=0x11, y=0x22, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(17, 29, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc1", ...)
		}
		-- maps[351].npcs[2] = {script=0x1e6e5, palette=0x6, flag=0x201, vramAddr=0x65, hflip=true, masterNPC=0x06, masterOffset=0x7, masterOffsetAxis=true, x=0x16, y=0x19, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(22, 38, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc2", ...)
		}
		-- maps[351].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x20a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x15, speed=0x1, graphics=112, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(21, 42, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 522,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc3", ...)
		}
		-- maps[351].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x20a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x15, speed=0x1, graphics=112, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(21, 42, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 522,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc4", ...)
		}
		-- maps[351].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x20a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x15, speed=0x1, graphics=112, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(21, 42, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 522,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc5", ...)
		}
		-- maps[351].npcs[6] = {script=0x05eb3, palette=0x6, flag=0x20a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x15, speed=0x1, graphics=112, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(21, 42, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 522,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc6", ...)
		}
		-- maps[351].npcs[7] = {script=0x1e6f2, palette=0x6, flag=0x201, vramAddr=0x72, hflip=true, masterNPC=0x06, masterOffset=0x7, masterOffsetAxis=true, x=0x2a, y=0x19, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(42, 38, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc7", ...)
		}
		-- maps[351].npcs[8] = {script=0x05eb3, palette=0x6, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2e, y=0x31, speed=0x1, graphics=112, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(46, 14, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc8", ...)
		}
		-- maps[351].npcs[9] = {script=0x1e6ff, palette=0x6, flag=0x201, vramAddr=0x7f, hflip=true, masterNPC=0x06, masterOffset=0x7, masterOffsetAxis=true, x=0x05, y=0x1f, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(5, 32, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc9", ...)
		}
		-- maps[351].npcs[10] = {script=0x1e70c, palette=0x6, flag=0x201, vramAddr=0x0c, masterNPC=0x07, masterOffset=0x7, masterOffsetAxis=true, x=0x11, y=0x1b, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(17, 36, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc10", ...)
		}
		-- maps[351].npcs[11] = {script=0x05eb3, palette=0x3, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2e, y=0x2a, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(46, 21, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map351_npc11", ...)
		}
		-- maps[351].npcs[12] = {script=0x16abf, palette=0x4, flag=0x201, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x2f, y=0x2b, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(47, 20, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map351_npc12", ...)
		}
		-- maps[351].npcs[13] = {script=0x05eb3, palette=0x4, flag=0x262, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2a, y=0x23, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(42, 28, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 610,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map351_npc13", ...)
		}
		-- maps[351].npcs[14] = {script=0x1e719, palette=0x6, flag=0x201, vramAddr=0x19, masterNPC=0x07, masterOffset=0x7, masterOffsetAxis=true, x=0x18, y=0x08, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(24, 55, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc14", ...)
		}
		-- maps[351].npcs[15] = {script=0x1e726, palette=0x6, flag=0x201, vramAddr=0x26, masterNPC=0x07, masterOffset=0x7, masterOffsetAxis=true, x=0x1d, y=0x07, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(29, 56, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc15", ...)
		}
		-- maps[351].npcs[16] = {script=0x1e733, palette=0x6, flag=0x201, vramAddr=0x33, masterNPC=0x07, masterOffset=0x7, masterOffsetAxis=true, x=0x13, y=0x06, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(19, 57, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc16", ...)
		}
		-- maps[351].npcs[17] = {script=0x1e740, palette=0x6, flag=0x201, vramAddr=0x40, masterNPC=0x07, masterOffset=0x7, masterOffsetAxis=true, x=0x17, y=0x23, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(23, 28, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc17", ...)
		}
		-- maps[351].npcs[18] = {script=0x1e74d, palette=0x6, flag=0x201, vramAddr=0x4d, masterNPC=0x07, masterOffset=0x7, masterOffsetAxis=true, x=0x29, y=0x18, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(41, 39, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc18", ...)
		}
		-- maps[351].npcs[19] = {script=0x1e75a, palette=0x6, flag=0x201, vramAddr=0x5a, masterNPC=0x07, masterOffset=0x7, masterOffsetAxis=true, x=0x04, y=0x23, speed=0x1, graphics=112, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(4, 28, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map351_npc19", ...)
		}

		-- maps[351].treasures[0] = {pos={x=4, y=52}, flag=104, item="🪄Fire Rod"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(4, 11, -1),
			treasureFlagIndex = 104,
			items = {items['🪄Fire Rod']},
		})

		-- maps[351].treasures[1] = {pos={x=45, y=7}, flag=105, item="🪄Ice Rod"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(45, 56, -1),
			treasureFlagIndex = 105,
			items = {items['🪄Ice Rod']},
		})

		-- maps[351].touchTriggers[0] = {pos={x=4, y=10}, script={lo=58852, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map351_touch0", ...),
		})

		-- maps[351].touchTriggers[1] = {pos={x=21, y=22}, script={lo=58914, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map351_touch1", ...),
		})

		-- maps[351].touchTriggers[2] = {pos={x=46, y=53}, script={lo=59239, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map351_touch2", ...),
		})

		-- maps[351].doors[0] = {pos={x=4, y=3}, mapIndex=351, destFacingDir=0, unknown_3_6=0, dest={x=4, y=38}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {4, 38},
				dir = 0,
			},
		})

		-- maps[351].doors[1] = {pos={x=4, y=39}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=4, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {4, 5},
				dir = 2,
			},
		})

		-- maps[351].doors[2] = {pos={x=5, y=39}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=4, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {4, 5},
				dir = 2,
			},
		})

		-- maps[351].doors[3] = {pos={x=2, y=24}, mapIndex=351, destFacingDir=0, unknown_3_6=0, dest={x=26, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {26, 36},
				dir = 0,
			},
		})

		-- maps[351].doors[4] = {pos={x=26, y=37}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=2, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {2, 26},
				dir = 2,
			},
		})

		-- maps[351].doors[5] = {pos={x=26, y=21}, mapIndex=351, destFacingDir=0, unknown_3_6=0, dest={x=21, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {21, 9},
				dir = 0,
			},
		})

		-- maps[351].doors[6] = {pos={x=21, y=10}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=26, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {26, 23},
				dir = 2,
			},
		})

		-- maps[351].doors[7] = {pos={x=23, y=3}, mapIndex=351, destFacingDir=0, unknown_3_6=0, dest={x=46, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {46, 27},
				dir = 0,
			},
		})

		-- maps[351].doors[8] = {pos={x=46, y=28}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=23, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {23, 5},
				dir = 2,
			},
		})

		-- maps[351].doors[9] = {pos={x=28, y=3}, mapIndex=351, destFacingDir=0, unknown_3_6=0, dest={x=4, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {4, 55},
				dir = 0,
			},
		})

		-- maps[351].doors[10] = {pos={x=4, y=56}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=28, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {28, 5},
				dir = 2,
			},
		})

		-- maps[351].doors[11] = {pos={x=49, y=21}, mapIndex=351, destFacingDir=0, unknown_3_6=0, dest={x=45, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {45, 10},
				dir = 0,
			},
		})

		-- maps[351].doors[12] = {pos={x=45, y=11}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=49, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {49, 23},
				dir = 2,
			},
		})

		-- maps[351].doors[13] = {pos={x=43, y=21}, mapIndex=351, destFacingDir=0, unknown_3_6=0, dest={x=21, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {21, 54},
				dir = 0,
			},
		})

		-- maps[351].doors[14] = {pos={x=21, y=55}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=43, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {43, 23},
				dir = 2,
			},
		})

		-- maps[351].doors[15] = {pos={x=21, y=49}, mapIndex=351, destFacingDir=0, unknown_3_6=0, dest={x=46, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {46, 54},
				dir = 0,
			},
		})

		-- maps[351].doors[16] = {pos={x=46, y=55}, mapIndex=351, destFacingDir=2, unknown_3_6=0, dest={x=21, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 351,
				pos = {21, 50},
				dir = 2,
			},
		})
	end,
}
