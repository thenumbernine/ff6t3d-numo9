-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 20 - NARSHE
return {
	name = "generated maps #20",
	voxelmap = "generated maps #20",
	sheet = sheetBlobIndexForName!["generated maps #20"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x600 >> 8),
	paletteOffset = 0x600 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[20].npcs[0] = {script=0x2d1ef, palette=0x0, flag=0x300, vramAddr=0x6f, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x17, y=0x1e, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(23, 33, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc0", ...)
		}
		-- maps[20].npcs[1] = {script=0x2d1f3, palette=0x1, flag=0x300, vramAddr=0x73, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x2b, y=0x22, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(43, 29, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc1", ...)
		}
		-- maps[20].npcs[2] = {script=0x2d1f7, palette=0x1, flag=0x300, vramAddr=0x77, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x25, y=0x0f, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(37, 48, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc2", ...)
		}
		-- maps[20].npcs[3] = {script=0x2d1fb, palette=0x0, flag=0x300, vramAddr=0x7b, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x25, y=0x25, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(37, 26, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc3", ...)
		}
		-- maps[20].npcs[4] = {script=0x2d1ff, palette=0x0, flag=0x300, vramAddr=0x7f, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x2a, y=0x19, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(42, 38, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc4", ...)
		}
		-- maps[20].npcs[5] = {script=0x2d203, palette=0x0, flag=0x300, vramAddr=0x03, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x2b, y=0x19, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(43, 38, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc5", ...)
		}
		-- maps[20].npcs[6] = {script=0x2d1ef, palette=0x1, flag=0x301, vramAddr=0x6f, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x27, y=0x20, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(39, 31, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 769),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc6", ...)
		}
		-- maps[20].npcs[7] = {script=0x05eb3, palette=0x5, flag=0x308, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x35, y=0x09, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(53, 54, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 776),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc7", ...)
		}
		-- maps[20].npcs[8] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 812),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc8", ...)
		}
		-- maps[20].npcs[9] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 812),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc9", ...)
		}
		-- maps[20].npcs[10] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 812),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc10", ...)
		}
		-- maps[20].npcs[11] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 812),
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc11", ...)
		}
		-- maps[20].npcs[12] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 812),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc12", ...)
		}
		-- maps[20].npcs[13] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x26, y=0x10, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(38, 47, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 772),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map20_npc13", ...)
		}
		-- maps[20].npcs[14] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x26, y=0x11, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(38, 46, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 772),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map20_npc14", ...)
		}
		-- maps[20].npcs[15] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x26, y=0x01, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(38, 62, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 772),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map20_npc15", ...)
		}
		-- maps[20].npcs[16] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x26, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(38, 63, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 772),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map20_npc16", ...)
		}
		-- maps[20].npcs[17] = {script=0x05eb3, palette=0x5, flag=0x329, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 809),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc17", ...)
		}
		-- maps[20].npcs[18] = {script=0x2d207, palette=0x1, flag=0x300, vramAddr=0x07, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x2d, y=0x16, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(45, 41, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map20_npc18", ...)
		}
		-- maps[20].npcs[19] = {script=0x2d215, palette=0x3, flag=0x300, vramAddr=0x15, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x22, y=0x18, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(34, 39, 0),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map20_npc19", ...)
		}
		-- maps[20].npcs[20] = {script=0x2d223, palette=0x0, flag=0x300, vramAddr=0x23, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x2e, y=0x24, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(46, 27, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map20_npc20", ...)
		}
		-- maps[20].npcs[21] = {script=0x2d231, palette=0x1, flag=0x300, vramAddr=0x31, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x24, y=0x2a, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(36, 21, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map20_npc21", ...)
		}
		-- maps[20].npcs[22] = {script=0x2d23f, palette=0x1, flag=0x300, vramAddr=0x3f, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x21, y=0x1a, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(33, 37, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 768),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map20_npc22", ...)
		}
		-- maps[20].npcs[23] = {script=0x05eb3, palette=0x1, flag=0x32a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x25, y=0x2f, speed=0x1, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[24] = Entity{
			stage = stage,
			standPos = vec3(37, 16, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 810),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map20_npc23", ...)
		}
		-- maps[20].npcs[24] = {script=0x05eb3, palette=0x1, flag=0x32a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x2f, speed=0x1, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[25] = Entity{
			stage = stage,
			standPos = vec3(39, 16, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 810),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map20_npc24", ...)
		}
		-- maps[20].npcs[25] = {script=0x05eb3, palette=0x4, flag=0x33f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x20, speed=0x3, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[26] = Entity{
			stage = stage,
			standPos = vec3(49, 31, 0),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 831),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map20_npc25", ...)
		}
		-- maps[20].npcs[26] = {script=0x233b8, palette=0x1, flag=0x3a2, vramAddr=0x38, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x21, y=0x38, speed=0x2, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[27] = Entity{
			stage = stage,
			standPos = vec3(33, 7, 0),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 930),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map20_npc26", ...)
		}

		-- maps[20].treasures[0] = {pos={x=55, y=8}, flag=1, item="💍Sprint Shoes"}
		Treasure{
			stage = stage,
			standPos = vec3(55, 55, 0),
			gameStateKey = 'treasureFlag1',
			items = {items['💍Sprint Shoes']},
		}

		-- maps[20].touchTriggers[0] = {pos={x=37, y=49}, script={lo=45140, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 14, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch0", ...),
		}

		-- maps[20].touchTriggers[1] = {pos={x=38, y=49}, script={lo=45179, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 14, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch1", ...),
		}

		-- maps[20].touchTriggers[2] = {pos={x=39, y=49}, script={lo=45162, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 14, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch2", ...),
		}

		-- maps[20].touchTriggers[3] = {pos={x=38, y=8}, script={lo=41593, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 55, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch3", ...),
		}

		-- maps[20].touchTriggers[4] = {pos={x=15, y=57}, script={lo=45363, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(15, 6, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch4", ...),
		}

		-- maps[20].touchTriggers[5] = {pos={x=37, y=50}, script={lo=45573, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 13, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch5", ...),
		}

		-- maps[20].touchTriggers[6] = {pos={x=38, y=50}, script={lo=45616, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 13, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch6", ...),
		}

		-- maps[20].touchTriggers[7] = {pos={x=39, y=50}, script={lo=45597, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 13, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch7", ...),
		}

		-- maps[20].touchTriggers[8] = {pos={x=37, y=51}, script={lo=28803, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 12, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch8", ...),
		}

		-- maps[20].touchTriggers[9] = {pos={x=38, y=51}, script={lo=28843, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 12, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch9", ...),
		}

		-- maps[20].touchTriggers[10] = {pos={x=39, y=51}, script={lo=28823, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 12, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch10", ...),
		}

		-- maps[20].touchTriggers[11] = {pos={x=37, y=48}, script={lo=54065, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 15, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch11", ...),
		}

		-- maps[20].touchTriggers[12] = {pos={x=38, y=48}, script={lo=54108, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 15, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch12", ...),
		}

		-- maps[20].touchTriggers[13] = {pos={x=39, y=48}, script={lo=54090, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 15, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch13", ...),
		}

		-- maps[20].touchTriggers[14] = {pos={x=15, y=58}, script={lo=54108, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(15, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch14", ...),
		}

		-- maps[20].touchTriggers[15] = {pos={x=49, y=37}, script={lo=54308, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(49, 26, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch15", ...),
		}

		-- maps[20].touchTriggers[16] = {pos={x=37, y=20}, script={lo=54358, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 43, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch16", ...),
		}

		-- maps[20].touchTriggers[17] = {pos={x=38, y=20}, script={lo=54358, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 43, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch17", ...),
		}

		-- maps[20].touchTriggers[18] = {pos={x=39, y=20}, script={lo=54358, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 43, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map20_touch18", ...),
		}

		-- maps[20].doors[0] = {pos={x=41, y=36}, mapIndex=28, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=45}}
		TouchTrigger{
			stage = stage,
			pos = vec3(41, 27, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 28,
				pos = {8, 45},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[20].doors[1] = {pos={x=52, y=37}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=79, y=17}}
		TouchTrigger{
			stage = stage,
			pos = vec3(52, 26, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {79, 17},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].doors[2] = {pos={x=32, y=30}, mapIndex=24, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=25, y=13}}
		TouchTrigger{
			stage = stage,
			pos = vec3(32, 33, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 24,
				pos = {25, 13},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[20].doors[3] = {pos={x=29, y=25}, mapIndex=27, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=64, y=13}}
		TouchTrigger{
			stage = stage,
			pos = vec3(29, 38, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 27,
				pos = {64, 13},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[20].doors[4] = {pos={x=18, y=22}, mapIndex=30, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=110, y=25}}
		TouchTrigger{
			stage = stage,
			pos = vec3(18, 41, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {110, 25},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[20].doors[5] = {pos={x=32, y=16}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=80, y=35}}
		TouchTrigger{
			stage = stage,
			pos = vec3(32, 47, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {80, 35},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].doors[6] = {pos={x=41, y=22}, mapIndex=26, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=13}}
		TouchTrigger{
			stage = stage,
			pos = vec3(41, 41, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 26,
				pos = {44, 13},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[20].doors[7] = {pos={x=43, y=11}, mapIndex=25, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=6, y=14}}
		TouchTrigger{
			stage = stage,
			pos = vec3(43, 52, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 25,
				pos = {6, 14},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[20].doors[8] = {pos={x=46, y=10}, mapIndex=25, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=11, y=11}}
		TouchTrigger{
			stage = stage,
			pos = vec3(46, 53, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 25,
				pos = {11, 11},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[20].doors[9] = {pos={x=49, y=12}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=55, y=34}}
		TouchTrigger{
			stage = stage,
			pos = vec3(49, 51, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {55, 34},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].doors[10] = {pos={x=53, y=9}, mapIndex=30, destFacingDir=2, unknown_3_6=0, dest={x=67, y=28}}
		TouchTrigger{
			stage = stage,
			pos = vec3(53, 54, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 30,
				pos = {67, 28},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].doors[11] = {pos={x=15, y=56}, mapIndex=41, destFacingDir=0, unknown_3_6=0, dest={x=7, y=33}}
		TouchTrigger{
			stage = stage,
			pos = vec3(15, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 41,
				pos = {7, 33},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].doors[12] = {pos={x=22, y=44}, mapIndex=41, destFacingDir=3, unknown_3_6=0, dest={x=20, y=9}}
		TouchTrigger{
			stage = stage,
			pos = vec3(22, 19, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 41,
				pos = {20, 9},
				dir = 3,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].doors[13] = {pos={x=10, y=36}, mapIndex=48, destFacingDir=0, unknown_3_6=0, dest={x=87, y=31}}
		TouchTrigger{
			stage = stage,
			pos = vec3(10, 27, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 48,
				pos = {87, 31},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].doors[14] = {pos={x=26, y=8}, mapIndex=50, destFacingDir=3, unknown_3_6=0, dest={x=78, y=58}}
		TouchTrigger{
			stage = stage,
			pos = vec3(26, 55, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 50,
				pos = {78, 58},
				dir = 3,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].doors[15] = {pos={x=33, y=54}, mapIndex=104, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=108, y=52}}
		TouchTrigger{
			stage = stage,
			pos = vec3(33, 9, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 104,
				pos = {108, 52},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 1,
			},
		}

		-- maps[20].bigdoors[0] = {pos={x=0, y=62}, length=0x2b, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=83, y=36}}
		TouchTrigger{
			stage = stage,
			pos = vec3(0, 1, 1),
			size = vec3(44, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {83, 36},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[20].bigdoors[1] = {pos={x=34, y=1}, length=0x06, mapIndex=0x015, destFacingDir=0x0, unknown_3_6=0x0, dest={x=26, y=50}}
		TouchTrigger{
			stage = stage,
			pos = vec3(34, 62, 1),
			size = vec3(7, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 21,
				pos = {26, 50},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}
	end,
}
