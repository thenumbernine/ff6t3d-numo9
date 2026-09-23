-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 341 - THAMASA
return {
	name = "generated maps #341",
	originalName = "THAMASA",
	originalIndex = 341,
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
		-- maps[341].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x21f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x1c, speed=0x0, graphics=16, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(26, 35, -1),
			anim = anims[1+16],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 543,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map341_npc0", ...)
		}
		-- maps[341].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x1c, speed=0x0, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(28, 35, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map341_npc1", ...)
		}
		-- maps[341].npcs[2] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x0e, speed=0x2, graphics=21, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(25, 49, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map341_npc2", ...)
		}
		-- maps[341].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x21f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x1c, speed=0x0, graphics=45, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(22, 35, -1),
			anim = anims[1+45],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 543,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map341_npc3", ...)
		}
		-- maps[341].npcs[4] = {script=0x05eb3, palette=0x2, flag=0x21f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x1b, speed=0x0, graphics=55, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(21, 36, -1),
			anim = anims[1+55],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 543,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map341_npc4", ...)
		}
		-- maps[341].npcs[5] = {script=0x05eb3, palette=0x3, flag=0x21f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x1d, speed=0x0, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(21, 34, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 543,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map341_npc5", ...)
		}
		-- maps[341].npcs[6] = {script=0x20942, palette=0x2, flag=0x21d, vramAddr=0x42, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x1a, showRider_or_specialGraphics=true, y=0x08, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(26, 55, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 541,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map341_npc6", ...)
		}
		-- maps[341].npcs[7] = {script=0x2094c, palette=0x2, flag=0x21d, vramAddr=0x4c, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x1a, showRider_or_specialGraphics=true, y=0x06, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(26, 57, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 541,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map341_npc7", ...)
		}
		-- maps[341].npcs[8] = {script=0x20956, palette=0x2, flag=0x21d, vramAddr=0x56, masterNPC=0x09, masterOffset=0x0, isSlave=true, x=0x1a, showRider_or_specialGraphics=true, y=0x04, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(26, 59, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 541,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map341_npc8", ...)
		}
		-- maps[341].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1e, y=0x1b, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(30, 36, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map341_npc9", ...)
		}
		-- maps[341].npcs[10] = {script=0x05eb3, palette=0x1, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1e, y=0x1d, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(30, 34, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map341_npc10", ...)
		}
		-- maps[341].npcs[11] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x15, speed=0x1, graphics=104, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(22, 42, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc11", ...)
		}
		-- maps[341].npcs[12] = {script=0x05eb3, palette=0x2, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x1c, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(23, 35, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc12", ...)
		}
		-- maps[341].npcs[13] = {script=0x05eb3, palette=0x2, flag=0x21e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x1d, speed=0x2, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(24, 34, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 542,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map341_npc13", ...)
		}
		-- maps[341].npcs[14] = {script=0x05eb3, palette=0x1, flag=0x21e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1b, y=0x1d, speed=0x1, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(27, 34, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 542,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc14", ...)
		}
		-- maps[341].npcs[15] = {script=0x05eb3, palette=0x3, flag=0x21e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x20, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(23, 31, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 542,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc15", ...)
		}
		-- maps[341].npcs[16] = {script=0x05eb3, palette=0x3, flag=0x21e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1f, y=0x21, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(31, 30, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 542,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map341_npc16", ...)
		}
		-- maps[341].npcs[17] = {script=0x1fff4, palette=0x3, flag=0x21d, vramAddr=0x74, hflip=true, masterNPC=0x1f, masterOffset=0x7, masterOffsetAxis=true, x=0x18, y=0x12, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(24, 45, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 541,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map341_npc17", ...)
		}
		-- maps[341].npcs[18] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x12, speed=0x1, graphics=104, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(24, 45, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc18", ...)
		}
		-- maps[341].npcs[19] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x12, speed=0x1, graphics=104, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(24, 45, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc19", ...)
		}
		-- maps[341].npcs[20] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x12, speed=0x1, graphics=104, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(24, 45, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc20", ...)
		}
		-- maps[341].npcs[21] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x12, speed=0x1, graphics=104, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(24, 45, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc21", ...)
		}
		-- maps[341].npcs[22] = {script=0x05eb3, palette=0x2, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x10, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(32, 47, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc22", ...)
		}
		-- maps[341].npcs[23] = {script=0x05eb3, palette=0x2, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x18, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[24] = Entity{
			stage = stage,
			standPos = vec3(32, 39, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc23", ...)
		}
		-- maps[341].npcs[24] = {script=0x05eb3, palette=0x2, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x1a, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[25] = Entity{
			stage = stage,
			standPos = vec3(25, 37, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc24", ...)
		}
		-- maps[341].npcs[25] = {script=0x05eb3, palette=0x2, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x13, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[26] = Entity{
			stage = stage,
			standPos = vec3(13, 44, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc25", ...)
		}
		-- maps[341].npcs[26] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x12, speed=0x1, graphics=104, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[27] = Entity{
			stage = stage,
			standPos = vec3(24, 45, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc26", ...)
		}
		-- maps[341].npcs[27] = {script=0x05eb3, palette=0x2, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x0d, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[28] = Entity{
			stage = stage,
			standPos = vec3(14, 50, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc27", ...)
		}
		-- maps[341].npcs[28] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x12, speed=0x1, graphics=104, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[29] = Entity{
			stage = stage,
			standPos = vec3(24, 45, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc28", ...)
		}
		-- maps[341].npcs[29] = {script=0x05eb3, palette=0x2, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x06, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[30] = Entity{
			stage = stage,
			standPos = vec3(23, 57, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map341_npc29", ...)
		}

		-- maps[341].touchTriggers[0] = {pos={x=9, y=29}, script={lo=2370, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch0", ...),
		})

		-- maps[341].touchTriggers[1] = {pos={x=9, y=28}, script={lo=2370, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch1", ...),
		})

		-- maps[341].touchTriggers[2] = {pos={x=9, y=31}, script={lo=2370, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch2", ...),
		})

		-- maps[341].touchTriggers[3] = {pos={x=9, y=32}, script={lo=2370, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch3", ...),
		})

		-- maps[341].touchTriggers[4] = {pos={x=9, y=33}, script={lo=2370, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch4", ...),
		})

		-- maps[341].touchTriggers[5] = {pos={x=9, y=34}, script={lo=2370, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch5", ...),
		})

		-- maps[341].touchTriggers[6] = {pos={x=22, y=45}, script={lo=2380, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch6", ...),
		})

		-- maps[341].touchTriggers[7] = {pos={x=21, y=45}, script={lo=2380, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch7", ...),
		})

		-- maps[341].touchTriggers[8] = {pos={x=19, y=46}, script={lo=2380, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch8", ...),
		})

		-- maps[341].touchTriggers[9] = {pos={x=20, y=46}, script={lo=2380, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch9", ...),
		})

		-- maps[341].touchTriggers[10] = {pos={x=24, y=45}, script={lo=2380, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch10", ...),
		})

		-- maps[341].touchTriggers[11] = {pos={x=25, y=45}, script={lo=2380, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch11", ...),
		})

		-- maps[341].touchTriggers[12] = {pos={x=25, y=16}, script={lo=2390, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch12", ...),
		})

		-- maps[341].touchTriggers[13] = {pos={x=24, y=16}, script={lo=2390, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch13", ...),
		})

		-- maps[341].touchTriggers[14] = {pos={x=27, y=16}, script={lo=2390, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch14", ...),
		})

		-- maps[341].touchTriggers[15] = {pos={x=28, y=15}, script={lo=2390, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map341_touch15", ...),
		})

		-- maps[341].doors[0] = {pos={x=14, y=37}, mapIndex=345, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=10, y=47}}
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

		-- maps[341].doors[1] = {pos={x=20, y=37}, mapIndex=345, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=47}}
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

		-- maps[341].doors[2] = {pos={x=26, y=37}, mapIndex=347, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=36, y=44}}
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

		-- maps[341].doors[3] = {pos={x=40, y=30}, mapIndex=350, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=13}}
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

		-- maps[341].doors[4] = {pos={x=29, y=13}, mapIndex=349, destFacingDir=0, unknown_3_6=0, dest={x=37, y=24}}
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

		-- maps[341].doors[5] = {pos={x=16, y=7}, mapIndex=348, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=60, y=42}}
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

		-- maps[341].doors[6] = {pos={x=12, y=19}, mapIndex=346, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=23}}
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
	end,
}
