-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 235
return {
	name = "generated maps #235",
	originalName = nil,
	originalIndex = 235,
	size = {32, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x580 >> 8),
	paletteOffset = 0x580 & 0xff,
	showTimer = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[235].npcs[0] = {script=0x05eb3, palette=0x0, scrollingLayer=true, flag=0x049, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x11, speed=0x2, graphics=26, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(16, 46, -1),
			anim = anims[1+26],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 73,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc0", ...)
		}
		-- maps[235].npcs[1] = {script=0x05eb3, palette=0x2, scrollingLayer=true, flag=0x049, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x15, speed=0x2, graphics=27, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(17, 42, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 73,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc1", ...)
		}
		-- maps[235].npcs[2] = {script=0x05eb3, palette=0x4, scrollingLayer=true, flag=0x049, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x15, speed=0x2, graphics=28, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(16, 42, -1),
			anim = anims[1+28],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 73,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc2", ...)
		}
		-- maps[235].npcs[3] = {script=0x05eb3, palette=0x2, scrollingLayer=true, flag=0x049, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x16, speed=0x3, graphics=19, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(14, 41, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 73,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map235_npc3", ...)
		}
		-- maps[235].npcs[4] = {script=0x05eb3, palette=0x2, scrollingLayer=true, flag=0x049, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x17, speed=0x3, graphics=19, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(17, 40, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 73,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map235_npc4", ...)
		}
		-- maps[235].npcs[5] = {script=0x05eb3, palette=0x1, scrollingLayer=true, flag=0x049, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x16, speed=0x3, graphics=59, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(13, 41, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 73,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map235_npc5", ...)
		}
		-- maps[235].npcs[6] = {script=0x05eb3, palette=0x1, scrollingLayer=true, flag=0x049, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x17, speed=0x3, graphics=59, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(18, 40, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 73,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map235_npc6", ...)
		}
		-- maps[235].npcs[7] = {script=0x0bf4b, palette=0x5, flag=0x04b, vramAddr=0x4b, masterNPC=0x1f, masterOffset=0x5, x=0x0f, y=0x07, speed=0x2, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(15, 56, -1),
			anim = anims[1+31],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 75,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc7", ...)
		}
		-- maps[235].npcs[8] = {script=0x0c368, palette=0x3, flag=0x04c, vramAddr=0x68, masterNPC=0x03, masterOffset=0x6, x=0x08, y=0x0b, speed=0x2, graphics=108, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(8, 52, -1),
			anim = anims[1+108],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 76,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc8", ...)
		}
		-- maps[235].npcs[9] = {script=0x0c37b, palette=0x3, flag=0x04d, vramAddr=0x7b, masterNPC=0x03, masterOffset=0x6, x=0x0b, y=0x0f, speed=0x2, graphics=108, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(11, 48, -1),
			anim = anims[1+108],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 77,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc9", ...)
		}
		-- maps[235].npcs[10] = {script=0x0c38e, palette=0x3, flag=0x04e, vramAddr=0x0e, hflip=true, masterNPC=0x03, masterOffset=0x6, x=0x12, y=0x0e, speed=0x2, graphics=108, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(18, 49, -1),
			anim = anims[1+108],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 78,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc10", ...)
		}
		-- maps[235].npcs[11] = {script=0x0c3a1, palette=0x3, flag=0x04f, vramAddr=0x21, hflip=true, masterNPC=0x03, masterOffset=0x6, x=0x15, y=0x07, speed=0x2, graphics=108, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(21, 56, -1),
			anim = anims[1+108],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 79,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc11", ...)
		}
		-- maps[235].npcs[12] = {script=0x0c3b4, palette=0x3, flag=0x050, vramAddr=0x34, hflip=true, masterNPC=0x03, masterOffset=0x6, x=0x0d, y=0x0c, speed=0x2, graphics=108, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(13, 51, -1),
			anim = anims[1+108],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 80,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc12", ...)
		}
		-- maps[235].npcs[13] = {script=0x05eb3, palette=0x4, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x07, speed=0x2, graphics=97, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(16, 56, -1),
			anim = anims[1+97],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map235_npc13", ...)
		}
		-- maps[235].npcs[14] = {script=0x09e84, palette=0x2, scrollingLayer=true, flag=0x087, vramAddr=0x04, hflip=true, masterNPC=0x1e, masterOffset=0x4, x=0x10, y=0x10, speed=0x1, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(16, 47, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 135,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map235_npc14", ...)
		}

		-- maps[235].doors[0] = {pos={x=6, y=18}, mapIndex=232, destFacingDir=2, unknown_3_6=0, dest={x=117, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 232,
				pos = {117, 5},
				dir = 2,
			},
		})
	end,
}
