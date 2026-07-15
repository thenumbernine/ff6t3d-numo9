-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 250
return {
	name = "generated maps #250",
	voxelmap = "generated maps #250",
	sheet = sheetBlobIndexForName!["generated maps #250"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf80 >> 8),
	paletteOffset = 0xf80 & 0xff,
	showTimer=true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[250].npcs[0] = {script=0x28637, palette=0x1, flag=0x32f, vramAddr=0x37, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x15, showRider_or_specialGraphics=true, y=0x18, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(21, 39, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 815),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc0", ...)
		}
		-- maps[250].npcs[1] = {script=0x2864b, palette=0x1, flag=0x32f, vramAddr=0x4b, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x19, showRider_or_specialGraphics=true, y=0x18, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(25, 39, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 815),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc1", ...)
		}
		-- maps[250].npcs[2] = {script=0x2865f, palette=0x1, flag=0x32f, vramAddr=0x5f, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x15, y=0x12, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(21, 45, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 815),
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc2", ...)
		}
		-- maps[250].npcs[3] = {script=0x28673, palette=0x1, flag=0x32f, vramAddr=0x73, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x19, y=0x12, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(25, 45, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 815),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc3", ...)
		}
		-- maps[250].npcs[4] = {script=0x283c6, palette=0x2, flag=0x32d, vramAddr=0x46, hflip=true, masterNPC=0x03, masterOffset=0x4, isSlave=true, x=0x17, y=0x1f, speed=0x2, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(23, 32, 0),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 813),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc4", ...)
		}
		-- maps[250].npcs[5] = {script=0x05eb3, palette=0x3, flag=0x32e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x36, y=0x0f, speed=0x2, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(54, 48, 0),
			anim = anims[1+22],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 814),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc5", ...)
		}
		-- maps[250].npcs[6] = {script=0x05eb3, palette=0x3, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x35, y=0x09, speed=0x2, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(53, 54, 0),
			anim = anims[1+47],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 812),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc6", ...)
		}
		-- maps[250].npcs[7] = {script=0x283ca, palette=0x2, flag=0x32f, vramAddr=0x4a, hflip=true, masterNPC=0x03, masterOffset=0x4, isSlave=true, x=0x34, y=0x0d, speed=0x2, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(52, 50, 0),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 815),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc7", ...)
		}
		-- maps[250].npcs[8] = {script=0x283d4, palette=0x2, flag=0x32f, vramAddr=0x54, hflip=true, masterNPC=0x03, masterOffset=0x4, isSlave=true, x=0x38, y=0x0d, speed=0x2, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(56, 50, 0),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 815),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc8", ...)
		}
		-- maps[250].npcs[9] = {script=0x286d7, palette=0x1, flag=0x32f, vramAddr=0x57, hflip=true, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x62, y=0x33, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(98, 12, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 815),
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc9", ...)
		}
		-- maps[250].npcs[10] = {script=0x05eb3, palette=0x3, flag=0x32f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4c, y=0x31, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(76, 14, 0),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 815),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc10", ...)
		}
		-- maps[250].npcs[11] = {script=0x283c6, palette=0x1, flag=0x330, vramAddr=0x46, hflip=true, masterNPC=0x03, masterOffset=0x4, isSlave=true, x=0x10, y=0x1e, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(16, 33, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 816),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc11", ...)
		}
		-- maps[250].npcs[12] = {script=0x283c6, palette=0x1, flag=0x330, vramAddr=0x46, hflip=true, masterNPC=0x03, masterOffset=0x4, isSlave=true, x=0x1e, y=0x1e, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(30, 33, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 816),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc12", ...)
		}
		-- maps[250].npcs[13] = {script=0x05eb3, palette=0x2, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x70, y=0x34, speed=0x1, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(112, 11, 0),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 812),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc13", ...)
		}
		-- maps[250].npcs[14] = {script=0x287b6, palette=0x1, flag=0x334, vramAddr=0x36, hflip=true, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x33, y=0x32, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(51, 13, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 820),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map250_npc14", ...)
		}
		-- maps[250].npcs[15] = {script=0x287f9, palette=0x1, flag=0x334, vramAddr=0x79, hflip=true, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x09, y=0x31, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(9, 14, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 820),
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc15", ...)
		}
		-- maps[250].npcs[16] = {script=0x28809, palette=0x1, flag=0x334, vramAddr=0x09, masterNPC=0x08, masterOffset=0x4, isSlave=true, x=0x6e, y=0x33, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(110, 12, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 820),
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc16", ...)
		}
		-- maps[250].npcs[17] = {script=0x2884c, palette=0x2, flag=0x334, vramAddr=0x4c, masterNPC=0x08, masterOffset=0x4, isSlave=true, x=0x78, y=0x0d, speed=0x1, graphics=62, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(120, 50, 0),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 820),
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc17", ...)
		}
		-- maps[250].npcs[18] = {script=0x2885c, palette=0x1, flag=0x334, vramAddr=0x5c, masterNPC=0x08, masterOffset=0x4, isSlave=true, x=0x73, y=0x10, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(115, 47, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 820),
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc18", ...)
		}
		-- maps[250].npcs[19] = {script=0x29284, palette=0x0, flag=0x336, vramAddr=0x04, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x14, y=0x13, speed=0x1, graphics=4, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(20, 44, 0),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 822),
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc19", ...)
		}
		-- maps[250].npcs[20] = {script=0x29296, palette=0x4, flag=0x336, vramAddr=0x16, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x52, y=0x39, speed=0x1, graphics=2, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(82, 6, 0),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 822),
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map250_npc20", ...)
		}

		-- maps[250].treasures[0] = {pos={x=24, y=48}, flag=77, item="💍Back Guard"}
		Treasure{
			stage = stage,
			standPos = vec3(24, 15, 0),
			gameStateKey = 'treasureFlag77',
			items = {items['💍Back Guard']},
		}

		-- maps[250].treasures[1] = {pos={x=25, y=48}, flag=78, item="X-Potion"}
		Treasure{
			stage = stage,
			standPos = vec3(25, 15, 0),
			gameStateKey = 'treasureFlag78',
			items = {items['X-Potion']},
		}

		-- maps[250].treasures[2] = {pos={x=117, y=12}, flag=79, item="💍Gale Hairpin"}
		Treasure{
			stage = stage,
			standPos = vec3(117, 51, 0),
			gameStateKey = 'treasureFlag79',
			items = {items['💍Gale Hairpin']},
		}

		-- maps[250].treasures[3] = {pos={x=100, y=49}, flag=80, item="Revivify"}
		Treasure{
			stage = stage,
			standPos = vec3(100, 14, 0),
			gameStateKey = 'treasureFlag80',
			items = {items['Revivify']},
		}

		-- maps[250].touchTriggers[0] = {pos={x=54, y=16}, script={lo=33936, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(54, 47, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch0", ...),
		}

		-- maps[250].touchTriggers[1] = {pos={x=53, y=11}, script={lo=34275, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(53, 52, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch1", ...),
		}

		-- maps[250].touchTriggers[2] = {pos={x=55, y=11}, script={lo=34317, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(55, 52, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch2", ...),
		}

		-- maps[250].touchTriggers[3] = {pos={x=76, y=56}, script={lo=33768, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(76, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch3", ...),
		}

		-- maps[250].touchTriggers[4] = {pos={x=80, y=49}, script={lo=33602, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(80, 14, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch4", ...),
		}

		-- maps[250].touchTriggers[5] = {pos={x=85, y=49}, script={lo=33602, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(85, 14, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch5", ...),
		}

		-- maps[250].touchTriggers[6] = {pos={x=98, y=49}, script={lo=33602, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(98, 14, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch6", ...),
		}

		-- maps[250].touchTriggers[7] = {pos={x=51, y=50}, script={lo=33602, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(51, 13, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch7", ...),
		}

		-- maps[250].touchTriggers[8] = {pos={x=23, y=12}, script={lo=37312, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(23, 51, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map250_touch8", ...),
		}

		-- maps[250].doors[0] = {pos={x=15, y=21}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=24, y=52}}
		TouchTrigger{
			stage = stage,
			pos = vec3(15, 42, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {24, 52},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[1] = {pos={x=24, y=53}, mapIndex=250, destFacingDir=2, unknown_3_6=0, dest={x=15, y=23}}
		TouchTrigger{
			stage = stage,
			pos = vec3(24, 10, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {15, 23},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[2] = {pos={x=31, y=21}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=81, y=59}}
		TouchTrigger{
			stage = stage,
			pos = vec3(31, 42, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {81, 59},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[3] = {pos={x=81, y=60}, mapIndex=250, destFacingDir=2, unknown_3_6=0, dest={x=31, y=23}}
		TouchTrigger{
			stage = stage,
			pos = vec3(81, 3, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {31, 23},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[4] = {pos={x=23, y=9}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=54, y=34}}
		TouchTrigger{
			stage = stage,
			pos = vec3(23, 54, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {54, 34},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[5] = {pos={x=9, y=14}, mapIndex=252, destFacingDir=0, unknown_3_6=0, dest={x=35, y=59}}
		TouchTrigger{
			stage = stage,
			pos = vec3(9, 49, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 252,
				pos = {35, 59},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[6] = {pos={x=37, y=14}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=101, y=16}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 49, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {101, 16},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[7] = {pos={x=101, y=17}, mapIndex=250, destFacingDir=2, unknown_3_6=0, dest={x=37, y=16}}
		TouchTrigger{
			stage = stage,
			pos = vec3(101, 46, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {37, 16},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[8] = {pos={x=9, y=9}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=14, y=60}}
		TouchTrigger{
			stage = stage,
			pos = vec3(9, 54, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {14, 60},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[9] = {pos={x=14, y=61}, mapIndex=250, destFacingDir=2, unknown_3_6=0, dest={x=9, y=11}}
		TouchTrigger{
			stage = stage,
			pos = vec3(14, 2, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {9, 11},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[10] = {pos={x=37, y=9}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=60, y=61}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 54, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {60, 61},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[11] = {pos={x=60, y=62}, mapIndex=250, destFacingDir=2, unknown_3_6=0, dest={x=37, y=11}}
		TouchTrigger{
			stage = stage,
			pos = vec3(60, 1, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {37, 11},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[12] = {pos={x=53, y=9}, mapIndex=251, destFacingDir=0, unknown_3_6=0, dest={x=79, y=26}}
		TouchTrigger{
			stage = stage,
			pos = vec3(53, 54, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 251,
				pos = {79, 26},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[13] = {pos={x=55, y=9}, mapIndex=251, destFacingDir=0, unknown_3_6=0, dest={x=81, y=26}}
		TouchTrigger{
			stage = stage,
			pos = vec3(55, 54, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 251,
				pos = {81, 26},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[14] = {pos={x=101, y=10}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=120, y=23}}
		TouchTrigger{
			stage = stage,
			pos = vec3(101, 53, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {120, 23},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[15] = {pos={x=120, y=24}, mapIndex=250, destFacingDir=2, unknown_3_6=0, dest={x=101, y=12}}
		TouchTrigger{
			stage = stage,
			pos = vec3(120, 39, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {101, 12},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[16] = {pos={x=115, y=22}, mapIndex=250, destFacingDir=2, unknown_3_6=0, dest={x=97, y=49}}
		TouchTrigger{
			stage = stage,
			pos = vec3(115, 41, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {97, 49},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[17] = {pos={x=97, y=47}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=115, y=21}}
		TouchTrigger{
			stage = stage,
			pos = vec3(97, 16, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {115, 21},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[18] = {pos={x=51, y=53}, mapIndex=252, destFacingDir=2, unknown_3_6=0, dest={x=35, y=50}}
		TouchTrigger{
			stage = stage,
			pos = vec3(51, 10, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 252,
				pos = {35, 50},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[19] = {pos={x=9, y=52}, mapIndex=244, destFacingDir=2, unknown_3_6=0, dest={x=13, y=21}}
		TouchTrigger{
			stage = stage,
			pos = vec3(9, 11, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 244,
				pos = {13, 21},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].doors[20] = {pos={x=65, y=53}, mapIndex=244, destFacingDir=2, unknown_3_6=0, dest={x=23, y=21}}
		TouchTrigger{
			stage = stage,
			pos = vec3(65, 10, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 244,
				pos = {23, 21},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].bigdoors[0] = {pos={x=22, y=34}, length=0x02, mapIndex=0x0f3, destFacingDir=0x2, unknown_3_6=0x0, dest={x=15, y=10}}
		TouchTrigger{
			stage = stage,
			pos = vec3(22, 29, 1),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 243,
				pos = {15, 10},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].bigdoors[1] = {pos={x=111, y=62}, length=0x02, mapIndex=0x0f4, destFacingDir=0x2, unknown_3_6=0x0, dest={x=18, y=13}}
		TouchTrigger{
			stage = stage,
			pos = vec3(111, 1, 1),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 244,
				pos = {18, 13},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[250].bigdoors[2] = {pos={x=53, y=35}, length=0x02, mapIndex=0x0fa, destFacingDir=0x2, unknown_3_6=0x0, dest={x=23, y=11}}
		TouchTrigger{
			stage = stage,
			pos = vec3(53, 28, 1),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {23, 11},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}
	end,
}
