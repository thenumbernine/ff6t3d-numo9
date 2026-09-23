-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 323 - ALBROOK
return {
	name = "generated maps #323",
	originalName = "ALBROOK",
	originalIndex = 323,
	size = {64, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x180 >> 8),
	paletteOffset = 0x180 & 0xff,
	wavyLayer3 = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[323].npcs[0] = {script=0x2601f, palette=0x1, flag=0x35f, vramAddr=0x1f, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x03, showRider_or_specialGraphics=true, y=0x12, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(3, 13, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 863,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map323_npc0", ...)
		}
		-- maps[323].npcs[1] = {script=0x26029, palette=0x1, flag=0x35f, vramAddr=0x29, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x03, showRider_or_specialGraphics=true, y=0x0f, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(3, 16, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 863,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map323_npc1", ...)
		}
		-- maps[323].npcs[2] = {script=0x2603d, palette=0x1, flag=0x35f, vramAddr=0x3d, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x2a, y=0x15, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(42, 10, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 863,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map323_npc2", ...)
		}
		-- maps[323].npcs[3] = {script=0x26033, palette=0x1, flag=0x35f, vramAddr=0x33, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x2e, y=0x15, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(46, 10, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 863,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map323_npc3", ...)
		}
		-- maps[323].npcs[4] = {script=0x26047, palette=0x1, flag=0x35f, vramAddr=0x47, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x10, y=0x0b, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(16, 20, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 863,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map323_npc4", ...)
		}
		-- maps[323].npcs[5] = {script=0x2601b, palette=0x1, flag=0x361, vramAddr=0x1b, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x2c, showRider_or_specialGraphics=true, y=0x1a, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(44, 5, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map323_npc5", ...)
		}
		-- maps[323].npcs[6] = {script=0x25fbd, palette=0x1, flag=0x35e, vramAddr=0x3d, hflip=true, masterNPC=0x1f, masterOffset=0x2, isSlave=true, x=0x08, y=0x10, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(8, 15, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map323_npc6", ...)
		}
		-- maps[323].npcs[7] = {script=0x25fcd, palette=0x1, flag=0x35e, vramAddr=0x4d, hflip=true, masterNPC=0x1f, masterOffset=0x2, isSlave=true, x=0x0e, y=0x0d, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(14, 18, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map323_npc7", ...)
		}
		-- maps[323].npcs[8] = {script=0x25fdd, palette=0x1, flag=0x35e, vramAddr=0x5d, hflip=true, masterNPC=0x1f, masterOffset=0x2, isSlave=true, x=0x10, y=0x0c, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(16, 19, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map323_npc8", ...)
		}
		-- maps[323].npcs[9] = {script=0x25fed, palette=0x2, flag=0x35e, vramAddr=0x6d, hflip=true, masterNPC=0x1f, masterOffset=0x2, isSlave=true, x=0x1f, y=0x0b, speed=0x1, graphics=33, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(31, 20, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map323_npc9", ...)
		}
		-- maps[323].npcs[10] = {script=0x25ff1, palette=0x0, flag=0x35e, vramAddr=0x71, hflip=true, masterNPC=0x1f, masterOffset=0x2, isSlave=true, x=0x24, y=0x14, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(36, 11, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map323_npc10", ...)
		}
		-- maps[323].npcs[11] = {script=0x25fff, palette=0x1, flag=0x35e, vramAddr=0x7f, hflip=true, masterNPC=0x1f, masterOffset=0x2, isSlave=true, x=0x32, y=0x0d, speed=0x0, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(50, 18, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map323_npc11", ...)
		}
		-- maps[323].npcs[12] = {script=0x05eb3, palette=0x0, flag=0x360, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x0f, speed=0x2, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(49, 16, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 864,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map323_npc12", ...)
		}

		-- maps[323].treasures[0] = {pos={x=56, y=13}, flag=98, item="Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(56, 18, -1),
			treasureFlagIndex = 98,
			items = {items['Potion']},
		})

		-- maps[323].touchTriggers[0] = {pos={x=43, y=26}, script={lo=25330, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map323_touch0", ...),
		})

		-- maps[323].touchTriggers[1] = {pos={x=45, y=26}, script={lo=25389, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map323_touch1", ...),
		})

		-- maps[323].doors[0] = {pos={x=54, y=12}, mapIndex=325, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=58, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 325,
				pos = {58, 56},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[323].doors[1] = {pos={x=23, y=19}, mapIndex=326, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=4, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 326,
				pos = {4, 55},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[323].doors[2] = {pos={x=39, y=19}, mapIndex=327, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=101, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 327,
				pos = {101, 23},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[323].doors[3] = {pos={x=7, y=13}, mapIndex=328, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=37, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 328,
				pos = {37, 54},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[323].doors[4] = {pos={x=18, y=11}, mapIndex=330, destFacingDir=0, unknown_3_6=0, dest={x=8, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 330,
				pos = {8, 26},
				dir = 0,
			},
		})

		-- maps[323].doors[5] = {pos={x=44, y=12}, mapIndex=330, destFacingDir=0, unknown_3_6=0, dest={x=37, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 330,
				pos = {37, 30},
				dir = 0,
			},
		})

		-- maps[323].bigdoors[0] = {pos={x=0, y=0}, length=0x1d, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=137, y=203}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 2, 0),
			size = vec3(1, 30, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {137, 203},
				dir = 3,
			},
		})

		-- maps[323].bigdoors[1] = {pos={x=0, y=1}, length=0x1f, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=138, y=202}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 30, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {138, 202},
				dir = 0,
			},
		})

		-- maps[323].bigdoors[2] = {pos={x=0, y=0}, length=0x1f, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=138, y=202}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 31, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {138, 202},
				dir = 0,
			},
		})

		-- maps[323].bigdoors[3] = {pos={x=43, y=29}, length=0x03, mapIndex=0x14c, destFacingDir=0x2, unknown_3_6=0x0, dest={x=22, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 2, 0),
			size = vec3(4, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 332,
				pos = {22, 2},
				dir = 2,
			},
		})
	end,
}
