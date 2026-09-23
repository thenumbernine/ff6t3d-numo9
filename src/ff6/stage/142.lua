-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 142
return {
	name = "generated maps #142",
	originalName = nil,
	originalIndex = 142,
	size = {128, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x700 >> 8),
	paletteOffset = 0x700 & 0xff,
	randomBattleIndex = 76,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[142].npcs[0] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x42, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc0", ...)
		}
		-- maps[142].npcs[1] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x42, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc1", ...)
		}
		-- maps[142].npcs[2] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x42, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc2", ...)
		}
		-- maps[142].npcs[3] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x42, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc3", ...)
		}
		-- maps[142].npcs[4] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x42, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc4", ...)
		}
		-- maps[142].npcs[5] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x42, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc5", ...)
		}
		-- maps[142].npcs[6] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x42, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc6", ...)
		}
		-- maps[142].npcs[7] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x42, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc7", ...)
		}
		-- maps[142].npcs[8] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x4d, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(77, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc8", ...)
		}
		-- maps[142].npcs[9] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x4d, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(77, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc9", ...)
		}
		-- maps[142].npcs[10] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x4d, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(77, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc10", ...)
		}
		-- maps[142].npcs[11] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x4d, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(77, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc11", ...)
		}
		-- maps[142].npcs[12] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x4d, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(77, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc12", ...)
		}
		-- maps[142].npcs[13] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x4d, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(77, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc13", ...)
		}
		-- maps[142].npcs[14] = {script=0x1b3e2, palette=0x0, flag=0x209, vramAddr=0x62, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x4d, y=0x08, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(77, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map142_npc14", ...)
		}

		-- maps[142].touchTriggers[0] = {pos={x=72, y=8}, script={lo=42489, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(72, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch0", ...),
		})

		-- maps[142].touchTriggers[1] = {pos={x=74, y=8}, script={lo=42510, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(74, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch1", ...),
		})

		-- maps[142].touchTriggers[2] = {pos={x=67, y=8}, script={lo=42531, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(67, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch2", ...),
		})

		-- maps[142].touchTriggers[3] = {pos={x=10, y=8}, script={lo=42552, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch3", ...),
		})

		-- maps[142].touchTriggers[4] = {pos={x=41, y=8}, script={lo=42621, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch4", ...),
		})

		-- maps[142].touchTriggers[5] = {pos={x=58, y=8}, script={lo=42725, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(58, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch5", ...),
		})

		-- maps[142].touchTriggers[6] = {pos={x=51, y=8}, script={lo=42743, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(51, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch6", ...),
		})

		-- maps[142].touchTriggers[7] = {pos={x=55, y=5}, script={lo=42469, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch7", ...),
		})

		-- maps[142].touchTriggers[8] = {pos={x=56, y=5}, script={lo=42761, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch8", ...),
		})

		-- maps[142].touchTriggers[9] = {pos={x=40, y=6}, script={lo=46054, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch9", ...),
		})

		-- maps[142].touchTriggers[10] = {pos={x=34, y=5}, script={lo=46293, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch10", ...),
		})

		-- maps[142].touchTriggers[11] = {pos={x=11, y=8}, script={lo=46518, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map142_touch11", ...),
		})

		-- maps[142].doors[0] = {pos={x=83, y=8}, mapIndex=152, destFacingDir=1, unknown_3_6=0, dest={x=2, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(83, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 152,
				pos = {2, 8},
				dir = 1,
			},
		})

		-- maps[142].doors[1] = {pos={x=86, y=8}, mapIndex=152, destFacingDir=3, unknown_3_6=0, dest={x=13, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(86, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 152,
				pos = {13, 8},
				dir = 3,
			},
		})

		-- maps[142].doors[2] = {pos={x=85, y=8}, mapIndex=152, destFacingDir=0, unknown_3_6=0, dest={x=9, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(85, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 152,
				pos = {9, 11},
				dir = 0,
			},
		})
	end,
}
