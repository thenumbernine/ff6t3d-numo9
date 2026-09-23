-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 406 - BASEMENT 1
return {
	name = "generated maps #406",
	originalName = "BASEMENT 1",
	originalIndex = 406,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	randomBattleIndex = 144,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[406].npcs[0] = {script=0x05eb3, palette=0x2, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x34, y=0x2a, speed=0x2, graphics=34, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(52, 21, -1),
			anim = anims[1+34],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc0", ...)
		}
		-- maps[406].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x34, y=0x2d, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(52, 18, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc1", ...)
		}
		-- maps[406].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x33, y=0x2e, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(51, 17, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc2", ...)
		}
		-- maps[406].npcs[3] = {script=0x00080, palette=0x6, flag=0x396, vramAddr=0x00, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x21, showRider_or_specialGraphics=true, y=0x0a, speed=0x3, graphics=154, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(33, 53, -1),
			anim = anims[1+154],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 918,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map406_npc3", ...)
		}
		-- maps[406].npcs[4] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x0e, speed=0x2, graphics=70, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(33, 49, -1),
			anim = anims[1+70],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc4", ...)
		}
		-- maps[406].npcs[5] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x0e, speed=0x2, graphics=85, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(33, 49, -1),
			anim = anims[1+85],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc5", ...)
		}
		-- maps[406].npcs[6] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x0e, speed=0x2, graphics=70, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(34, 49, -1),
			anim = anims[1+70],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc6", ...)
		}
		-- maps[406].npcs[7] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x0e, speed=0x2, graphics=85, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(34, 49, -1),
			anim = anims[1+85],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc7", ...)
		}
		-- maps[406].npcs[8] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x0f, speed=0x2, graphics=70, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(33, 48, -1),
			anim = anims[1+70],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc8", ...)
		}
		-- maps[406].npcs[9] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x0f, speed=0x2, graphics=85, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(33, 48, -1),
			anim = anims[1+85],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc9", ...)
		}
		-- maps[406].npcs[10] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x10, speed=0x2, graphics=70, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(33, 47, -1),
			anim = anims[1+70],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc10", ...)
		}
		-- maps[406].npcs[11] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x10, speed=0x2, graphics=85, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(33, 47, -1),
			anim = anims[1+85],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc11", ...)
		}
		-- maps[406].npcs[12] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x10, speed=0x2, graphics=70, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(34, 47, -1),
			anim = anims[1+70],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc12", ...)
		}
		-- maps[406].npcs[13] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x10, speed=0x2, graphics=85, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(34, 47, -1),
			anim = anims[1+85],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc13", ...)
		}
		-- maps[406].npcs[14] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x11, speed=0x2, graphics=70, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(34, 46, -1),
			anim = anims[1+70],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc14", ...)
		}
		-- maps[406].npcs[15] = {script=0x05eb3, palette=0x4, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x11, speed=0x2, graphics=85, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(34, 46, -1),
			anim = anims[1+85],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc15", ...)
		}
		-- maps[406].npcs[16] = {script=0x05eb3, palette=0x0, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x16, speed=0x2, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(33, 41, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map406_npc16", ...)
		}
		-- maps[406].npcs[17] = {script=0x21ea5, palette=0x0, flag=0x396, vramAddr=0x25, hflip=true, masterNPC=0x1e, masterOffset=0x0, isSlave=true, x=0x21, y=0x0b, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(33, 52, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 918,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map406_npc17", ...)
		}
		-- maps[406].npcs[18] = {script=0x21ea5, palette=0x0, flag=0x396, vramAddr=0x25, hflip=true, masterNPC=0x1e, masterOffset=0x0, isSlave=true, x=0x22, y=0x0b, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(34, 52, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 918,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map406_npc18", ...)
		}

		-- maps[406].treasures[0] = {pos={x=53, y=23}, flag=202, item="💍Blizzard Orb"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(53, 40, -1),
			treasureFlagIndex = 202,
			items = {items['💍Blizzard Orb']},
		})

		-- maps[406].treasures[1] = {pos={x=55, y=23}, flag=203, item="💍Gold Hairpin"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(55, 40, -1),
			treasureFlagIndex = 203,
			items = {items['💍Gold Hairpin']},
		})

		-- maps[406].treasures[2] = {pos={x=10, y=17}, flag=205, monsterBattle="#292:KatanaSoul"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(10, 46, -1),
			treasureFlagIndex = 205,
			eventBattleOptionsIndex = 95,
		})

		-- maps[406].treasures[3] = {pos={x=59, y=6}, flag=206, item="🪄Punisher"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(59, 57, -1),
			treasureFlagIndex = 206,
			items = {items['🪄Punisher']},
		})

		-- maps[406].touchTriggers[0] = {pos={x=34, y=14}, script={lo=8075, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map406_touch0", ...),
		})

		-- maps[406].doors[0] = {pos={x=8, y=22}, mapIndex=407, destFacingDir=2, unknown_3_6=0, dest={x=9, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 407,
				pos = {9, 11},
				dir = 2,
			},
		})

		-- maps[406].doors[1] = {pos={x=10, y=22}, mapIndex=407, destFacingDir=2, unknown_3_6=0, dest={x=11, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 407,
				pos = {11, 11},
				dir = 2,
			},
		})

		-- maps[406].doors[2] = {pos={x=55, y=12}, mapIndex=407, destFacingDir=2, unknown_3_6=0, dest={x=19, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 407,
				pos = {19, 13},
				dir = 2,
			},
		})

		-- maps[406].doors[3] = {pos={x=15, y=14}, mapIndex=406, destFacingDir=2, unknown_3_6=0, dest={x=24, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {24, 13},
				dir = 2,
			},
		})

		-- maps[406].doors[4] = {pos={x=54, y=28}, mapIndex=406, destFacingDir=2, unknown_3_6=0, dest={x=38, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {38, 9},
				dir = 2,
			},
		})

		-- maps[406].doors[5] = {pos={x=45, y=56}, mapIndex=406, destFacingDir=3, unknown_3_6=0, dest={x=35, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {35, 51},
				dir = 3,
			},
		})

		-- maps[406].doors[6] = {pos={x=42, y=20}, mapIndex=408, destFacingDir=2, unknown_3_6=0, dest={x=25, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 408,
				pos = {25, 42},
				dir = 2,
			},
		})

		-- maps[406].doors[7] = {pos={x=38, y=7}, mapIndex=406, destFacingDir=0, unknown_3_6=0, dest={x=54, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {54, 27},
				dir = 0,
			},
		})

		-- maps[406].doors[8] = {pos={x=24, y=12}, mapIndex=406, destFacingDir=0, unknown_3_6=0, dest={x=15, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {15, 13},
				dir = 0,
			},
		})

		-- maps[406].bigdoors[0] = {pos={x=9, y=47}, length=0x02, mapIndex=0x197, destFacingDir=0x2, unknown_3_6=0x0, dest={x=15, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 16, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 407,
				pos = {15, 12},
				dir = 2,
			},
		})

		-- maps[406].bigdoors[1] = {pos={x=9, y=31}, length=0x02, mapIndex=0x196, destFacingDir=0x0, unknown_3_6=0x0, dest={x=33, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 32, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {33, 30},
				dir = 0,
			},
		})

		-- maps[406].bigdoors[2] = {pos={x=33, y=31}, length=0x01, mapIndex=0x196, destFacingDir=0x2, unknown_3_6=0x0, dest={x=10, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 32, 0),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {10, 32},
				dir = 2,
			},
		})
	end,
}
