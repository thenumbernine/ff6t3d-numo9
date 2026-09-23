-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 242 - VECTOR
return {
	name = "generated maps #242",
	originalName = "VECTOR",
	originalIndex = 242,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x880 >> 8),
	paletteOffset = 0x880 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[242].npcs[0] = {script=0x29627, palette=0x0, flag=0x33b, vramAddr=0x27, masterNPC=0x16, masterOffset=0x4, isSlave=true, x=0x2d, y=0x27, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(45, 24, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 827,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc0", ...)
		}
		-- maps[242].npcs[1] = {script=0x293ce, palette=0x1, flag=0x32b, vramAddr=0x4e, hflip=true, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x36, y=0x27, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(54, 24, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc1", ...)
		}
		-- maps[242].npcs[2] = {script=0x293ce, palette=0x2, flag=0x32b, vramAddr=0x4e, hflip=true, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x37, y=0x28, speed=0x2, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(55, 23, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc2", ...)
		}
		-- maps[242].npcs[3] = {script=0x293ce, palette=0x1, flag=0x32b, vramAddr=0x4e, hflip=true, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x36, y=0x29, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(54, 22, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc3", ...)
		}
		-- maps[242].npcs[4] = {script=0x2936d, palette=0x1, flag=0x32b, vramAddr=0x6d, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x25, y=0x30, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(37, 15, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc4", ...)
		}
		-- maps[242].npcs[5] = {script=0x293e8, palette=0x1, flag=0x32b, vramAddr=0x68, hflip=true, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x1d, y=0x0f, speed=0x2, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(29, 48, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc5", ...)
		}
		-- maps[242].npcs[6] = {script=0x293e4, palette=0x0, flag=0x32b, vramAddr=0x64, hflip=true, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x14, y=0x27, speed=0x2, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(20, 24, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc6", ...)
		}
		-- maps[242].npcs[7] = {script=0x29443, palette=0x3, flag=0x32b, vramAddr=0x43, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x22, y=0x1c, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(34, 35, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map242_npc7", ...)
		}
		-- maps[242].npcs[8] = {script=0x2942f, palette=0x0, flag=0x32b, vramAddr=0x2f, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x12, y=0x25, speed=0x2, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(18, 26, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc8", ...)
		}
		-- maps[242].npcs[9] = {script=0x29447, palette=0x1, flag=0x32b, vramAddr=0x47, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x0f, y=0x2d, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(15, 18, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map242_npc9", ...)
		}
		-- maps[242].npcs[10] = {script=0x2941e, palette=0x1, flag=0x32b, vramAddr=0x1e, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x18, showRider_or_specialGraphics=true, y=0x06, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(24, 57, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map242_npc10", ...)
		}
		-- maps[242].npcs[11] = {script=0x2941e, palette=0x1, flag=0x32b, vramAddr=0x1e, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x22, showRider_or_specialGraphics=true, y=0x06, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(34, 57, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map242_npc11", ...)
		}
		-- maps[242].npcs[12] = {script=0x2941e, palette=0x1, flag=0x32b, vramAddr=0x1e, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x18, showRider_or_specialGraphics=true, y=0x0e, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(24, 49, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map242_npc12", ...)
		}
		-- maps[242].npcs[13] = {script=0x2941e, palette=0x1, flag=0x32b, vramAddr=0x1e, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x22, showRider_or_specialGraphics=true, y=0x0e, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(34, 49, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map242_npc13", ...)
		}
		-- maps[242].npcs[14] = {script=0x293e8, palette=0x1, flag=0x32b, vramAddr=0x68, hflip=true, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x16, y=0x15, speed=0x2, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(22, 42, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc14", ...)
		}
		-- maps[242].npcs[15] = {script=0x293e8, palette=0x1, flag=0x32b, vramAddr=0x68, hflip=true, masterNPC=0x13, masterOffset=0x4, isSlave=true, x=0x0e, y=0x1d, speed=0x2, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(14, 34, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc15", ...)
		}
		-- maps[242].npcs[16] = {script=0x00000, palette=0x6, flag=0x34c, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x1f, showRider_or_specialGraphics=true, y=0x39, speed=0x0, graphics=125, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(31, 6, -1),
			anim = anims[1+125],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc16", ...)
		}
		-- maps[242].npcs[17] = {script=0x33001, palette=0x6, flag=0x34c, vramAddr=0x01, masterNPC=0x10, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x1f, showRider_or_specialGraphics=true, y=0x3a, speed=0x0, graphics=126, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(31, 5, -1),
			anim = anims[1+126],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc17", ...)
		}
		-- maps[242].npcs[18] = {script=0x35002, palette=0x6, flag=0x34c, vramAddr=0x02, masterNPC=0x10, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x1f, showRider_or_specialGraphics=true, y=0x3b, speed=0x0, graphics=127, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(31, 4, -1),
			anim = anims[1+127],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc18", ...)
		}
		-- maps[242].npcs[19] = {script=0x00010, palette=0x6, flag=0x34c, vramAddr=0x10, masterNPC=0x00, masterOffset=0x0, x=0x20, showRider_or_specialGraphics=true, y=0x39, speed=0x0, graphics=129, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(32, 6, -1),
			anim = anims[1+129],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc19", ...)
		}
		-- maps[242].npcs[20] = {script=0x33311, palette=0x6, flag=0x34c, vramAddr=0x11, masterNPC=0x13, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x20, showRider_or_specialGraphics=true, y=0x3a, speed=0x0, graphics=130, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(32, 5, -1),
			anim = anims[1+130],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc20", ...)
		}
		-- maps[242].npcs[21] = {script=0x35312, palette=0x6, flag=0x34c, vramAddr=0x12, masterNPC=0x13, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x20, showRider_or_specialGraphics=true, y=0x3b, speed=0x0, graphics=131, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(32, 4, -1),
			anim = anims[1+131],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc21", ...)
		}
		-- maps[242].npcs[22] = {script=0x00093, palette=0x6, flag=0x34c, vramAddr=0x13, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x21, showRider_or_specialGraphics=true, y=0x39, speed=0x0, graphics=125, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(33, 6, -1),
			anim = anims[1+125],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc22", ...)
		}
		-- maps[242].npcs[23] = {script=0x33694, palette=0x6, flag=0x34c, vramAddr=0x14, hflip=true, masterNPC=0x16, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x21, showRider_or_specialGraphics=true, y=0x3a, speed=0x0, graphics=126, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[24] = Entity{
			stage = stage,
			standPos = vec3(33, 5, -1),
			anim = anims[1+126],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc23", ...)
		}
		-- maps[242].npcs[24] = {script=0x35695, palette=0x6, flag=0x34c, vramAddr=0x15, hflip=true, masterNPC=0x16, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x21, showRider_or_specialGraphics=true, y=0x3b, speed=0x0, graphics=127, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[25] = Entity{
			stage = stage,
			standPos = vec3(33, 4, -1),
			anim = anims[1+127],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 844,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map242_npc24", ...)
		}
		-- maps[242].npcs[25] = {script=0x05eb3, palette=0x5, flag=0x34d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x03, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[26] = Entity{
			stage = stage,
			standPos = vec3(57, 60, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 845,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc25", ...)
		}
		-- maps[242].npcs[26] = {script=0x05eb3, palette=0x5, flag=0x34d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3a, y=0x03, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[27] = Entity{
			stage = stage,
			standPos = vec3(58, 60, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 845,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc26", ...)
		}
		-- maps[242].npcs[27] = {script=0x05eb3, palette=0x5, flag=0x34d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3b, y=0x03, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[28] = Entity{
			stage = stage,
			standPos = vec3(59, 60, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 845,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map242_npc27", ...)
		}

		-- maps[242].touchTriggers[0] = {pos={x=43, y=38}, script={lo=38601, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch0", ...),
		})

		-- maps[242].touchTriggers[1] = {pos={x=30, y=59}, script={lo=33569, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch1", ...),
		})

		-- maps[242].touchTriggers[2] = {pos={x=31, y=60}, script={lo=33569, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch2", ...),
		})

		-- maps[242].touchTriggers[3] = {pos={x=32, y=60}, script={lo=33569, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch3", ...),
		})

		-- maps[242].touchTriggers[4] = {pos={x=33, y=60}, script={lo=33569, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch4", ...),
		})

		-- maps[242].touchTriggers[5] = {pos={x=34, y=59}, script={lo=33569, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch5", ...),
		})

		-- maps[242].touchTriggers[6] = {pos={x=56, y=39}, script={lo=37852, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch6", ...),
		})

		-- maps[242].touchTriggers[7] = {pos={x=57, y=39}, script={lo=37852, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch7", ...),
		})

		-- maps[242].touchTriggers[8] = {pos={x=58, y=39}, script={lo=37852, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(58, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map242_touch8", ...),
		})

		-- maps[242].doors[0] = {pos={x=10, y=24}, mapIndex=247, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=47, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 247,
				pos = {47, 19},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[242].doors[1] = {pos={x=11, y=41}, mapIndex=248, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 248,
				pos = {8, 14},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[242].doors[2] = {pos={x=11, y=52}, mapIndex=246, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=27, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 246,
				pos = {27, 15},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[242].doors[3] = {pos={x=17, y=54}, mapIndex=249, destFacingDir=0, unknown_3_6=0, dest={x=20, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 249,
				pos = {20, 32},
				dir = 0,
			},
		})

		-- maps[242].doors[4] = {pos={x=30, y=50}, mapIndex=245, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=7, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 245,
				pos = {7, 57},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[242].bigdoors[0] = {pos={x=28, y=1}, length=0x02, mapIndex=0x0f3, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=15, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 62, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 243,
				pos = {15, 29},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[242].bigdoors[1] = {pos={x=30, y=63}, length=0x0c, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=120, y=188}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 0, 0),
			size = vec3(13, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {120, 188},
				dir = 2,
			},
		})

		-- maps[242].bigdoors[2] = {pos={x=57, y=2}, length=0x02, mapIndex=0x106, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=28, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 61, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 262,
				pos = {28, 8},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
