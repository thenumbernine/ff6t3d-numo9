-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 75 - SOUTH FIGARO
return {
	name = "generated maps #75",
	originalName = "SOUTH FIGARO",
	originalIndex = 75,
	size = {64, 64},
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
		-- maps[75].npcs[0] = {script=0x077ad, palette=0x1, flag=0x003, vramAddr=0x2d, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x0d, y=0x22, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(13, 29, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map75_npc0", ...)
		}
		-- maps[75].npcs[1] = {script=0x077b1, palette=0x1, flag=0x003, vramAddr=0x31, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x0c, y=0x23, speed=0x1, graphics=54, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(12, 28, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map75_npc1", ...)
		}
		-- maps[75].npcs[2] = {script=0x077b5, palette=0x0, flag=0x003, vramAddr=0x35, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x1d, y=0x20, speed=0x2, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(29, 31, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc2", ...)
		}
		-- maps[75].npcs[3] = {script=0x077b9, palette=0x1, flag=0x003, vramAddr=0x39, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x2b, y=0x0a, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(43, 53, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map75_npc3", ...)
		}
		-- maps[75].npcs[4] = {script=0x077bd, palette=0x0, flag=0x003, vramAddr=0x3d, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x15, y=0x30, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(21, 15, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map75_npc4", ...)
		}
		-- maps[75].npcs[5] = {script=0x05eb3, palette=0x4, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x1f, speed=0x2, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(4, 32, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc5", ...)
		}
		-- maps[75].npcs[6] = {script=0x077c1, palette=0x1, flag=0x003, vramAddr=0x41, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x30, y=0x2c, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(48, 19, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map75_npc6", ...)
		}
		-- maps[75].npcs[7] = {script=0x077c5, palette=0x1, flag=0x003, vramAddr=0x45, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x13, y=0x1e, speed=0x2, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(19, 33, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc7", ...)
		}
		-- maps[75].npcs[8] = {script=0x077d3, palette=0x0, flag=0x003, vramAddr=0x53, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x25, y=0x30, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(37, 15, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map75_npc8", ...)
		}
		-- maps[75].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc9", ...)
		}
		-- maps[75].npcs[10] = {script=0x0854f, palette=0x1, flag=0x00c, vramAddr=0x4f, masterNPC=0x05, masterOffset=0x4, x=0x1e, showRider_or_specialGraphics=true, y=0x2a, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(30, 21, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map75_npc10", ...)
		}
		-- maps[75].npcs[11] = {script=0x0856f, palette=0x1, flag=0x00c, vramAddr=0x6f, masterNPC=0x05, masterOffset=0x4, x=0x0e, showRider_or_specialGraphics=true, y=0x18, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(14, 39, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map75_npc11", ...)
		}
		-- maps[75].npcs[12] = {script=0x085e2, palette=0x1, flag=0x00c, vramAddr=0x62, hflip=true, masterNPC=0x05, masterOffset=0x4, x=0x05, showRider_or_specialGraphics=true, y=0x21, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(5, 30, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map75_npc12", ...)
		}
		-- maps[75].npcs[13] = {script=0x0858f, palette=0x1, flag=0x00c, vramAddr=0x0f, hflip=true, masterNPC=0x05, masterOffset=0x4, x=0x13, showRider_or_specialGraphics=true, y=0x33, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(19, 12, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map75_npc13", ...)
		}
		-- maps[75].npcs[14] = {script=0x085e2, palette=0x1, flag=0x00c, vramAddr=0x62, hflip=true, masterNPC=0x05, masterOffset=0x4, x=0x09, showRider_or_specialGraphics=true, y=0x22, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(9, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map75_npc14", ...)
		}
		-- maps[75].npcs[15] = {script=0x05eb3, palette=0x1, flag=0x060, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x15, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(29, 42, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 96,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			vehicleHideRider = true,
			onAct = |...| npcAct("map75_npc15", ...)
		}
		-- maps[75].npcs[16] = {script=0x07e3c, palette=0x1, flag=0x00c, vramAddr=0x3c, masterNPC=0x1e, masterOffset=0x3, x=0x0f, y=0x14, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(15, 43, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc16", ...)
		}
		-- maps[75].npcs[17] = {script=0x07e2c, palette=0x1, flag=0x00c, vramAddr=0x2c, masterNPC=0x1e, masterOffset=0x3, x=0x34, y=0x26, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(52, 25, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc17", ...)
		}
		-- maps[75].npcs[18] = {script=0x07e2c, palette=0x1, flag=0x00c, vramAddr=0x2c, masterNPC=0x1e, masterOffset=0x3, x=0x2e, y=0x0d, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(46, 50, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc18", ...)
		}
		-- maps[75].npcs[19] = {script=0x07e5e, palette=0x1, flag=0x01b, vramAddr=0x5e, masterNPC=0x1e, masterOffset=0x3, x=0x0f, y=0x1b, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(15, 36, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 27,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc19", ...)
		}
		-- maps[75].npcs[20] = {script=0x07e46, palette=0x1, flag=0x00c, vramAddr=0x46, masterNPC=0x1e, masterOffset=0x3, x=0x1c, y=0x16, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(28, 41, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc20", ...)
		}
		-- maps[75].npcs[21] = {script=0x07e7b, palette=0x0, flag=0x018, vramAddr=0x7b, masterNPC=0x1e, masterOffset=0x3, x=0x0b, y=0x15, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(11, 42, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 24,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map75_npc21", ...)
		}
		-- maps[75].npcs[22] = {script=0x07e9a, palette=0x0, flag=0x019, vramAddr=0x1a, hflip=true, masterNPC=0x1e, masterOffset=0x3, x=0x16, y=0x2f, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(22, 16, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 25,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map75_npc22", ...)
		}
		-- maps[75].npcs[23] = {script=0x085e2, palette=0x1, flag=0x00c, vramAddr=0x62, hflip=true, masterNPC=0x05, masterOffset=0x4, x=0x04, y=0x22, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[24] = Entity{
			stage = stage,
			standPos = vec3(4, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map75_npc23", ...)
		}

		-- maps[75].treasures[0] = {pos={x=22, y=18}, flag=20, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(22, 45, -1),
			treasureFlagIndex = 20,
			items = {items['Fenix Down']},
		})

		-- maps[75].treasures[1] = {pos={x=32, y=16}, flag=21, item="Tonic"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(32, 47, -1),
			treasureFlagIndex = 21,
			items = {items['Tonic']},
		})

		-- maps[75].treasures[2] = {pos={x=15, y=45}, flag=22, item="Antidote"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(15, 18, -1),
			treasureFlagIndex = 22,
			items = {items['Antidote']},
		})

		-- maps[75].treasures[3] = {pos={x=15, y=47}, flag=23, item="Eyedrop"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(15, 16, -1),
			treasureFlagIndex = 23,
			items = {items['Eyedrop']},
		})

		-- maps[75].treasures[4] = {pos={x=6, y=31}, flag=24, item="Tonic"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(6, 32, -1),
			treasureFlagIndex = 24,
			items = {items['Tonic']},
		})

		-- maps[75].treasures[5] = {pos={x=14, y=28}, flag=25, item="Green Cherry"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(14, 35, -1),
			treasureFlagIndex = 25,
			items = {items['Green Cherry']},
		})

		-- maps[75].treasures[6] = {pos={x=2, y=43}, flag=230, item="Soft"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(2, 20, -1),
			treasureFlagIndex = 230,
			items = {items['Soft']},
		})

		-- maps[75].treasures[7] = {pos={x=11, y=23}, flag=231, item="Warp Stone"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(11, 40, -1),
			treasureFlagIndex = 231,
			items = {items['Warp Stone']},
		})

		-- maps[75].touchTriggers[0] = {pos={x=23, y=17}, script={lo=31558, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map75_touch0", ...),
		})

		-- maps[75].doors[0] = {pos={x=15, y=18}, mapIndex=81, destFacingDir=0, unknown_3_6=0, dest={x=4, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {4, 16},
				dir = 0,
			},
		})

		-- maps[75].doors[1] = {pos={x=23, y=15}, mapIndex=81, destFacingDir=0, unknown_3_6=0, dest={x=16, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {16, 15},
				dir = 0,
			},
		})

		-- maps[75].doors[2] = {pos={x=22, y=14}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=8, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {8, 27},
				dir = 2,
			},
		})

		-- maps[75].doors[3] = {pos={x=48, y=37}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=52, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {52, 29},
				dir = 2,
			},
		})

		-- maps[75].doors[4] = {pos={x=34, y=35}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=4, y=6}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {4, 6},
				dir = 2,
			},
		})

		-- maps[75].doors[5] = {pos={x=37, y=40}, mapIndex=86, destFacingDir=0, unknown_3_6=0, dest={x=36, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {36, 22},
				dir = 0,
			},
		})

		-- maps[75].doors[6] = {pos={x=15, y=37}, mapIndex=76, destFacingDir=0, unknown_3_6=0, dest={x=52, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 76,
				pos = {52, 14},
				dir = 0,
			},
		})

		-- maps[75].doors[7] = {pos={x=22, y=42}, mapIndex=78, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=26, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 78,
				pos = {26, 52},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[75].doors[8] = {pos={x=29, y=17}, mapIndex=77, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=103, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 77,
				pos = {103, 16},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[75].doors[9] = {pos={x=35, y=17}, mapIndex=77, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=114, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 77,
				pos = {114, 16},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[75].doors[10] = {pos={x=44, y=30}, mapIndex=85, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=104, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 85,
				pos = {104, 57},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[75].doors[11] = {pos={x=46, y=39}, mapIndex=86, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=49, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {49, 54},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[75].bigdoors[0] = {pos={x=0, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=84, y=112}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 16, 0),
			size = vec3(1, 48, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {84, 112},
				dir = 3,
			},
		})

		-- maps[75].bigdoors[1] = {pos={x=56, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=87, y=112}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 16, 0),
			size = vec3(1, 48, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {87, 112},
				dir = 1,
			},
		})

		-- maps[75].bigdoors[2] = {pos={x=0, y=1}, length=0x3f, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=85, y=111}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 62, 0),
			size = vec3(64, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {85, 111},
				dir = 0,
			},
		})

		-- maps[75].bigdoors[3] = {pos={x=18, y=55}, length=0x02, mapIndex=0x05b, destFacingDir=0x2, unknown_3_6=0x0, dest={x=9, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 8, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 91,
				pos = {9, 2},
				dir = 2,
			},
		})

		-- maps[75].bigdoors[4] = {pos={x=8, y=32}, length=0x02, mapIndex=0x050, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=88, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 31, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 80,
				pos = {88, 46},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
