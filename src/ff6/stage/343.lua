-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 343 - THAMASA
return {
	name = "generated maps #343",
	originalName = "THAMASA",
	originalIndex = 343,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1300 >> 8),
	paletteOffset = 0x1300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[343].npcs[0] = {script=0x1d7e5, palette=0x3, flag=0x218, vramAddr=0x65, hflip=true, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x17, y=0x1c, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(23, 35, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 536,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc0", ...)
		}
		-- maps[343].npcs[1] = {script=0x1d81f, palette=0x1, flag=0x201, vramAddr=0x1f, masterNPC=0x18, masterOffset=0x6, masterOffsetAxis=true, x=0x10, y=0x28, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(16, 23, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc1", ...)
		}
		-- maps[343].npcs[2] = {script=0x1d833, palette=0x3, flag=0x218, vramAddr=0x33, masterNPC=0x18, masterOffset=0x6, masterOffsetAxis=true, x=0x0b, y=0x18, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(11, 39, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 536,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc2", ...)
		}
		-- maps[343].npcs[3] = {script=0x1d853, palette=0x3, flag=0x201, vramAddr=0x53, masterNPC=0x18, masterOffset=0x6, masterOffsetAxis=true, x=0x29, y=0x15, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(41, 42, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map343_npc3", ...)
		}
		-- maps[343].npcs[4] = {script=0x1de30, palette=0x3, flag=0x208, vramAddr=0x30, masterNPC=0x1e, masterOffset=0x6, masterOffsetAxis=true, x=0x27, y=0x18, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(39, 39, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 520,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc4", ...)
		}
		-- maps[343].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x206, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2b, y=0x09, speed=0x1, graphics=112, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(43, 54, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc5", ...)
		}
		-- maps[343].npcs[6] = {script=0x05eb3, palette=0x3, flag=0x206, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2b, y=0x0b, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(43, 52, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map343_npc6", ...)
		}
		-- maps[343].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x206, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1e, y=0x03, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(30, 60, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc7", ...)
		}
		-- maps[343].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x206, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x04, speed=0x1, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(28, 59, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc8", ...)
		}
		-- maps[343].npcs[9] = {script=0x05eb3, palette=0x6, flag=0x206, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x02, speed=0x1, graphics=95, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(29, 61, -1),
			anim = anims[1+95],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc9", ...)
		}
		-- maps[343].npcs[10] = {script=0x1d805, palette=0x3, flag=0x207, vramAddr=0x05, masterNPC=0x18, masterOffset=0x6, masterOffsetAxis=true, x=0x1d, y=0x18, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(29, 39, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc10", ...)
		}
		-- maps[343].npcs[11] = {script=0x05eb3, palette=0x3, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x16, speed=0x0, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(28, 41, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map343_npc11", ...)
		}
		-- maps[343].npcs[12] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x16, speed=0x1, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(39, 41, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc12", ...)
		}
		-- maps[343].npcs[13] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x11, speed=0x1, graphics=105, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(39, 46, -1),
			anim = anims[1+105],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc13", ...)
		}
		-- maps[343].npcs[14] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x16, speed=0x1, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(39, 41, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc14", ...)
		}
		-- maps[343].npcs[15] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x11, speed=0x1, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(39, 46, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc15", ...)
		}
		-- maps[343].npcs[16] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x11, speed=0x1, graphics=105, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(39, 46, -1),
			anim = anims[1+105],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc16", ...)
		}
		-- maps[343].npcs[17] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x11, speed=0x1, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(39, 46, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc17", ...)
		}
		-- maps[343].npcs[18] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x11, speed=0x1, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(39, 46, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc18", ...)
		}
		-- maps[343].npcs[19] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x11, speed=0x1, graphics=105, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(39, 46, -1),
			anim = anims[1+105],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc19", ...)
		}
		-- maps[343].npcs[20] = {script=0x05eb3, palette=0x6, flag=0x207, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x16, speed=0x1, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(39, 41, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc20", ...)
		}
		-- maps[343].npcs[21] = {script=0x1d7e5, palette=0x3, flag=0x209, vramAddr=0x65, hflip=true, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x2c, y=0x19, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(44, 38, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc21", ...)
		}
		-- maps[343].npcs[22] = {script=0x1d7e5, palette=0x3, flag=0x209, vramAddr=0x65, hflip=true, masterNPC=0x17, masterOffset=0x6, masterOffsetAxis=true, x=0x1c, y=0x14, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(28, 43, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map343_npc22", ...)
		}
		-- maps[343].npcs[23] = {script=0x05eb3, palette=0x4, flag=0x21a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x13, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[24] = Entity{
			stage = stage,
			standPos = vec3(26, 44, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 538,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map343_npc23", ...)
		}
		-- maps[343].npcs[24] = {script=0x16abf, palette=0x4, flag=0x21a, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x19, y=0x12, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[25] = Entity{
			stage = stage,
			standPos = vec3(25, 45, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 538,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map343_npc24", ...)
		}
		-- maps[343].npcs[25] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x0d, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[26] = Entity{
			stage = stage,
			standPos = vec3(29, 50, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map343_npc25", ...)
		}
		-- maps[343].npcs[26] = {script=0x05eb3, palette=0x1, flag=0x269, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x13, speed=0x0, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[27] = Entity{
			stage = stage,
			standPos = vec3(28, 44, -1),
			anim = anims[1+35],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 617,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map343_npc26", ...)
		}

		-- maps[343].treasures[0] = {pos={x=13, y=8}, flag=246, item="Echo Screen"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(13, 55, -1),
			treasureFlagIndex = 246,
			items = {items['Echo Screen']},
		})

		-- maps[343].treasures[1] = {pos={x=35, y=12}, flag=247, item="Green Cherry"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(35, 51, -1),
			treasureFlagIndex = 247,
			items = {items['Green Cherry']},
		})

		-- maps[343].treasures[2] = {pos={x=43, y=30}, flag=248, item="Soft"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(43, 33, -1),
			treasureFlagIndex = 248,
			items = {items['Soft']},
		})

		-- maps[343].treasures[3] = {pos={x=31, y=37}, flag=249, item="Eyedrop"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(31, 26, -1),
			treasureFlagIndex = 249,
			items = {items['Eyedrop']},
		})

		-- maps[343].treasures[4] = {pos={x=14, y=18}, flag=250, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(14, 45, -1),
			treasureFlagIndex = 250,
			items = {items['Fenix Down']},
		})

		-- maps[343].touchTriggers[0] = {pos={x=35, y=15}, script={lo=55455, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map343_touch0", ...),
		})

		-- maps[343].touchTriggers[1] = {pos={x=25, y=12}, script={lo=55545, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map343_touch1", ...),
		})

		-- maps[343].doors[0] = {pos={x=14, y=37}, mapIndex=345, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=10, y=47}}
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

		-- maps[343].doors[1] = {pos={x=20, y=37}, mapIndex=345, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=47}}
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

		-- maps[343].doors[2] = {pos={x=26, y=37}, mapIndex=347, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=36, y=44}}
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

		-- maps[343].doors[3] = {pos={x=40, y=30}, mapIndex=350, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=13}}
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

		-- maps[343].doors[4] = {pos={x=29, y=13}, mapIndex=349, destFacingDir=0, unknown_3_6=0, dest={x=37, y=24}}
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

		-- maps[343].doors[5] = {pos={x=16, y=7}, mapIndex=348, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=60, y=42}}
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

		-- maps[343].doors[6] = {pos={x=12, y=19}, mapIndex=346, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=23}}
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

		-- maps[343].bigdoors[0] = {pos={x=24, y=1}, length=0x08, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=250, y=127}}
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

		-- maps[343].bigdoors[1] = {pos={x=0, y=0}, length=0x1f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=249, y=128}}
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

		-- maps[343].bigdoors[2] = {pos={x=19, y=48}, length=0x06, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=250, y=129}}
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
