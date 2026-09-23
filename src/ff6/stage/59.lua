-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 59
return {
	name = "generated maps #59",
	originalName = nil,
	originalIndex = 59,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[59].npcs[0] = {script=0x06786, palette=0x2, flag=0x00e, vramAddr=0x06, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x19, y=0x0f, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(25, 48, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 14,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map59_npc0", ...)
		}
		-- maps[59].npcs[1] = {script=0x06794, palette=0x2, flag=0x00e, vramAddr=0x14, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x1d, y=0x0f, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(29, 48, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 14,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map59_npc1", ...)
		}
		-- maps[59].npcs[2] = {script=0x067e6, palette=0x2, flag=0x016, vramAddr=0x66, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x1c, y=0x14, speed=0x1, graphics=34, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(28, 43, -1),
			anim = anims[1+34],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 22,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map59_npc2", ...)
		}
		-- maps[59].npcs[3] = {script=0x0700e, palette=0x1, flag=0x013, vramAddr=0x0e, masterNPC=0x10, masterOffset=0x3, x=0x52, y=0x2d, speed=0x2, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(82, 18, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 19,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map59_npc3", ...)
		}
		-- maps[59].npcs[4] = {script=0x06c12, palette=0x0, flag=0x00f, vramAddr=0x12, masterNPC=0x0c, masterOffset=0x3, x=0x32, y=0x2f, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(50, 16, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 15,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map59_npc4", ...)
		}
		-- maps[59].npcs[5] = {script=0x06c20, palette=0x0, flag=0x010, vramAddr=0x20, masterNPC=0x0c, masterOffset=0x3, x=0x34, y=0x2e, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(52, 17, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 16,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map59_npc5", ...)
		}
		-- maps[59].npcs[6] = {script=0x0679e, palette=0x2, flag=0x002, vramAddr=0x1e, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x43, y=0x2c, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(67, 19, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 2,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map59_npc6", ...)
		}
		-- maps[59].npcs[7] = {script=0x0679e, palette=0x2, flag=0x002, vramAddr=0x1e, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x4f, y=0x0c, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(79, 51, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 2,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map59_npc7", ...)
		}
		-- maps[59].npcs[8] = {script=0x067a2, palette=0x1, flag=0x000, vramAddr=0x22, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x0a, y=0x0d, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(10, 50, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map59_npc8", ...)
		}
		-- maps[59].npcs[9] = {script=0x067c0, palette=0x1, flag=0x000, vramAddr=0x40, hflip=true, masterNPC=0x07, masterOffset=0x3, x=0x2c, y=0x0f, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(44, 48, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map59_npc9", ...)
		}
		-- maps[59].npcs[10] = {script=0x06a28, palette=0x2, flag=0x082, vramAddr=0x28, masterNPC=0x0a, masterOffset=0x3, x=0x0c, y=0x31, speed=0x2, graphics=82, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(12, 14, -1),
			anim = anims[1+82],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 130,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map59_npc10", ...)
		}
		-- maps[59].npcs[11] = {script=0x05eb3, palette=0x1, flag=0x097, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x2a, speed=0x1, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(12, 21, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 151,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map59_npc11", ...)
		}
		-- maps[59].npcs[12] = {script=0x05eb3, palette=0x1, flag=0x097, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x32, speed=0x1, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(12, 13, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 151,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map59_npc12", ...)
		}

		-- maps[59].treasures[0] = {pos={x=43, y=12}, flag=14, item="Tonic"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(43, 51, -1),
			treasureFlagIndex = 14,
			items = {items['Tonic']},
		})

		-- maps[59].treasures[1] = {pos={x=44, y=12}, flag=15, item="Antidote"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(44, 51, -1),
			treasureFlagIndex = 15,
			items = {items['Antidote']},
		})

		-- maps[59].treasures[2] = {pos={x=11, y=12}, flag=16, item="Soft"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(11, 51, -1),
			treasureFlagIndex = 16,
			items = {items['Soft']},
		})

		-- maps[59].treasures[3] = {pos={x=120, y=11}, flag=17, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(120, 52, -1),
			treasureFlagIndex = 17,
			items = {items['Fenix Down']},
		})

		-- maps[59].touchTriggers[0] = {pos={x=47, y=52}, script={lo=29119, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map59_touch0", ...),
		})

		-- maps[59].doors[0] = {pos={x=12, y=41}, mapIndex=55, destFacingDir=0, unknown_3_6=0, dest={x=28, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {28, 31},
				dir = 0,
			},
		})

		-- maps[59].doors[1] = {pos={x=12, y=50}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=28, y=40}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {28, 40},
				dir = 2,
			},
		})

		-- maps[59].doors[2] = {pos={x=9, y=49}, mapIndex=61, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=10, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 61,
				pos = {10, 33},
				dir = 3,
				showDestName = true,
			},
		})

		-- maps[59].doors[3] = {pos={x=15, y=49}, mapIndex=61, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=28, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 61,
				pos = {28, 32},
				dir = 1,
				showDestName = true,
			},
		})

		-- maps[59].doors[4] = {pos={x=27, y=29}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=28, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {28, 15},
				dir = 2,
			},
		})

		-- maps[59].doors[5] = {pos={x=27, y=13}, mapIndex=58, destFacingDir=0, unknown_3_6=0, dest={x=102, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 58,
				pos = {102, 55},
				dir = 0,
			},
		})

		-- maps[59].doors[6] = {pos={x=23, y=9}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=120, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {120, 14},
				dir = 0,
			},
		})

		-- maps[59].doors[7] = {pos={x=31, y=9}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=126, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {126, 14},
				dir = 0,
			},
		})

		-- maps[59].doors[8] = {pos={x=22, y=21}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=10, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {10, 18},
				dir = 0,
			},
		})

		-- maps[59].doors[9] = {pos={x=32, y=21}, mapIndex=59, destFacingDir=0, unknown_3_6=0, dest={x=44, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {44, 18},
				dir = 0,
			},
		})

		-- maps[59].doors[10] = {pos={x=120, y=15}, mapIndex=59, destFacingDir=2, unknown_3_6=0, dest={x=23, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(120, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {23, 10},
				dir = 2,
			},
		})

		-- maps[59].doors[11] = {pos={x=126, y=15}, mapIndex=59, destFacingDir=2, unknown_3_6=0, dest={x=31, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(126, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {31, 10},
				dir = 2,
			},
		})

		-- maps[59].doors[12] = {pos={x=123, y=8}, mapIndex=55, destFacingDir=1, unknown_3_6=0, dest={x=29, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(123, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {29, 7},
				dir = 1,
			},
		})

		-- maps[59].doors[13] = {pos={x=85, y=42}, mapIndex=55, destFacingDir=1, unknown_3_6=0, dest={x=45, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(85, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {45, 19},
				dir = 1,
			},
		})

		-- maps[59].doors[14] = {pos={x=79, y=53}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=44, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {44, 28},
				dir = 2,
			},
		})

		-- maps[59].doors[15] = {pos={x=50, y=60}, mapIndex=59, destFacingDir=1, unknown_3_6=0, dest={x=65, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {65, 43},
				dir = 1,
			},
		})

		-- maps[59].doors[16] = {pos={x=47, y=61}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=23, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {23, 26},
				dir = 2,
			},
		})

		-- maps[59].doors[17] = {pos={x=10, y=19}, mapIndex=59, destFacingDir=2, unknown_3_6=0, dest={x=22, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {22, 23},
				dir = 2,
			},
		})

		-- maps[59].doors[18] = {pos={x=44, y=19}, mapIndex=59, destFacingDir=2, unknown_3_6=0, dest={x=32, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 44, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {32, 23},
				dir = 2,
			},
		})

		-- maps[59].doors[19] = {pos={x=64, y=42}, mapIndex=59, destFacingDir=3, unknown_3_6=0, dest={x=49, y=59}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(64, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 59,
				pos = {49, 59},
				dir = 3,
			},
		})

		-- maps[59].doors[20] = {pos={x=66, y=50}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=23, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(66, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {23, 33},
				dir = 2,
			},
		})

		-- maps[59].doors[21] = {pos={x=82, y=10}, mapIndex=60, destFacingDir=1, unknown_3_6=0, dest={x=97, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(82, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 60,
				pos = {97, 25},
				dir = 1,
			},
		})

		-- maps[59].doors[22] = {pos={x=80, y=18}, mapIndex=55, destFacingDir=2, unknown_3_6=0, dest={x=33, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(80, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 55,
				pos = {33, 33},
				dir = 2,
			},
		})
	end,
}
