-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 74 - SOUTH FIGARO
return {
	name = "generated maps #74",
	originalName = "SOUTH FIGARO",
	originalIndex = 74,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1480 >> 8),
	paletteOffset = 0x1480 & 0xff,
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
		-- maps[74].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x15, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(29, 42, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			vehicleHideRider = true,
			onAct = |...| npcAct("map74_npc0", ...)
		}
		-- maps[74].npcs[1] = {script=0x0802e, palette=0x3, flag=0x07a, vramAddr=0x2e, masterNPC=0x00, masterOffset=0x4, x=0x1d, y=0x16, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(29, 41, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 122,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map74_npc1", ...)
		}
		-- maps[74].npcs[2] = {script=0x08032, palette=0x3, flag=0x07a, vramAddr=0x32, masterNPC=0x00, masterOffset=0x4, x=0x1a, y=0x18, speed=0x0, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(26, 39, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 122,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map74_npc2", ...)
		}
		-- maps[74].npcs[3] = {script=0x0803a, palette=0x1, flag=0x000, vramAddr=0x3a, masterNPC=0x00, masterOffset=0x4, x=0x14, y=0x15, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(20, 42, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map74_npc3", ...)
		}
		-- maps[74].npcs[4] = {script=0x0803a, palette=0x1, flag=0x000, vramAddr=0x3a, masterNPC=0x00, masterOffset=0x4, x=0x14, y=0x14, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(20, 43, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map74_npc4", ...)
		}
		-- maps[74].npcs[5] = {script=0x0803e, palette=0x1, flag=0x000, vramAddr=0x3e, masterNPC=0x00, masterOffset=0x4, x=0x12, y=0x18, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(18, 39, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map74_npc5", ...)
		}
		-- maps[74].npcs[6] = {script=0x08042, palette=0x1, flag=0x07b, vramAddr=0x42, masterNPC=0x00, masterOffset=0x4, x=0x33, y=0x0f, speed=0x3, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(51, 48, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 123,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map74_npc6", ...)
		}
		-- maps[74].npcs[7] = {script=0x08053, palette=0x0, flag=0x07c, vramAddr=0x53, masterNPC=0x00, masterOffset=0x4, x=0x34, y=0x0f, speed=0x2, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(52, 48, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 124,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map74_npc7", ...)
		}
		-- maps[74].npcs[8] = {script=0x0806b, palette=0x1, flag=0x000, vramAddr=0x6b, masterNPC=0x00, masterOffset=0x4, x=0x1f, y=0x1a, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(31, 37, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map74_npc8", ...)
		}
		-- maps[74].npcs[9] = {script=0x0806f, palette=0x0, flag=0x000, vramAddr=0x6f, masterNPC=0x00, masterOffset=0x4, x=0x1d, y=0x1f, speed=0x2, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(29, 32, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map74_npc9", ...)
		}
		-- maps[74].npcs[10] = {script=0x08073, palette=0x3, flag=0x000, vramAddr=0x73, masterNPC=0x00, masterOffset=0x4, x=0x1f, y=0x2d, speed=0x0, graphics=36, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x1, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(31, 18, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map74_npc10", ...)
		}
		-- maps[74].npcs[11] = {script=0x08077, palette=0x0, flag=0x000, vramAddr=0x77, masterNPC=0x00, masterOffset=0x4, x=0x16, y=0x30, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(22, 15, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map74_npc11", ...)
		}

		-- maps[74].treasures[0] = {pos={x=22, y=18}, flag=20, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(22, 45, -1),
			treasureFlagIndex = 20,
			items = {items['Fenix Down']},
		})

		-- maps[74].treasures[1] = {pos={x=32, y=16}, flag=21, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(32, 47, -1),
			treasureFlagIndex = 21,
			items = {items['X-Potion']},
		})

		-- maps[74].treasures[2] = {pos={x=15, y=45}, flag=22, item="Tent"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(15, 18, -1),
			treasureFlagIndex = 22,
			items = {items['Tent']},
		})

		-- maps[74].treasures[3] = {pos={x=15, y=47}, flag=23, item="Remedy"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(15, 16, -1),
			treasureFlagIndex = 23,
			items = {items['Remedy']},
		})

		-- maps[74].treasures[4] = {pos={x=6, y=31}, flag=24, item="Revivify"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(6, 32, -1),
			treasureFlagIndex = 24,
			items = {items['Revivify']},
		})

		-- maps[74].treasures[5] = {pos={x=14, y=28}, flag=25, item="Tent"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(14, 35, -1),
			treasureFlagIndex = 25,
			items = {items['Tent']},
		})

		-- maps[74].treasures[6] = {pos={x=2, y=43}, flag=230, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(2, 20, -1),
			treasureFlagIndex = 230,
			items = {items['Elixir']},
		})

		-- maps[74].treasures[7] = {pos={x=11, y=23}, flag=231, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(11, 40, -1),
			treasureFlagIndex = 231,
			items = {items['Fenix Down']},
		})

		-- maps[74].doors[0] = {pos={x=15, y=18}, mapIndex=81, destFacingDir=0, unknown_3_6=0, dest={x=4, y=16}}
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

		-- maps[74].doors[1] = {pos={x=23, y=15}, mapIndex=81, destFacingDir=0, unknown_3_6=0, dest={x=16, y=15}}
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

		-- maps[74].doors[2] = {pos={x=22, y=14}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=8, y=27}}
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

		-- maps[74].doors[3] = {pos={x=48, y=37}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=52, y=29}}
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

		-- maps[74].doors[4] = {pos={x=34, y=35}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=4, y=6}}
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

		-- maps[74].doors[5] = {pos={x=37, y=40}, mapIndex=86, destFacingDir=0, unknown_3_6=0, dest={x=36, y=22}}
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

		-- maps[74].doors[6] = {pos={x=15, y=37}, mapIndex=76, destFacingDir=0, unknown_3_6=0, dest={x=52, y=14}}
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

		-- maps[74].doors[7] = {pos={x=22, y=42}, mapIndex=78, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=26, y=52}}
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

		-- maps[74].doors[8] = {pos={x=29, y=17}, mapIndex=77, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=103, y=16}}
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

		-- maps[74].doors[9] = {pos={x=35, y=17}, mapIndex=77, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=114, y=16}}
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

		-- maps[74].doors[10] = {pos={x=44, y=30}, mapIndex=85, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=104, y=57}}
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

		-- maps[74].doors[11] = {pos={x=46, y=39}, mapIndex=86, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=49, y=54}}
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

		-- maps[74].bigdoors[0] = {pos={x=0, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=84, y=112}}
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

		-- maps[74].bigdoors[1] = {pos={x=56, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=87, y=112}}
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

		-- maps[74].bigdoors[2] = {pos={x=0, y=1}, length=0x3f, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=85, y=111}}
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

		-- maps[74].bigdoors[3] = {pos={x=18, y=55}, length=0x02, mapIndex=0x05b, destFacingDir=0x2, unknown_3_6=0x0, dest={x=9, y=2}}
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

		-- maps[74].bigdoors[4] = {pos={x=8, y=32}, length=0x02, mapIndex=0x050, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=88, y=46}}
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
