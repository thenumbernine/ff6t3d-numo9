-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 394 - THE FLOATING LAND
return {
	name = "generated maps #394",
	originalName = "THE FLOATING LAND",
	originalIndex = 394,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x980 >> 8),
	paletteOffset = 0x980 & 0xff,
	randomBattleIndex = 112,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[394].npcs[0] = {script=0x0da30, palette=0x3, flag=0x05f, vramAddr=0x30, masterNPC=0x1a, masterOffset=0x6, x=0x3c, y=0x0f, speed=0x2, graphics=86, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(60, 48, -1),
			anim = anims[1+86],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 95,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map394_npc0", ...)
		}
		-- maps[394].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3b, y=0x08, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(59, 55, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map394_npc1", ...)
		}
		-- maps[394].npcs[2] = {script=0x04000, palette=0x7, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x2, x=0x3b, showRider_or_specialGraphics=true, y=0x01, speed=0x0, graphics=155, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(59, 62, -1),
			anim = anims[1+155],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc2", ...)
		}
		-- maps[394].npcs[3] = {script=0x04006, palette=0x7, flag=0x000, vramAddr=0x06, masterNPC=0x00, masterOffset=0x2, x=0x3b, showRider_or_specialGraphics=true, y=0x03, speed=0x0, graphics=158, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(59, 60, -1),
			anim = anims[1+158],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc3", ...)
		}
		-- maps[394].npcs[4] = {script=0x04007, palette=0x7, flag=0x000, vramAddr=0x07, masterNPC=0x00, masterOffset=0x2, x=0x3c, showRider_or_specialGraphics=true, y=0x03, speed=0x0, graphics=159, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(60, 60, -1),
			anim = anims[1+159],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc4", ...)
		}
		-- maps[394].npcs[5] = {script=0x04002, palette=0x7, flag=0x000, vramAddr=0x02, masterNPC=0x00, masterOffset=0x2, x=0x39, showRider_or_specialGraphics=true, y=0x03, speed=0x0, graphics=156, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(57, 60, -1),
			anim = anims[1+156],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc5", ...)
		}
		-- maps[394].npcs[6] = {script=0x04096, palette=0x7, flag=0x000, vramAddr=0x16, hflip=true, masterNPC=0x00, masterOffset=0x2, x=0x3a, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=160, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(58, 58, -1),
			anim = anims[1+160],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc6", ...)
		}
		-- maps[394].npcs[7] = {script=0x04097, palette=0x7, flag=0x000, vramAddr=0x17, hflip=true, masterNPC=0x00, masterOffset=0x2, x=0x39, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=161, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(57, 58, -1),
			anim = anims[1+161],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc7", ...)
		}
		-- maps[394].npcs[8] = {script=0x04004, palette=0x7, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x2, x=0x3d, showRider_or_specialGraphics=true, y=0x03, speed=0x0, graphics=157, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(61, 60, -1),
			anim = anims[1+157],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc8", ...)
		}
		-- maps[394].npcs[9] = {script=0x04016, palette=0x7, flag=0x000, vramAddr=0x16, masterNPC=0x00, masterOffset=0x2, x=0x3d, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=160, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(61, 58, -1),
			anim = anims[1+160],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc9", ...)
		}
		-- maps[394].npcs[10] = {script=0x04017, palette=0x7, flag=0x000, vramAddr=0x17, masterNPC=0x00, masterOffset=0x2, x=0x3e, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=161, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(62, 58, -1),
			anim = anims[1+161],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc10", ...)
		}
		-- maps[394].npcs[11] = {script=0x0d9a7, palette=0x4, flag=0x05e, vramAddr=0x27, hflip=true, masterNPC=0x19, masterOffset=0x6, x=0x0a, y=0x10, speed=0x2, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(10, 47, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 94,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map394_npc11", ...)
		}
		-- maps[394].npcs[12] = {script=0x05eb3, palette=0x3, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3c, y=0x07, speed=0x2, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(60, 56, -1),
			anim = anims[1+22],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map394_npc12", ...)
		}
		-- maps[394].npcs[13] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map394_npc13", ...)
		}
		-- maps[394].npcs[14] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map394_npc14", ...)
		}
		-- maps[394].npcs[15] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map394_npc15", ...)
		}
		-- maps[394].npcs[16] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map394_npc16", ...)
		}
		-- maps[394].npcs[17] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map394_npc17", ...)
		}
		-- maps[394].npcs[18] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x0c, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(7, 51, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map394_npc18", ...)
		}
		-- maps[394].npcs[19] = {script=0x05eb3, palette=0x4, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x46, y=0x23, speed=0x0, graphics=81, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(70, 28, -1),
			anim = anims[1+81],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map394_npc19", ...)
		}

		-- maps[394].treasures[0] = {pos={x=35, y=8}, flag=135, item="🔱Murasame"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(35, 55, -1),
			treasureFlagIndex = 135,
			items = {items['🔱Murasame']},
		})

		-- maps[394].treasures[1] = {pos={x=98, y=31}, flag=136, item="🪖Beret"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(98, 32, -1),
			treasureFlagIndex = 136,
			items = {items['🪖Beret']},
		})

		-- maps[394].treasures[2] = {pos={x=48, y=15}, flag=95, monsterBattle="#174:Gigantos"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(48, 48, -1),
			treasureFlagIndex = 95,
			eventBattleOptionsIndex = 37,
		})

		-- maps[394].touchTriggers[0] = {pos={x=19, y=12}, script={lo=54571, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch0", ...),
		})

		-- maps[394].touchTriggers[1] = {pos={x=25, y=19}, script={lo=54586, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch1", ...),
		})

		-- maps[394].touchTriggers[2] = {pos={x=40, y=12}, script={lo=54608, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch2", ...),
		})

		-- maps[394].touchTriggers[3] = {pos={x=40, y=6}, script={lo=54659, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch3", ...),
		})

		-- maps[394].touchTriggers[4] = {pos={x=32, y=16}, script={lo=54700, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch4", ...),
		})

		-- maps[394].touchTriggers[5] = {pos={x=44, y=11}, script={lo=54831, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch5", ...),
		})

		-- maps[394].touchTriggers[6] = {pos={x=36, y=28}, script={lo=54853, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch6", ...),
		})

		-- maps[394].touchTriggers[7] = {pos={x=67, y=39}, script={lo=54880, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(67, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch7", ...),
		})

		-- maps[394].touchTriggers[8] = {pos={x=42, y=17}, script={lo=54935, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch8", ...),
		})

		-- maps[394].touchTriggers[9] = {pos={x=40, y=24}, script={lo=55080, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch9", ...),
		})

		-- maps[394].touchTriggers[10] = {pos={x=63, y=31}, script={lo=55122, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(63, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch10", ...),
		})

		-- maps[394].touchTriggers[11] = {pos={x=48, y=22}, script={lo=55254, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch11", ...),
		})

		-- maps[394].touchTriggers[12] = {pos={x=77, y=31}, script={lo=55298, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(77, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch12", ...),
		})

		-- maps[394].touchTriggers[13] = {pos={x=52, y=24}, script={lo=55432, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch13", ...),
		})

		-- maps[394].touchTriggers[14] = {pos={x=59, y=39}, script={lo=55471, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(59, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch14", ...),
		})

		-- maps[394].touchTriggers[15] = {pos={x=82, y=30}, script={lo=55505, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(82, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch15", ...),
		})

		-- maps[394].touchTriggers[16] = {pos={x=63, y=28}, script={lo=55559, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(63, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch16", ...),
		})

		-- maps[394].touchTriggers[17] = {pos={x=89, y=25}, script={lo=55893, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(89, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch17", ...),
		})

		-- maps[394].touchTriggers[18] = {pos={x=70, y=23}, script={lo=56000, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(70, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch18", ...),
		})

		-- maps[394].touchTriggers[19] = {pos={x=60, y=11}, script={lo=56606, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch19", ...),
		})

		-- maps[394].touchTriggers[20] = {pos={x=7, y=12}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch20", ...),
		})

		-- maps[394].touchTriggers[21] = {pos={x=70, y=29}, script={lo=23148, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(70, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch21", ...),
		})

		-- maps[394].touchTriggers[22] = {pos={x=90, y=43}, script={lo=55574, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(90, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map394_touch22", ...),
		})
	end,
}
