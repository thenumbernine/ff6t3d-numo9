-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 119
return {
	name = "generated maps #119",
	originalName = nil,
	originalIndex = 119,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x400 >> 8),
	paletteOffset = 0x400 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[119].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x129, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x08, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(12, 55, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 297,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			vehicleHideRider = true,
			onAct = |...| npcAct("map119_npc0", ...)
		}
		-- maps[119].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x12a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x0a, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(12, 53, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 298,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			vehicleHideRider = true,
			onAct = |...| npcAct("map119_npc1", ...)
		}
		-- maps[119].npcs[2] = {script=0x11483, palette=0x4, flag=0x12b, vramAddr=0x03, hflip=true, masterNPC=0x14, masterOffset=0x0, masterOffsetAxis=true, x=0x01, y=0x17, speed=0x3, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(1, 40, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 299,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc2", ...)
		}
		-- maps[119].npcs[3] = {script=0x05eb3, palette=0x1, flag=0x12c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x11, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(5, 46, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 300,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc3", ...)
		}
		-- maps[119].npcs[4] = {script=0x05eb3, palette=0x1, flag=0x12d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x11, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(12, 46, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 301,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc4", ...)
		}
		-- maps[119].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x12e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x1e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(16, 33, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 302,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc5", ...)
		}
		-- maps[119].npcs[6] = {script=0x05eb3, palette=0x1, flag=0x12f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x1e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(17, 33, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 303,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc6", ...)
		}
		-- maps[119].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x130, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x0e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(12, 49, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 304,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc7", ...)
		}
		-- maps[119].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x131, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x0e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(13, 49, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 305,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc8", ...)
		}
		-- maps[119].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x132, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x1b, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(11, 36, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 306,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc9", ...)
		}
		-- maps[119].npcs[10] = {script=0x05eb3, palette=0x1, flag=0x133, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x1a, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(13, 37, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 307,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc10", ...)
		}
		-- maps[119].npcs[11] = {script=0x05eb3, palette=0x1, flag=0x135, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x0c, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(16, 51, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 309,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map119_npc11", ...)
		}
		-- maps[119].npcs[12] = {script=0x11955, palette=0x1, flag=0x136, vramAddr=0x55, masterNPC=0x19, masterOffset=0x0, masterOffsetAxis=true, x=0x19, showRider_or_specialGraphics=true, y=0x27, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(25, 24, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 310,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map119_npc12", ...)
		}
		-- maps[119].npcs[13] = {script=0x119af, palette=0x1, flag=0x137, vramAddr=0x2f, hflip=true, masterNPC=0x19, masterOffset=0x0, masterOffsetAxis=true, x=0x2b, showRider_or_specialGraphics=true, y=0x20, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(43, 31, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 311,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map119_npc13", ...)
		}
		-- maps[119].npcs[14] = {script=0x119e6, palette=0x1, flag=0x138, vramAddr=0x66, hflip=true, masterNPC=0x19, masterOffset=0x0, masterOffsetAxis=true, x=0x24, showRider_or_specialGraphics=true, y=0x0e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(36, 49, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 312,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map119_npc14", ...)
		}
		-- maps[119].npcs[15] = {script=0x11985, palette=0x1, flag=0x139, vramAddr=0x05, hflip=true, masterNPC=0x19, masterOffset=0x0, masterOffsetAxis=true, x=0x0f, showRider_or_specialGraphics=true, y=0x1e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(15, 33, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 313,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map119_npc15", ...)
		}

		-- maps[119].touchTriggers[0] = {pos={x=1, y=21}, script={lo=6361, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch0", ...),
		})

		-- maps[119].touchTriggers[1] = {pos={x=1, y=22}, script={lo=6361, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch1", ...),
		})

		-- maps[119].touchTriggers[2] = {pos={x=1, y=23}, script={lo=6361, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch2", ...),
		})

		-- maps[119].touchTriggers[3] = {pos={x=1, y=24}, script={lo=6361, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch3", ...),
		})

		-- maps[119].touchTriggers[4] = {pos={x=25, y=45}, script={lo=6361, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch4", ...),
		})

		-- maps[119].touchTriggers[5] = {pos={x=16, y=30}, script={lo=6421, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch5", ...),
		})

		-- maps[119].touchTriggers[6] = {pos={x=16, y=31}, script={lo=6421, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch6", ...),
		})

		-- maps[119].touchTriggers[7] = {pos={x=11, y=15}, script={lo=6453, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch7", ...),
		})

		-- maps[119].touchTriggers[8] = {pos={x=12, y=15}, script={lo=6453, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch8", ...),
		})

		-- maps[119].touchTriggers[9] = {pos={x=13, y=15}, script={lo=6453, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch9", ...),
		})

		-- maps[119].touchTriggers[10] = {pos={x=14, y=15}, script={lo=6453, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch10", ...),
		})

		-- maps[119].touchTriggers[11] = {pos={x=2, y=13}, script={lo=6453, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch11", ...),
		})

		-- maps[119].touchTriggers[12] = {pos={x=3, y=13}, script={lo=6453, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch12", ...),
		})

		-- maps[119].touchTriggers[13] = {pos={x=9, y=20}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch13", ...),
		})

		-- maps[119].touchTriggers[14] = {pos={x=12, y=20}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch14", ...),
		})

		-- maps[119].touchTriggers[15] = {pos={x=8, y=21}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch15", ...),
		})

		-- maps[119].touchTriggers[16] = {pos={x=11, y=21}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch16", ...),
		})

		-- maps[119].touchTriggers[17] = {pos={x=7, y=22}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch17", ...),
		})

		-- maps[119].touchTriggers[18] = {pos={x=10, y=22}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch18", ...),
		})

		-- maps[119].touchTriggers[19] = {pos={x=13, y=22}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch19", ...),
		})

		-- maps[119].touchTriggers[20] = {pos={x=6, y=23}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch20", ...),
		})

		-- maps[119].touchTriggers[21] = {pos={x=9, y=23}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch21", ...),
		})

		-- maps[119].touchTriggers[22] = {pos={x=12, y=23}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch22", ...),
		})

		-- maps[119].touchTriggers[23] = {pos={x=8, y=24}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch23", ...),
		})

		-- maps[119].touchTriggers[24] = {pos={x=11, y=24}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch24", ...),
		})

		-- maps[119].touchTriggers[25] = {pos={x=7, y=25}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch25", ...),
		})

		-- maps[119].touchTriggers[26] = {pos={x=10, y=25}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch26", ...),
		})

		-- maps[119].touchTriggers[27] = {pos={x=13, y=25}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch27", ...),
		})

		-- maps[119].touchTriggers[28] = {pos={x=6, y=26}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch28", ...),
		})

		-- maps[119].touchTriggers[29] = {pos={x=9, y=26}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch29", ...),
		})

		-- maps[119].touchTriggers[30] = {pos={x=12, y=26}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch30", ...),
		})

		-- maps[119].touchTriggers[31] = {pos={x=8, y=27}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch31", ...),
		})

		-- maps[119].touchTriggers[32] = {pos={x=11, y=27}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch32", ...),
		})

		-- maps[119].touchTriggers[33] = {pos={x=8, y=28}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch33", ...),
		})

		-- maps[119].touchTriggers[34] = {pos={x=7, y=29}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch34", ...),
		})

		-- maps[119].touchTriggers[35] = {pos={x=9, y=29}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch35", ...),
		})

		-- maps[119].touchTriggers[36] = {pos={x=6, y=27}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch36", ...),
		})

		-- maps[119].touchTriggers[37] = {pos={x=4, y=26}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch37", ...),
		})

		-- maps[119].touchTriggers[38] = {pos={x=11, y=28}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch38", ...),
		})

		-- maps[119].touchTriggers[39] = {pos={x=13, y=28}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch39", ...),
		})

		-- maps[119].touchTriggers[40] = {pos={x=7, y=19}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch40", ...),
		})

		-- maps[119].touchTriggers[41] = {pos={x=6, y=20}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch41", ...),
		})

		-- maps[119].touchTriggers[42] = {pos={x=12, y=29}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch42", ...),
		})

		-- maps[119].touchTriggers[43] = {pos={x=5, y=25}, script={lo=5049, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch43", ...),
		})

		-- maps[119].touchTriggers[44] = {pos={x=10, y=17}, script={lo=5794, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch44", ...),
		})

		-- maps[119].touchTriggers[45] = {pos={x=9, y=18}, script={lo=5823, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch45", ...),
		})

		-- maps[119].touchTriggers[46] = {pos={x=10, y=19}, script={lo=5852, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch46", ...),
		})

		-- maps[119].touchTriggers[47] = {pos={x=24, y=28}, script={lo=6485, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch47", ...),
		})

		-- maps[119].touchTriggers[48] = {pos={x=24, y=29}, script={lo=6485, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch48", ...),
		})

		-- maps[119].touchTriggers[49] = {pos={x=24, y=30}, script={lo=6485, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch49", ...),
		})

		-- maps[119].touchTriggers[50] = {pos={x=24, y=31}, script={lo=6485, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch50", ...),
		})

		-- maps[119].touchTriggers[51] = {pos={x=23, y=32}, script={lo=6485, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch51", ...),
		})

		-- maps[119].touchTriggers[52] = {pos={x=33, y=29}, script={lo=6575, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch52", ...),
		})

		-- maps[119].touchTriggers[53] = {pos={x=33, y=30}, script={lo=6575, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch53", ...),
		})

		-- maps[119].touchTriggers[54] = {pos={x=36, y=22}, script={lo=6630, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch54", ...),
		})

		-- maps[119].touchTriggers[55] = {pos={x=35, y=14}, script={lo=6673, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch55", ...),
		})

		-- maps[119].touchTriggers[56] = {pos={x=36, y=14}, script={lo=6691, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch56", ...),
		})

		-- maps[119].touchTriggers[57] = {pos={x=37, y=14}, script={lo=6682, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map119_touch57", ...),
		})
	end,
}
