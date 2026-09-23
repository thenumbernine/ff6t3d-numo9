-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 22
return {
	name = "generated maps #22",
	originalName = nil,
	originalIndex = 22,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x680 >> 8),
	paletteOffset = 0x680 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[22].npcs[0] = {script=0x2bca0, palette=0x3, flag=0x312, vramAddr=0x20, hflip=true, masterNPC=0x1c, masterOffset=0x5, isSlave=true, x=0x13, y=0x25, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(19, 26, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 786,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map22_npc0", ...)
		}
		-- maps[22].npcs[1] = {script=0x2c547, palette=0x2, flag=0x31b, vramAddr=0x47, masterNPC=0x05, masterOffset=0x6, isSlave=true, x=0x00, y=0x00, speed=0x3, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 795,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map22_npc1", ...)
		}
		-- maps[22].npcs[2] = {script=0x2c3eb, palette=0x1, flag=0x31b, vramAddr=0x6b, hflip=true, masterNPC=0x03, masterOffset=0x6, isSlave=true, x=0x12, y=0x0b, speed=0x3, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(18, 52, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 795,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map22_npc2", ...)
		}
		-- maps[22].npcs[3] = {script=0x2c4d3, palette=0x0, flag=0x31b, vramAddr=0x53, hflip=true, masterNPC=0x04, masterOffset=0x6, isSlave=true, x=0x13, y=0x0b, speed=0x3, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(19, 52, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 795,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map22_npc3", ...)
		}
		-- maps[22].npcs[4] = {script=0x2c499, palette=0x4, flag=0x31b, vramAddr=0x19, hflip=true, masterNPC=0x04, masterOffset=0x6, isSlave=true, x=0x14, y=0x0b, speed=0x3, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(20, 52, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 795,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map22_npc4", ...)
		}
		-- maps[22].npcs[5] = {script=0x2c425, palette=0x0, flag=0x31b, vramAddr=0x25, masterNPC=0x04, masterOffset=0x6, isSlave=true, x=0x15, y=0x0b, speed=0x3, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(21, 52, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 795,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map22_npc5", ...)
		}
		-- maps[22].npcs[6] = {script=0x2c45f, palette=0x0, flag=0x31b, vramAddr=0x5f, masterNPC=0x04, masterOffset=0x6, isSlave=true, x=0x16, y=0x0b, speed=0x3, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(22, 52, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 795,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map22_npc6", ...)
		}
		-- maps[22].npcs[7] = {script=0x2c50d, palette=0x3, flag=0x31b, vramAddr=0x0d, masterNPC=0x05, masterOffset=0x6, isSlave=true, x=0x17, y=0x0b, speed=0x3, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(23, 52, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 795,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map22_npc7", ...)
		}
		-- maps[22].npcs[8] = {script=0x2c605, palette=0x3, flag=0x31b, vramAddr=0x05, masterNPC=0x06, masterOffset=0x6, isSlave=true, x=0x14, y=0x07, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(20, 56, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 795,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map22_npc8", ...)
		}
		-- maps[22].npcs[9] = {script=0x2c90c, palette=0x0, flag=0x31d, vramAddr=0x0c, masterNPC=0x09, masterOffset=0x6, isSlave=true, x=0x12, y=0x21, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(18, 30, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 797,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc9", ...)
		}
		-- maps[22].npcs[10] = {script=0x2c943, palette=0x0, flag=0x31e, vramAddr=0x43, masterNPC=0x09, masterOffset=0x6, isSlave=true, x=0x13, y=0x21, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(19, 30, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 798,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc10", ...)
		}
		-- maps[22].npcs[11] = {script=0x2c97a, palette=0x0, flag=0x31f, vramAddr=0x7a, masterNPC=0x09, masterOffset=0x6, isSlave=true, x=0x14, y=0x21, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(20, 30, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 799,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc11", ...)
		}
		-- maps[22].npcs[12] = {script=0x2c9b1, palette=0x0, flag=0x320, vramAddr=0x31, hflip=true, masterNPC=0x09, masterOffset=0x6, isSlave=true, x=0x15, y=0x21, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(21, 30, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 800,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc12", ...)
		}
		-- maps[22].npcs[13] = {script=0x2c9e8, palette=0x0, flag=0x321, vramAddr=0x68, hflip=true, masterNPC=0x09, masterOffset=0x6, isSlave=true, x=0x16, y=0x21, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(22, 30, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 801,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc13", ...)
		}
		-- maps[22].npcs[14] = {script=0x2ca1f, palette=0x0, flag=0x322, vramAddr=0x1f, masterNPC=0x0a, masterOffset=0x6, isSlave=true, x=0x17, y=0x21, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(23, 30, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 802,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc14", ...)
		}
		-- maps[22].npcs[15] = {script=0x2ca56, palette=0x1, flag=0x323, vramAddr=0x56, masterNPC=0x0a, masterOffset=0x6, isSlave=true, x=0x12, y=0x22, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(18, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 803,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc15", ...)
		}
		-- maps[22].npcs[16] = {script=0x2ca6f, palette=0x1, flag=0x324, vramAddr=0x6f, masterNPC=0x0a, masterOffset=0x6, isSlave=true, x=0x13, y=0x22, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(19, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 804,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc16", ...)
		}
		-- maps[22].npcs[17] = {script=0x2caa6, palette=0x1, flag=0x325, vramAddr=0x26, hflip=true, masterNPC=0x0a, masterOffset=0x6, isSlave=true, x=0x14, y=0x22, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(20, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 805,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc17", ...)
		}
		-- maps[22].npcs[18] = {script=0x2cadd, palette=0x1, flag=0x326, vramAddr=0x5d, hflip=true, masterNPC=0x0a, masterOffset=0x6, isSlave=true, x=0x15, y=0x22, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(21, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 806,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc18", ...)
		}
		-- maps[22].npcs[19] = {script=0x2cb14, palette=0x1, flag=0x327, vramAddr=0x14, masterNPC=0x0b, masterOffset=0x6, isSlave=true, x=0x16, y=0x22, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(22, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 807,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc19", ...)
		}
		-- maps[22].npcs[20] = {script=0x2cb4b, palette=0x1, flag=0x31c, vramAddr=0x4b, masterNPC=0x0b, masterOffset=0x6, isSlave=true, x=0x17, y=0x22, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(23, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 796,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map22_npc20", ...)
		}
		-- maps[22].npcs[21] = {script=0x2c8e3, palette=0x3, flag=0x328, vramAddr=0x63, hflip=true, masterNPC=0x08, masterOffset=0x6, isSlave=true, x=0x14, y=0x07, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(20, 56, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 808,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map22_npc21", ...)
		}
		-- maps[22].npcs[22] = {script=0x05eb3, palette=0x6, flag=0x333, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x05, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(25, 58, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 819,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map22_npc22", ...)
		}

		-- maps[22].touchTriggers[0] = {pos={x=25, y=5}, script={lo=50561, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map22_touch0", ...),
		})

		-- maps[22].bigdoors[0] = {pos={x=16, y=41}, length=0x04, mapIndex=0x015, destFacingDir=0x2, unknown_3_6=0x0, dest={x=36, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 22, 0),
			size = vec3(5, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 21,
				pos = {36, 2},
				dir = 2,
			},
		})

		-- maps[22].bigdoors[1] = {pos={x=18, y=1}, length=0x04, mapIndex=0x017, destFacingDir=0x0, unknown_3_6=0x0, dest={x=25, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 62, 0),
			size = vec3(5, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 23,
				pos = {25, 31},
				dir = 0,
			},
		})
	end,
}
