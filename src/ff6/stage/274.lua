-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 274
return {
	name = "generated maps #274",
	originalName = nil,
	originalIndex = 274,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[274].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x34a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x07, speed=0x0, graphics=73, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(4, 24, -1),
			anim = anims[1+73],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 842,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map274_npc0", ...)
		}
		-- maps[274].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x34a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0e, speed=0x0, graphics=75, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(4, 17, -1),
			anim = anims[1+75],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 842,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map274_npc1", ...)
		}
		-- maps[274].npcs[2] = {script=0x05eb3, palette=0x4, flag=0x34a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x15, speed=0x0, graphics=76, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(4, 10, -1),
			anim = anims[1+76],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 842,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map274_npc2", ...)
		}
		-- maps[274].npcs[3] = {script=0x05eb3, palette=0x2, flag=0x34a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x07, speed=0x0, graphics=77, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(15, 24, -1),
			anim = anims[1+77],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 842,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map274_npc3", ...)
		}
		-- maps[274].npcs[4] = {script=0x05eb3, palette=0x2, flag=0x34a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0e, speed=0x0, graphics=78, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(15, 17, -1),
			anim = anims[1+78],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 842,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map274_npc4", ...)
		}
		-- maps[274].npcs[5] = {script=0x05eb3, palette=0x2, flag=0x34a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x15, speed=0x0, graphics=48, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(15, 10, -1),
			anim = anims[1+48],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 842,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map274_npc5", ...)
		}
		-- maps[274].npcs[6] = {script=0x279cd, palette=0x2, flag=0x345, vramAddr=0x4d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x04, y=0x07, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(4, 24, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map274_npc6", ...)
		}
		-- maps[274].npcs[7] = {script=0x279cd, palette=0x2, flag=0x345, vramAddr=0x4d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x04, y=0x0e, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(4, 17, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map274_npc7", ...)
		}
		-- maps[274].npcs[8] = {script=0x279cd, palette=0x2, flag=0x345, vramAddr=0x4d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x04, y=0x15, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(4, 10, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map274_npc8", ...)
		}
		-- maps[274].npcs[9] = {script=0x279cd, palette=0x2, flag=0x345, vramAddr=0x4d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x0f, y=0x07, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(15, 24, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map274_npc9", ...)
		}
		-- maps[274].npcs[10] = {script=0x279cd, palette=0x2, flag=0x345, vramAddr=0x4d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x0f, y=0x0e, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(15, 17, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map274_npc10", ...)
		}
		-- maps[274].npcs[11] = {script=0x279cd, palette=0x2, flag=0x345, vramAddr=0x4d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x0f, y=0x15, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(15, 10, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map274_npc11", ...)
		}
		-- maps[274].npcs[12] = {script=0x05eb3, palette=0x3, flag=0x344, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x11, speed=0x2, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(20, 14, -1),
			anim = anims[1+47],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map274_npc12", ...)
		}
		-- maps[274].npcs[13] = {script=0x05eb3, palette=0x3, flag=0x345, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x17, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(10, 8, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map274_npc13", ...)
		}
		-- maps[274].npcs[14] = {script=0x05eb3, palette=0x2, flag=0x345, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, showRider_or_specialGraphics=true, y=0x17, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(9, 8, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map274_npc14", ...)
		}
		-- maps[274].npcs[15] = {script=0x05eb3, palette=0x2, flag=0x345, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, showRider_or_specialGraphics=true, y=0x17, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(11, 8, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 837,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map274_npc15", ...)
		}
		-- maps[274].npcs[16] = {script=0x05eb3, palette=0x0, flag=0x34b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x19, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(10, 6, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 843,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map274_npc16", ...)
		}
		-- maps[274].npcs[17] = {script=0x10002, palette=0x6, flag=0x344, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x0a, showRider_or_specialGraphics=true, y=0x08, speed=0x1, graphics=116, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(10, 23, -1),
			anim = anims[1+116],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map274_npc17", ...)
		}
		-- maps[274].npcs[18] = {script=0x00084, palette=0x6, flag=0x344, vramAddr=0x04, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x14, showRider_or_specialGraphics=true, y=0x11, speed=0x1, graphics=120, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(20, 14, -1),
			anim = anims[1+120],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map274_npc18", ...)
		}

		-- maps[274].touchTriggers[0] = {pos={x=10, y=9}, script={lo=31328, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map274_touch0", ...),
		})

		-- maps[274].touchTriggers[1] = {pos={x=20, y=13}, script={lo=32579, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map274_touch1", ...),
		})

		-- maps[274].doors[0] = {pos={x=10, y=26}, mapIndex=273, destFacingDir=2, unknown_3_6=0, dest={x=25, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 273,
				pos = {25, 51},
				dir = 2,
			},
		})
	end,
}
