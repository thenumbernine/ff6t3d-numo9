-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 55 - FIGARO CASTLE
return {
	name = "generated maps #55",
	originalName = "FIGARO CASTLE",
	originalIndex = 55,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x0 >> 8),
	paletteOffset = 0x0 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[55].npcs[0] = {script=0x071af, palette=0x2, flag=0x000, vramAddr=0x2f, hflip=true, masterNPC=0x11, masterOffset=0x3, x=0x1d, y=0x28, speed=0x3, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(29, 23, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map55_npc0", ...)
		}
		-- maps[55].npcs[1] = {script=0x07590, palette=0x2, flag=0x00e, vramAddr=0x10, hflip=true, masterNPC=0x15, masterOffset=0x3, x=0x18, y=0x1a, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(24, 37, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 14,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map55_npc1", ...)
		}
		-- maps[55].npcs[2] = {script=0x075b4, palette=0x2, flag=0x00e, vramAddr=0x34, hflip=true, masterNPC=0x15, masterOffset=0x3, x=0x20, y=0x1a, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(32, 37, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 14,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map55_npc2", ...)
		}
		-- maps[55].npcs[3] = {script=0x05f9f, palette=0x2, flag=0x015, vramAddr=0x1f, hflip=true, masterNPC=0x1f, masterOffset=0x2, x=0x18, y=0x10, speed=0x1, graphics=59, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(24, 47, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 21,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map55_npc3", ...)
		}
		-- maps[55].npcs[4] = {script=0x06f02, palette=0x3, flag=0x0fe, vramAddr=0x02, masterNPC=0x0f, masterOffset=0x3, x=0x1c, y=0x39, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(28, 6, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map55_npc4", ...)
		}
		-- maps[55].npcs[5] = {script=0x06ee6, palette=0x1, flag=0x0fe, vramAddr=0x66, hflip=true, masterNPC=0x0e, masterOffset=0x3, x=0x1b, y=0x3a, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(27, 5, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map55_npc5", ...)
		}
		-- maps[55].npcs[6] = {script=0x06ef2, palette=0x1, flag=0x0fe, vramAddr=0x72, hflip=true, masterNPC=0x0e, masterOffset=0x3, x=0x1d, y=0x3a, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(29, 5, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map55_npc6", ...)
		}
		-- maps[55].npcs[7] = {script=0x0661f, palette=0x2, flag=0x00d, vramAddr=0x1f, masterNPC=0x06, masterOffset=0x3, x=0x17, y=0x1a, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(23, 37, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 13,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map55_npc7", ...)
		}
		-- maps[55].npcs[8] = {script=0x0661f, palette=0x2, flag=0x00d, vramAddr=0x1f, masterNPC=0x06, masterOffset=0x3, x=0x21, y=0x1a, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(33, 37, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 13,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map55_npc8", ...)
		}
		-- maps[55].npcs[9] = {script=0x075d8, palette=0x2, flag=0x00b, vramAddr=0x58, hflip=true, masterNPC=0x15, masterOffset=0x3, x=0x2c, y=0x15, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(44, 42, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 11,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map55_npc9", ...)
		}
		-- maps[55].npcs[10] = {script=0x075dc, palette=0x2, flag=0x00b, vramAddr=0x5c, hflip=true, masterNPC=0x15, masterOffset=0x3, x=0x0c, y=0x15, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(12, 42, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 11,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map55_npc10", ...)
		}
		-- maps[55].npcs[11] = {script=0x06f60, palette=0x1, flag=0x011, vramAddr=0x60, masterNPC=0x0f, masterOffset=0x3, x=0x1c, y=0x0f, speed=0x2, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(28, 48, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 17,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map55_npc11", ...)
		}
		-- maps[55].npcs[12] = {script=0x05eb3, palette=0x2, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1f, y=0x1b, speed=0x3, graphics=34, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(31, 36, -1),
			anim = anims[1+34],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map55_npc12", ...)
		}
		-- maps[55].npcs[13] = {script=0x05eb3, palette=0x2, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x28, y=0x16, speed=0x3, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(40, 41, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map55_npc13", ...)
		}
		-- maps[55].npcs[14] = {script=0x05eb3, palette=0x2, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x16, speed=0x3, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(18, 41, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[1],
			vehicleHideRider = true,
			onAct = |...| npcAct("map55_npc14", ...)
		}
		-- maps[55].npcs[15] = {script=0x05eb3, palette=0x1, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map55_npc15", ...)
		}
		-- maps[55].npcs[16] = {script=0x05eb3, palette=0x1, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map55_npc16", ...)
		}
		-- maps[55].npcs[17] = {script=0x071af, palette=0x2, flag=0x00b, vramAddr=0x2f, hflip=true, masterNPC=0x11, masterOffset=0x3, x=0x21, showRider_or_specialGraphics=true, y=0x29, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(33, 22, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 11,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[1],
			onAct = |...| npcAct("map55_npc17", ...)
		}
		-- maps[55].npcs[18] = {script=0x071af, palette=0x2, flag=0x00b, vramAddr=0x2f, hflip=true, masterNPC=0x11, masterOffset=0x3, x=0x17, showRider_or_specialGraphics=true, y=0x29, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(23, 22, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 11,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[1],
			onAct = |...| npcAct("map55_npc18", ...)
		}
		-- maps[55].npcs[19] = {script=0x071af, palette=0x2, flag=0x00b, vramAddr=0x2f, hflip=true, masterNPC=0x11, masterOffset=0x3, x=0x26, showRider_or_specialGraphics=true, y=0x1f, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(38, 32, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 11,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[1],
			onAct = |...| npcAct("map55_npc19", ...)
		}
		-- maps[55].npcs[20] = {script=0x071af, palette=0x2, flag=0x00b, vramAddr=0x2f, hflip=true, masterNPC=0x11, masterOffset=0x3, x=0x12, showRider_or_specialGraphics=true, y=0x1f, speed=0x1, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(18, 32, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 11,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[1],
			onAct = |...| npcAct("map55_npc20", ...)
		}
		-- maps[55].npcs[21] = {script=0x05eb3, palette=0x4, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x0d, speed=0x2, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(28, 50, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map55_npc21", ...)
		}

		-- maps[55].touchTriggers[0] = {pos={x=27, y=41}, script={lo=29004, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map55_touch0", ...),
		})

		-- maps[55].touchTriggers[1] = {pos={x=28, y=41}, script={lo=29004, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map55_touch1", ...),
		})

		-- maps[55].touchTriggers[2] = {pos={x=29, y=41}, script={lo=29004, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map55_touch2", ...),
		})

		-- maps[55].touchTriggers[3] = {pos={x=28, y=31}, script={lo=35309, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map55_touch3", ...),
		})

		-- maps[55].touchTriggers[4] = {pos={x=28, y=40}, script={lo=29041, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map55_touch4", ...),
		})

		-- maps[55].doors[0] = {pos={x=28, y=38}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=12, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {12, 49},
				dir = 0,
			},
		})

		-- maps[55].doors[1] = {pos={x=28, y=32}, mapIndex=59, destFacingDir=2, unknown_3_6=0, dest={x=12, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {12, 43},
				dir = 2,
			},
		})

		-- maps[55].doors[2] = {pos={x=28, y=13}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=27, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {27, 28},
				dir = 0,
			},
		})

		-- maps[55].doors[3] = {pos={x=28, y=7}, mapIndex=59, destFacingDir=2, unknown_3_6=0, dest={x=123, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {123, 9},
				dir = 2,
			},
		})

		-- maps[55].doors[4] = {pos={x=23, y=24}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=47, y=60}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {47, 60},
				dir = 0,
			},
		})

		-- maps[55].doors[5] = {pos={x=12, y=26}, mapIndex=57, destFacingDir=0, unknown_3_6=0, dest={x=67, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 57,
				pos = {67, 27},
				dir = 0,
			},
		})

		-- maps[55].doors[6] = {pos={x=12, y=19}, mapIndex=57, destFacingDir=3, unknown_3_6=0, dest={x=64, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 57,
				pos = {64, 14},
				dir = 3,
			},
		})

		-- maps[55].doors[7] = {pos={x=33, y=24}, mapIndex=60, destFacingDir=0, unknown_3_6=0, dest={x=103, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 60,
				pos = {103, 29},
				dir = 0,
			},
		})

		-- maps[55].doors[8] = {pos={x=44, y=26}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=79, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {79, 52},
				dir = 0,
			},
		})

		-- maps[55].doors[9] = {pos={x=44, y=19}, mapIndex=59, destFacingDir=3, unknown_3_6=0, dest={x=84, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {84, 43},
				dir = 3,
			},
		})

		-- maps[55].doors[10] = {pos={x=23, y=31}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=66, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {66, 49},
				dir = 0,
			},
		})

		-- maps[55].doors[11] = {pos={x=33, y=31}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=80, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {80, 17},
				dir = 0,
			},
		})

		-- maps[55].bigdoors[0] = {pos={x=0, y=43}, length=0x3f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=65, y=77}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 20, 0),
			size = vec3(64, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {65, 77},
				dir = 2,
			},
		})

		-- maps[55].bigdoors[1] = {pos={x=54, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=66, y=76}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 16, 0),
			size = vec3(1, 48, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {66, 76},
				dir = 1,
			},
		})

		-- maps[55].bigdoors[2] = {pos={x=0, y=0}, length=0x3f, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=64, y=75}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 63, 0),
			size = vec3(64, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {64, 75},
				dir = 0,
			},
		})

		-- maps[55].bigdoors[3] = {pos={x=0, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=63, y=76}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 16, 0),
			size = vec3(1, 48, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {63, 76},
				dir = 3,
			},
		})
	end,
}
