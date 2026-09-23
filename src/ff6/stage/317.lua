-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 317
return {
	name = "generated maps #317",
	originalName = nil,
	originalIndex = 317,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xd80 >> 8),
	paletteOffset = 0xd80 & 0xff,
	wavyLayer2 = true,
	randomBattleIndex = 183,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[317].npcs[0] = {script=0x1866f, palette=0x2, flag=0x224, vramAddr=0x6f, masterNPC=0x06, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x2, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 548,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc0", ...)
		}
		-- maps[317].npcs[1] = {script=0x186a0, palette=0x1, flag=0x225, vramAddr=0x20, hflip=true, masterNPC=0x06, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x1, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 549,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map317_npc1", ...)
		}
		-- maps[317].npcs[2] = {script=0x186d1, palette=0x4, flag=0x226, vramAddr=0x51, hflip=true, masterNPC=0x06, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 550,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc2", ...)
		}
		-- maps[317].npcs[3] = {script=0x18702, palette=0x0, flag=0x227, vramAddr=0x02, masterNPC=0x07, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 551,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc3", ...)
		}
		-- maps[317].npcs[4] = {script=0x18733, palette=0x0, flag=0x228, vramAddr=0x33, masterNPC=0x07, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x0, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 552,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc4", ...)
		}
		-- maps[317].npcs[5] = {script=0x18764, palette=0x0, flag=0x229, vramAddr=0x64, masterNPC=0x07, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x0, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 553,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc5", ...)
		}
		-- maps[317].npcs[6] = {script=0x18795, palette=0x3, flag=0x22a, vramAddr=0x15, hflip=true, masterNPC=0x07, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 554,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map317_npc6", ...)
		}
		-- maps[317].npcs[7] = {script=0x187c6, palette=0x3, flag=0x22b, vramAddr=0x46, hflip=true, masterNPC=0x07, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 555,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc7", ...)
		}
		-- maps[317].npcs[8] = {script=0x187f7, palette=0x4, flag=0x22c, vramAddr=0x77, hflip=true, masterNPC=0x07, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x2, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 556,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc8", ...)
		}
		-- maps[317].npcs[9] = {script=0x18828, palette=0x5, flag=0x22d, vramAddr=0x28, masterNPC=0x08, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 557,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc9", ...)
		}
		-- maps[317].npcs[10] = {script=0x18859, palette=0x3, flag=0x22e, vramAddr=0x59, masterNPC=0x08, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x2, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 558,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc10", ...)
		}
		-- maps[317].npcs[11] = {script=0x1888a, palette=0x5, flag=0x22f, vramAddr=0x0a, hflip=true, masterNPC=0x08, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x2, graphics=12, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+12],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 559,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc11", ...)
		}
		-- maps[317].npcs[12] = {script=0x188bb, palette=0x5, flag=0x230, vramAddr=0x3b, hflip=true, masterNPC=0x08, masterOffset=0x4, masterOffsetAxis=true, x=0x11, y=0x2e, speed=0x2, graphics=13, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+13],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 560,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc12", ...)
		}
		-- maps[317].npcs[13] = {script=0x188ec, palette=0x2, flag=0x231, vramAddr=0x6c, hflip=true, masterNPC=0x08, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x2, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 561,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc13", ...)
		}
		-- maps[317].npcs[14] = {script=0x1891d, palette=0x1, flag=0x232, vramAddr=0x1d, masterNPC=0x09, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x1, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 562,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map317_npc14", ...)
		}
		-- maps[317].npcs[15] = {script=0x1894e, palette=0x4, flag=0x233, vramAddr=0x4e, masterNPC=0x09, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 563,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc15", ...)
		}
		-- maps[317].npcs[16] = {script=0x1897f, palette=0x0, flag=0x234, vramAddr=0x7f, masterNPC=0x09, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 564,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc16", ...)
		}
		-- maps[317].npcs[17] = {script=0x189b0, palette=0x0, flag=0x235, vramAddr=0x30, hflip=true, masterNPC=0x09, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x0, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 565,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc17", ...)
		}
		-- maps[317].npcs[18] = {script=0x189e1, palette=0x0, flag=0x236, vramAddr=0x61, hflip=true, masterNPC=0x09, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x0, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 566,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc18", ...)
		}
		-- maps[317].npcs[19] = {script=0x18a12, palette=0x3, flag=0x237, vramAddr=0x12, masterNPC=0x0a, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 567,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map317_npc19", ...)
		}
		-- maps[317].npcs[20] = {script=0x18a43, palette=0x3, flag=0x238, vramAddr=0x43, masterNPC=0x0a, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 568,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc20", ...)
		}
		-- maps[317].npcs[21] = {script=0x18a74, palette=0x4, flag=0x239, vramAddr=0x74, masterNPC=0x0a, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x2, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 569,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc21", ...)
		}
		-- maps[317].npcs[22] = {script=0x18aa5, palette=0x5, flag=0x23a, vramAddr=0x25, hflip=true, masterNPC=0x0a, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 570,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc22", ...)
		}
		-- maps[317].npcs[23] = {script=0x18ad6, palette=0x3, flag=0x23b, vramAddr=0x56, hflip=true, masterNPC=0x0a, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x2, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[24] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 571,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc23", ...)
		}
		-- maps[317].npcs[24] = {script=0x18b07, palette=0x5, flag=0x23c, vramAddr=0x07, masterNPC=0x0b, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x2, graphics=12, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[25] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+12],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 572,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc24", ...)
		}
		-- maps[317].npcs[25] = {script=0x18b38, palette=0x5, flag=0x23d, vramAddr=0x38, masterNPC=0x0b, masterOffset=0x4, masterOffsetAxis=true, x=0x1b, y=0x34, speed=0x2, graphics=13, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[26] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+13],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 573,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc25", ...)
		}
		-- maps[317].npcs[26] = {script=0x05eb3, palette=0x3, flag=0x240, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2e, y=0x37, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[27] = Entity{
			stage = stage,
			standPos = vec3(46, 8, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 576,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc26", ...)
		}
		-- maps[317].npcs[27] = {script=0x05eb3, palette=0x3, flag=0x23f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x2d, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[28] = Entity{
			stage = stage,
			standPos = vec3(18, 18, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 575,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc27", ...)
		}
		-- maps[317].npcs[28] = {script=0x05eb3, palette=0x3, flag=0x23e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x34, speed=0x0, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[29] = Entity{
			stage = stage,
			standPos = vec3(28, 11, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 574,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map317_npc28", ...)
		}
		-- maps[317].npcs[29] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x35, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[30] = Entity{
			stage = stage,
			standPos = vec3(23, 10, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map317_npc29", ...)
		}

		-- maps[317].touchTriggers[0] = {pos={x=25, y=51}, script={lo=35689, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch0", ...),
		})

		-- maps[317].touchTriggers[1] = {pos={x=28, y=49}, script={lo=35689, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch1", ...),
		})

		-- maps[317].touchTriggers[2] = {pos={x=15, y=43}, script={lo=35715, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch2", ...),
		})

		-- maps[317].touchTriggers[3] = {pos={x=19, y=43}, script={lo=35715, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch3", ...),
		})

		-- maps[317].touchTriggers[4] = {pos={x=46, y=56}, script={lo=35754, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch4", ...),
		})

		-- maps[317].touchTriggers[5] = {pos={x=47, y=55}, script={lo=35754, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch5", ...),
		})

		-- maps[317].touchTriggers[6] = {pos={x=45, y=55}, script={lo=35754, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch6", ...),
		})

		-- maps[317].touchTriggers[7] = {pos={x=46, y=55}, script={lo=35793, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch7", ...),
		})

		-- maps[317].touchTriggers[8] = {pos={x=23, y=53}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map317_touch8", ...),
		})

		-- maps[317].doors[0] = {pos={x=11, y=38}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=24, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {24, 43},
				dir = 2,
			},
		})

		-- maps[317].doors[1] = {pos={x=9, y=44}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=9, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {9, 50},
				dir = 2,
			},
		})

		-- maps[317].doors[2] = {pos={x=3, y=47}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=5, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {5, 44},
				dir = 2,
			},
		})

		-- maps[317].doors[3] = {pos={x=19, y=39}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=5, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {5, 44},
				dir = 2,
			},
		})

		-- maps[317].doors[4] = {pos={x=12, y=48}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=15, y=41}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {15, 41},
				dir = 2,
			},
		})

		-- maps[317].doors[5] = {pos={x=13, y=47}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=18, y=59}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {18, 59},
				dir = 2,
			},
		})

		-- maps[317].doors[6] = {pos={x=14, y=48}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=24, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {24, 43},
				dir = 2,
			},
		})

		-- maps[317].doors[7] = {pos={x=23, y=41}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=25, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {25, 58},
				dir = 2,
			},
		})

		-- maps[317].doors[8] = {pos={x=25, y=57}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=23, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {23, 42},
				dir = 2,
			},
		})

		-- maps[317].doors[9] = {pos={x=25, y=41}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=27, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {27, 47},
				dir = 2,
			},
		})

		-- maps[317].doors[10] = {pos={x=22, y=46}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=18, y=59}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {18, 59},
				dir = 2,
			},
		})

		-- maps[317].doors[11] = {pos={x=21, y=58}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=20, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {20, 54},
				dir = 2,
			},
		})

		-- maps[317].doors[12] = {pos={x=8, y=55}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=46, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {46, 47},
				dir = 2,
			},
		})

		-- maps[317].doors[13] = {pos={x=46, y=46}, mapIndex=317, destFacingDir=2, unknown_3_6=0, dest={x=8, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 317,
				pos = {8, 56},
				dir = 2,
			},
		})
	end,
}
