-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 154
return {
	name = "generated maps #154",
	originalName = nil,
	originalIndex = 154,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x900 >> 8),
	paletteOffset = 0x900 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[154].npcs[0] = {script=0x244fb, palette=0x0, flag=0x36f, vramAddr=0x7b, hflip=true, masterNPC=0x04, masterOffset=0x2, isSlave=true, x=0x33, y=0x38, speed=0x2, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(51, 7, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 879,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map154_npc0", ...)
		}
		-- maps[154].npcs[1] = {script=0x24565, palette=0x2, flag=0x375, vramAddr=0x65, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x32, y=0x2c, speed=0x2, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(50, 19, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 885,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map154_npc1", ...)
		}
		-- maps[154].npcs[2] = {script=0x24aec, palette=0x2, flag=0x370, vramAddr=0x6c, hflip=true, masterNPC=0x0a, masterOffset=0x2, isSlave=true, x=0x37, y=0x2b, speed=0x1, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(55, 20, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 880,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc2", ...)
		}
		-- maps[154].npcs[3] = {script=0x24ae8, palette=0x0, flag=0x370, vramAddr=0x68, hflip=true, masterNPC=0x0a, masterOffset=0x2, isSlave=true, x=0x38, y=0x2d, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(56, 18, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 880,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc3", ...)
		}
		-- maps[154].npcs[4] = {script=0x24ae4, palette=0x1, flag=0x370, vramAddr=0x64, hflip=true, masterNPC=0x0a, masterOffset=0x2, isSlave=true, x=0x38, y=0x2b, speed=0x1, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(56, 20, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 880,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc4", ...)
		}
		-- maps[154].npcs[5] = {script=0x24ae0, palette=0x1, flag=0x370, vramAddr=0x60, hflip=true, masterNPC=0x0a, masterOffset=0x2, isSlave=true, x=0x37, y=0x2c, speed=0x1, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(55, 19, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 880,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc5", ...)
		}
		-- maps[154].npcs[6] = {script=0x2450b, palette=0x0, flag=0x371, vramAddr=0x0b, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x2b, y=0x39, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(43, 6, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 881,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc6", ...)
		}
		-- maps[154].npcs[7] = {script=0x24515, palette=0x1, flag=0x371, vramAddr=0x15, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x2c, y=0x39, speed=0x1, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(44, 6, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 881,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc7", ...)
		}
		-- maps[154].npcs[8] = {script=0x2451f, palette=0x1, flag=0x371, vramAddr=0x1f, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x30, y=0x37, speed=0x1, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(48, 8, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 881,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc8", ...)
		}
		-- maps[154].npcs[9] = {script=0x24529, palette=0x0, flag=0x36f, vramAddr=0x29, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x2f, y=0x34, speed=0x1, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(47, 11, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 879,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc9", ...)
		}
		-- maps[154].npcs[10] = {script=0x24539, palette=0x0, flag=0x36f, vramAddr=0x39, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x2d, y=0x37, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(45, 8, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 879,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc10", ...)
		}
		-- maps[154].npcs[11] = {script=0x24543, palette=0x1, flag=0x36f, vramAddr=0x43, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x2b, y=0x34, speed=0x1, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(43, 11, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 879,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc11", ...)
		}
		-- maps[154].npcs[12] = {script=0x2454d, palette=0x1, flag=0x36f, vramAddr=0x4d, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x29, y=0x38, speed=0x1, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(41, 7, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 879,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc12", ...)
		}
		-- maps[154].npcs[13] = {script=0x2455d, palette=0x1, flag=0x372, vramAddr=0x5d, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x2c, y=0x33, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(44, 12, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 882,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map154_npc13", ...)
		}
		-- maps[154].npcs[14] = {script=0x24561, palette=0x4, flag=0x373, vramAddr=0x61, masterNPC=0x05, masterOffset=0x2, isSlave=true, x=0x2d, y=0x33, speed=0x1, graphics=42, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(45, 12, -1),
			anim = anims[1+42],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 883,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc14", ...)
		}
		-- maps[154].npcs[15] = {script=0x2507a, palette=0x1, flag=0x376, vramAddr=0x7a, masterNPC=0x10, masterOffset=0x2, isSlave=true, x=0x38, y=0x2b, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(56, 20, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 886,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map154_npc15", ...)
		}
		-- maps[154].npcs[16] = {script=0x2507e, palette=0x4, flag=0x376, vramAddr=0x7e, masterNPC=0x10, masterOffset=0x2, isSlave=true, x=0x37, y=0x2b, speed=0x1, graphics=42, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(55, 20, -1),
			anim = anims[1+42],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 886,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc16", ...)
		}
		-- maps[154].npcs[17] = {script=0x2506e, palette=0x0, flag=0x377, vramAddr=0x6e, masterNPC=0x10, masterOffset=0x2, isSlave=true, x=0x32, y=0x2c, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(50, 19, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 887,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc17", ...)
		}
		-- maps[154].npcs[18] = {script=0x25076, palette=0x1, flag=0x377, vramAddr=0x76, masterNPC=0x10, masterOffset=0x2, isSlave=true, x=0x38, y=0x2d, speed=0x1, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(56, 18, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 887,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc18", ...)
		}
		-- maps[154].npcs[19] = {script=0x25072, palette=0x1, flag=0x377, vramAddr=0x72, masterNPC=0x10, masterOffset=0x2, isSlave=true, x=0x37, y=0x2c, speed=0x1, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(55, 19, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 887,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map154_npc19", ...)
		}

		-- maps[154].touchTriggers[0] = {pos={x=52, y=57}, script={lo=17479, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map154_touch0", ...),
		})

		-- maps[154].touchTriggers[1] = {pos={x=52, y=58}, script={lo=18832, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map154_touch1", ...),
		})

		-- maps[154].touchTriggers[2] = {pos={x=50, y=53}, script={lo=19133, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map154_touch2", ...),
		})

		-- maps[154].doors[0] = {pos={x=52, y=59}, mapIndex=165, destFacingDir=2, unknown_3_6=0, dest={x=10, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 165,
				pos = {10, 45},
				dir = 2,
			},
		})
	end,
}
