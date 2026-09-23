-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 284 - MARANDA
return {
	name = "generated maps #284",
	originalName = "MARANDA",
	originalIndex = 284,
	size = {32, 32},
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
		-- maps[284].npcs[0] = {script=0x264ae, palette=0x0, flag=0x356, vramAddr=0x2e, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x1a, y=0x15, speed=0x2, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(26, 10, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 854,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map284_npc0", ...)
		}
		-- maps[284].npcs[1] = {script=0x264c6, palette=0x1, flag=0x35c, vramAddr=0x46, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x1b, y=0x15, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(27, 10, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map284_npc1", ...)
		}
		-- maps[284].npcs[2] = {script=0x264fa, palette=0x3, flag=0x356, vramAddr=0x7a, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x0e, y=0x09, speed=0x0, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(14, 22, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 854,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map284_npc2", ...)
		}
		-- maps[284].npcs[3] = {script=0x2707f, palette=0x4, flag=0x35c, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x14, y=0x0e, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(20, 17, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map284_npc3", ...)
		}
		-- maps[284].npcs[4] = {script=0x2707f, palette=0x4, flag=0x35c, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x17, y=0x0e, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(23, 17, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map284_npc4", ...)
		}
		-- maps[284].npcs[5] = {script=0x264ce, palette=0x1, flag=0x35c, vramAddr=0x4e, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x15, y=0x0c, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(21, 19, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map284_npc5", ...)
		}
		-- maps[284].npcs[6] = {script=0x264d2, palette=0x0, flag=0x35c, vramAddr=0x52, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x13, y=0x0d, speed=0x3, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(19, 18, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map284_npc6", ...)
		}
		-- maps[284].npcs[7] = {script=0x264d6, palette=0x1, flag=0x35c, vramAddr=0x56, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x16, y=0x10, speed=0x2, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(22, 15, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map284_npc7", ...)
		}
		-- maps[284].npcs[8] = {script=0x264da, palette=0x1, flag=0x35c, vramAddr=0x5a, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x16, y=0x0c, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(22, 19, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map284_npc8", ...)
		}
		-- maps[284].npcs[9] = {script=0x264de, palette=0x1, flag=0x35c, vramAddr=0x5e, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x17, y=0x0c, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(23, 19, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc9", ...)
		}
		-- maps[284].npcs[10] = {script=0x264e2, palette=0x0, flag=0x356, vramAddr=0x62, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x08, y=0x15, speed=0x1, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(8, 10, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 854,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc10", ...)
		}
		-- maps[284].npcs[11] = {script=0x26526, palette=0x2, flag=0x356, vramAddr=0x26, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x10, y=0x14, speed=0x1, graphics=33, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(16, 11, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 854,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc11", ...)
		}
		-- maps[284].npcs[12] = {script=0x2650e, palette=0x1, flag=0x356, vramAddr=0x0e, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x08, y=0x0e, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(8, 17, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 854,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc12", ...)
		}
		-- maps[284].npcs[13] = {script=0x05eb3, palette=0x4, flag=0x356, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x08, speed=0x1, graphics=40, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(26, 23, -1),
			anim = anims[1+40],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 854,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc13", ...)
		}
		-- maps[284].npcs[14] = {script=0x264ca, palette=0x1, flag=0x35c, vramAddr=0x4a, hflip=true, masterNPC=0x04, masterOffset=0x3, isSlave=true, x=0x13, y=0x0f, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(19, 16, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc14", ...)
		}
		-- maps[284].npcs[15] = {script=0x26551, palette=0x1, flag=0x35c, vramAddr=0x51, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x15, y=0x10, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(21, 15, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 860,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc15", ...)
		}
		-- maps[284].npcs[16] = {script=0x26555, palette=0x1, flag=0x35d, vramAddr=0x55, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x15, y=0x0f, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(21, 16, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 861,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc16", ...)
		}
		-- maps[284].npcs[17] = {script=0x23f12, palette=0x4, flag=0x37c, vramAddr=0x12, masterNPC=0x1f, masterOffset=0x1, isSlave=true, x=0x17, y=0x09, speed=0x1, graphics=40, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(23, 22, -1),
			anim = anims[1+40],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 892,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc17", ...)
		}
		-- maps[284].npcs[18] = {script=0x05eb3, palette=0x4, flag=0x357, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x08, speed=0x1, graphics=102, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(23, 23, -1),
			anim = anims[1+102],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 855,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map284_npc18", ...)
		}
		-- maps[284].npcs[19] = {script=0x2656b, palette=0x3, flag=0x39a, vramAddr=0x6b, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x1d, y=0x06, speed=0x0, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(29, 25, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 922,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map284_npc19", ...)
		}
		-- maps[284].npcs[20] = {script=0x26563, palette=0x3, flag=0x39a, vramAddr=0x63, masterNPC=0x05, masterOffset=0x3, isSlave=true, x=0x07, y=0x18, speed=0x3, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(7, 7, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 922,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map284_npc20", ...)
		}

		-- maps[284].treasures[0] = {pos={x=28, y=20}, flag=244, item="Remedy"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(28, 11, -1),
			treasureFlagIndex = 244,
			items = {items['Remedy']},
		})

		-- maps[284].treasures[1] = {pos={x=2, y=26}, flag=245, item="Revivify"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(2, 5, -1),
			treasureFlagIndex = 245,
			items = {items['Revivify']},
		})

		-- maps[284].doors[0] = {pos={x=26, y=11}, mapIndex=196, destFacingDir=0, unknown_3_6=0, dest={x=60, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 196,
				pos = {60, 61},
				dir = 0,
			},
		})

		-- maps[284].doors[1] = {pos={x=13, y=21}, mapIndex=288, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 288,
				pos = {44, 52},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[284].doors[2] = {pos={x=18, y=9}, mapIndex=289, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=54, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 289,
				pos = {54, 22},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[284].doors[3] = {pos={x=6, y=12}, mapIndex=290, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 290,
				pos = {44, 13},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[284].bigdoors[0] = {pos={x=4, y=31}, length=0x0a, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=66, y=228}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 0, 0),
			size = vec3(11, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {66, 228},
				dir = 2,
			},
		})

		-- maps[284].bigdoors[1] = {pos={x=32, y=16}, length=0x01, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=67, y=226}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 14, 0),
			size = vec3(1, 2, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {67, 226},
				dir = 1,
			},
		})
	end,
}
