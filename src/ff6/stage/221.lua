-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 221 - ZOZO
return {
	name = "generated maps #221",
	originalName = "ZOZO",
	originalIndex = 221,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x800 >> 8),
	paletteOffset = 0x800 & 0xff,
	allowWarp = true,
	randomBattleIndex = 78,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[221].npcs[0] = {script=0x00001, palette=0x6, flag=0x000, vramAddr=0x01, masterNPC=0x00, masterOffset=0x0, x=0x23, showRider_or_specialGraphics=true, y=0x2a, speed=0x1, graphics=128, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(35, 21, -1),
			anim = anims[1+128],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc0", ...)
		}
		-- maps[221].npcs[1] = {script=0x32002, palette=0x6, flag=0x000, vramAddr=0x02, masterNPC=0x00, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x23, showRider_or_specialGraphics=true, y=0x2b, speed=0x1, graphics=132, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(35, 20, -1),
			anim = anims[1+132],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc1", ...)
		}
		-- maps[221].npcs[2] = {script=0x00000, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x23, showRider_or_specialGraphics=true, y=0x2a, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(35, 21, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc2", ...)
		}
		-- maps[221].npcs[3] = {script=0x00000, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x23, showRider_or_specialGraphics=true, y=0x2a, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(35, 21, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc3", ...)
		}
		-- maps[221].npcs[4] = {script=0x00000, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x23, showRider_or_specialGraphics=true, y=0x2a, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(35, 21, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc4", ...)
		}
		-- maps[221].npcs[5] = {script=0x00000, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x23, showRider_or_specialGraphics=true, y=0x2a, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(35, 21, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc5", ...)
		}
		-- maps[221].npcs[6] = {script=0x00000, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x23, showRider_or_specialGraphics=true, y=0x2a, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(35, 21, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc6", ...)
		}
		-- maps[221].npcs[7] = {script=0x0950b, palette=0x3, flag=0x030, vramAddr=0x0b, masterNPC=0x15, masterOffset=0x4, x=0x39, y=0x29, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(57, 22, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 48,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc7", ...)
		}
		-- maps[221].npcs[8] = {script=0x0950f, palette=0x1, flag=0x000, vramAddr=0x0f, masterNPC=0x15, masterOffset=0x4, x=0x29, y=0x3b, speed=0x1, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x3}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(41, 4, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc8", ...)
		}
		-- maps[221].npcs[9] = {script=0x09513, palette=0x1, flag=0x000, vramAddr=0x13, masterNPC=0x15, masterOffset=0x4, x=0x2b, y=0x1d, speed=0x1, graphics=19, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(43, 34, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc9", ...)
		}
		-- maps[221].npcs[10] = {script=0x0957e, palette=0x3, flag=0x000, vramAddr=0x7e, masterNPC=0x15, masterOffset=0x4, x=0x17, y=0x25, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(23, 26, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc10", ...)
		}
		-- maps[221].npcs[11] = {script=0x05eb3, palette=0x2, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x29, y=0x20, speed=0x2, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(41, 31, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map221_npc11", ...)
		}
		-- maps[221].npcs[12] = {script=0x05eb3, palette=0x2, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2c, y=0x35, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x3}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(44, 10, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map221_npc12", ...)
		}
		-- maps[221].npcs[13] = {script=0x096a9, palette=0x7, flag=0x04a, vramAddr=0x29, hflip=true, masterNPC=0x16, masterOffset=0x4, x=0x1e, y=0x0e, speed=0x2, graphics=50, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(30, 49, -1),
			anim = anims[1+50],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 74,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map221_npc13", ...)
		}
		-- maps[221].npcs[14] = {script=0x095b4, palette=0x1, flag=0x056, vramAddr=0x34, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x31, y=0x23, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(49, 28, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 86,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map221_npc14", ...)
		}
		-- maps[221].npcs[15] = {script=0x0957e, palette=0x3, flag=0x000, vramAddr=0x7e, masterNPC=0x15, masterOffset=0x4, x=0x0d, y=0x22, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(13, 29, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc15", ...)
		}
		-- maps[221].npcs[16] = {script=0x09542, palette=0x4, flag=0x084, vramAddr=0x42, masterNPC=0x15, masterOffset=0x4, x=0x3b, y=0x2c, speed=0x1, graphics=40, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(59, 19, -1),
			anim = anims[1+40],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 132,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map221_npc16", ...)
		}
		-- maps[221].npcs[17] = {script=0x05eb3, palette=0x4, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3f, y=0x00, speed=0x3, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(63, 63, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map221_npc17", ...)
		}
		-- maps[221].npcs[18] = {script=0x236a6, palette=0x0, flag=0x085, vramAddr=0x26, hflip=true, masterNPC=0x16, masterOffset=0x1, isSlave=true, x=0x3b, y=0x2b, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(59, 20, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 133,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map221_npc18", ...)
		}

		-- maps[221].touchTriggers[0] = {pos={x=28, y=39}, script={lo=38342, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch0", ...),
		})

		-- maps[221].touchTriggers[1] = {pos={x=25, y=39}, script={lo=38364, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch1", ...),
		})

		-- maps[221].touchTriggers[2] = {pos={x=21, y=39}, script={lo=38386, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch2", ...),
		})

		-- maps[221].touchTriggers[3] = {pos={x=19, y=39}, script={lo=38407, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch3", ...),
		})

		-- maps[221].touchTriggers[4] = {pos={x=28, y=33}, script={lo=38342, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch4", ...),
		})

		-- maps[221].touchTriggers[5] = {pos={x=25, y=33}, script={lo=38364, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch5", ...),
		})

		-- maps[221].touchTriggers[6] = {pos={x=21, y=33}, script={lo=38386, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch6", ...),
		})

		-- maps[221].touchTriggers[7] = {pos={x=19, y=33}, script={lo=38407, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch7", ...),
		})

		-- maps[221].touchTriggers[8] = {pos={x=35, y=41}, script={lo=38461, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map221_touch8", ...),
		})

		-- maps[221].doors[0] = {pos={x=13, y=21}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=124, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {124, 55},
				dir = 0,
			},
		})

		-- maps[221].doors[1] = {pos={x=23, y=17}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=83, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {83, 61},
				dir = 0,
			},
		})

		-- maps[221].doors[2] = {pos={x=42, y=28}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=98, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {98, 61},
				dir = 0,
			},
		})

		-- maps[221].doors[3] = {pos={x=43, y=24}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=110, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {110, 54},
				dir = 0,
			},
		})

		-- maps[221].doors[4] = {pos={x=44, y=48}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=12, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {12, 43},
				dir = 0,
			},
		})

		-- maps[221].doors[5] = {pos={x=44, y=41}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=11, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {11, 16},
				dir = 0,
			},
		})

		-- maps[221].doors[6] = {pos={x=49, y=38}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=21, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {21, 14},
				dir = 0,
			},
		})

		-- maps[221].doors[7] = {pos={x=54, y=35}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=66, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {66, 56},
				dir = 0,
			},
		})

		-- maps[221].doors[8] = {pos={x=38, y=57}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=52, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {52, 56},
				dir = 0,
			},
		})

		-- maps[221].doors[9] = {pos={x=35, y=53}, mapIndex=225, destFacingDir=1, unknown_3_6=0, dest={x=48, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {48, 48},
				dir = 1,
			},
		})

		-- maps[221].doors[10] = {pos={x=34, y=50}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=59, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {59, 34},
				dir = 0,
			},
		})

		-- maps[221].doors[11] = {pos={x=30, y=42}, mapIndex=225, destFacingDir=1, unknown_3_6=0, dest={x=47, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {47, 10},
				dir = 1,
			},
		})

		-- maps[221].doors[12] = {pos={x=35, y=33}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=11, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {11, 61},
				dir = 0,
			},
		})

		-- maps[221].doors[13] = {pos={x=31, y=30}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=30, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {30, 61},
				dir = 0,
			},
		})

		-- maps[221].doors[14] = {pos={x=30, y=21}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=30, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {30, 33},
				dir = 0,
			},
		})

		-- maps[221].doors[15] = {pos={x=35, y=15}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=35, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {35, 13},
				dir = 0,
			},
		})

		-- maps[221].doors[16] = {pos={x=15, y=39}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=118, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {118, 26},
				dir = 0,
			},
		})

		-- maps[221].doors[17] = {pos={x=12, y=36}, mapIndex=225, destFacingDir=0, unknown_3_6=0, dest={x=104, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 225,
				pos = {104, 26},
				dir = 0,
			},
		})

		-- maps[221].doors[18] = {pos={x=49, y=31}, mapIndex=179, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=25, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 179,
				pos = {25, 29},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[221].doors[19] = {pos={x=33, y=9}, mapIndex=226, destFacingDir=0, unknown_3_6=0, dest={x=82, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 226,
				pos = {82, 37},
				dir = 0,
			},
		})

		-- maps[221].bigdoors[0] = {pos={x=63, y=32}, length=0x1f, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=23, y=92}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(63, 0, 0),
			size = vec3(1, 32, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {23, 92},
				dir = 1,
			},
		})
	end,
}
