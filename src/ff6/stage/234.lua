-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 234
return {
	name = "generated maps #234",
	originalName = nil,
	originalIndex = 234,
	size = {32, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1380 >> 8),
	paletteOffset = 0x1380 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[234].npcs[0] = {script=0x0b724, palette=0x4, flag=0x000, vramAddr=0x24, masterNPC=0x17, masterOffset=0x5, x=0x0f, y=0x2e, speed=0x2, graphics=43, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 17, -1),
			anim = anims[1+43],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map234_npc0", ...)
		}
		-- maps[234].npcs[1] = {script=0x05eb3, palette=0x4, scrollingLayer=true, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x17, speed=0x2, graphics=43, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(16, 40, -1),
			anim = anims[1+43],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map234_npc1", ...)
		}
		-- maps[234].npcs[2] = {script=0x05eb3, palette=0x4, scrollingLayer=true, flag=0x043, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x17, speed=0x0, graphics=28, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(25, 40, -1),
			anim = anims[1+28],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 67,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map234_npc2", ...)
		}
		-- maps[234].npcs[3] = {script=0x05eb3, palette=0x1, scrollingLayer=true, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, showRider_or_specialGraphics=true, y=0x18, speed=0x3, graphics=59, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(23, 39, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[1],
			onAct = |...| npcAct("map234_npc3", ...)
		}
		-- maps[234].npcs[4] = {script=0x05eb3, palette=0x1, scrollingLayer=true, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, showRider_or_specialGraphics=true, y=0x19, speed=0x3, graphics=59, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(23, 38, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[1],
			onAct = |...| npcAct("map234_npc4", ...)
		}
		-- maps[234].npcs[5] = {script=0x05eb3, palette=0x1, scrollingLayer=true, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, showRider_or_specialGraphics=true, y=0x1a, speed=0x3, graphics=59, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(23, 37, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[1],
			onAct = |...| npcAct("map234_npc5", ...)
		}
		-- maps[234].npcs[6] = {script=0x05eb3, palette=0x4, scrollingLayer=true, flag=0x044, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x16, speed=0x0, graphics=28, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(16, 41, -1),
			anim = anims[1+28],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 68,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map234_npc6", ...)
		}
		-- maps[234].npcs[7] = {script=0x0b714, palette=0x0, flag=0x051, vramAddr=0x14, masterNPC=0x17, masterOffset=0x5, x=0x11, y=0x2e, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(17, 17, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 81,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map234_npc7", ...)
		}
		-- maps[234].npcs[8] = {script=0x0b718, palette=0x0, flag=0x052, vramAddr=0x18, masterNPC=0x17, masterOffset=0x5, x=0x12, y=0x2e, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(18, 17, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 82,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map234_npc8", ...)
		}
		-- maps[234].npcs[9] = {script=0x0b71c, palette=0x4, flag=0x053, vramAddr=0x1c, masterNPC=0x17, masterOffset=0x5, x=0x13, y=0x2e, speed=0x2, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(19, 17, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 83,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map234_npc9", ...)
		}
		-- maps[234].npcs[10] = {script=0x0b720, palette=0x3, flag=0x054, vramAddr=0x20, masterNPC=0x17, masterOffset=0x5, x=0x14, y=0x2e, speed=0x2, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(20, 17, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 84,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map234_npc10", ...)
		}

		-- maps[234].doors[0] = {pos={x=4, y=24}, mapIndex=238, destFacingDir=0, unknown_3_6=0, dest={x=117, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 238,
				pos = {117, 14},
				dir = 0,
			},
		})

		-- maps[234].doors[1] = {pos={x=28, y=24}, mapIndex=238, destFacingDir=0, unknown_3_6=0, dest={x=114, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 238,
				pos = {114, 36},
				dir = 0,
			},
		})

		-- maps[234].doors[2] = {pos={x=7, y=49}, mapIndex=237, destFacingDir=2, unknown_3_6=0, dest={x=48, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 237,
				pos = {48, 32},
				dir = 2,
			},
		})

		-- maps[234].doors[3] = {pos={x=25, y=49}, mapIndex=237, destFacingDir=2, unknown_3_6=0, dest={x=72, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 237,
				pos = {72, 32},
				dir = 2,
			},
		})
	end,
}
