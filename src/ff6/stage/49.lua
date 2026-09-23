-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 49
return {
	name = "generated maps #49",
	originalName = nil,
	originalIndex = 49,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[49].npcs[0] = {script=0x2e486, palette=0x6, flag=0x358, vramAddr=0x06, hflip=true, masterNPC=0x04, masterOffset=0x7, isSlave=true, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 856,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map49_npc0", ...)
		}
		-- maps[49].npcs[1] = {script=0x2e486, palette=0x6, flag=0x358, vramAddr=0x06, hflip=true, masterNPC=0x04, masterOffset=0x7, isSlave=true, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 856,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map49_npc1", ...)
		}
		-- maps[49].npcs[2] = {script=0x2e486, palette=0x6, flag=0x358, vramAddr=0x06, hflip=true, masterNPC=0x04, masterOffset=0x7, isSlave=true, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 856,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map49_npc2", ...)
		}
		-- maps[49].npcs[3] = {script=0x2e486, palette=0x6, flag=0x358, vramAddr=0x06, hflip=true, masterNPC=0x04, masterOffset=0x7, isSlave=true, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 856,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map49_npc3", ...)
		}
		-- maps[49].npcs[4] = {script=0x2e486, palette=0x6, flag=0x358, vramAddr=0x06, hflip=true, masterNPC=0x04, masterOffset=0x7, isSlave=true, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 856,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map49_npc4", ...)
		}
		-- maps[49].npcs[5] = {script=0x2e486, palette=0x3, flag=0x358, vramAddr=0x06, hflip=true, masterNPC=0x04, masterOffset=0x7, isSlave=true, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 856,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map49_npc5", ...)
		}
		-- maps[49].npcs[6] = {script=0x2e416, palette=0x6, flag=0x358, vramAddr=0x16, masterNPC=0x04, masterOffset=0x7, isSlave=true, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 856,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map49_npc6", ...)
		}
		-- maps[49].npcs[7] = {script=0x2e486, palette=0x6, flag=0x358, vramAddr=0x06, hflip=true, masterNPC=0x04, masterOffset=0x7, isSlave=true, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 856,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map49_npc7", ...)
		}

		-- maps[49].touchTriggers[0] = {pos={x=110, y=23}, script={lo=55882, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(110, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch0", ...),
		})

		-- maps[49].touchTriggers[1] = {pos={x=113, y=23}, script={lo=56021, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(113, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch1", ...),
		})

		-- maps[49].touchTriggers[2] = {pos={x=106, y=20}, script={lo=56160, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(106, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch2", ...),
		})

		-- maps[49].touchTriggers[3] = {pos={x=109, y=20}, script={lo=56299, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(109, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch3", ...),
		})

		-- maps[49].touchTriggers[4] = {pos={x=110, y=20}, script={lo=56438, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(110, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch4", ...),
		})

		-- maps[49].touchTriggers[5] = {pos={x=112, y=20}, script={lo=56567, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(112, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch5", ...),
		})

		-- maps[49].touchTriggers[6] = {pos={x=113, y=20}, script={lo=56706, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(113, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch6", ...),
		})

		-- maps[49].touchTriggers[7] = {pos={x=116, y=20}, script={lo=56849, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch7", ...),
		})

		-- maps[49].touchTriggers[8] = {pos={x=109, y=17}, script={lo=56998, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(109, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch8", ...),
		})

		-- maps[49].touchTriggers[9] = {pos={x=112, y=17}, script={lo=57137, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(112, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch9", ...),
		})

		-- maps[49].touchTriggers[10] = {pos={x=112, y=16}, script={lo=57276, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(112, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch10", ...),
		})

		-- maps[49].touchTriggers[11] = {pos={x=116, y=16}, script={lo=57415, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch11", ...),
		})

		-- maps[49].touchTriggers[12] = {pos={x=109, y=15}, script={lo=57564, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(109, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch12", ...),
		})

		-- maps[49].touchTriggers[13] = {pos={x=112, y=13}, script={lo=57693, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(112, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch13", ...),
		})

		-- maps[49].touchTriggers[14] = {pos={x=109, y=13}, script={lo=57832, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(109, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch14", ...),
		})

		-- maps[49].touchTriggers[15] = {pos={x=116, y=13}, script={lo=57957, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch15", ...),
		})

		-- maps[49].touchTriggers[16] = {pos={x=106, y=15}, script={lo=58082, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(106, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch16", ...),
		})

		-- maps[49].touchTriggers[17] = {pos={x=116, y=23}, script={lo=58207, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch17", ...),
		})

		-- maps[49].touchTriggers[18] = {pos={x=111, y=26}, script={lo=55748, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch18", ...),
		})

		-- maps[49].touchTriggers[19] = {pos={x=111, y=12}, script={lo=58356, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map49_touch19", ...),
		})

		-- maps[49].doors[0] = {pos={x=111, y=29}, mapIndex=48, destFacingDir=2, unknown_3_6=0, dest={x=79, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 48,
				pos = {79, 11},
				dir = 2,
			},
		})

		-- maps[49].doors[1] = {pos={x=111, y=10}, mapIndex=50, destFacingDir=0, unknown_3_6=0, dest={x=37, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 50,
				pos = {37, 23},
				dir = 0,
			},
		})
	end,
}
