-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 225
return {
	name = "generated maps #225",
	originalName = nil,
	originalIndex = 225,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa00 >> 8),
	paletteOffset = 0xa00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 77,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[225].npcs[0] = {script=0x09586, palette=0x3, flag=0x000, vramAddr=0x06, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x35, y=0x33, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(53, 12, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc0", ...)
		}
		-- maps[225].npcs[1] = {script=0x09594, palette=0x3, flag=0x000, vramAddr=0x14, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x3b, y=0x20, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(59, 31, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc1", ...)
		}
		-- maps[225].npcs[2] = {script=0x09598, palette=0x3, flag=0x000, vramAddr=0x18, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x36, y=0x1f, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(54, 32, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc2", ...)
		}
		-- maps[225].npcs[3] = {script=0x0959c, palette=0x3, flag=0x000, vramAddr=0x1c, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x35, y=0x1a, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(53, 37, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc3", ...)
		}
		-- maps[225].npcs[4] = {script=0x095a0, palette=0x3, flag=0x000, vramAddr=0x20, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x35, y=0x14, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(53, 43, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc4", ...)
		}
		-- maps[225].npcs[5] = {script=0x095a4, palette=0x3, flag=0x000, vramAddr=0x24, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x34, y=0x0f, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(52, 48, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc5", ...)
		}
		-- maps[225].npcs[6] = {script=0x095a8, palette=0x3, flag=0x000, vramAddr=0x28, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x36, y=0x0e, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(54, 49, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc6", ...)
		}
		-- maps[225].npcs[7] = {script=0x095ac, palette=0x3, flag=0x000, vramAddr=0x2c, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x32, y=0x0b, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(50, 52, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc7", ...)
		}
		-- maps[225].npcs[8] = {script=0x095b0, palette=0x0, flag=0x000, vramAddr=0x30, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x30, y=0x0f, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(48, 48, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map225_npc8", ...)
		}
		-- maps[225].npcs[9] = {script=0x09582, palette=0x3, flag=0x000, vramAddr=0x02, hflip=true, masterNPC=0x15, masterOffset=0x4, x=0x6a, y=0x13, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(106, 44, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map225_npc9", ...)
		}
		-- maps[225].npcs[10] = {script=0x0957a, palette=0x3, flag=0x000, vramAddr=0x7a, masterNPC=0x15, masterOffset=0x4, x=0x0b, y=0x26, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(11, 25, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc10", ...)
		}
		-- maps[225].npcs[11] = {script=0x09576, palette=0x3, flag=0x000, vramAddr=0x76, masterNPC=0x15, masterOffset=0x4, x=0x7b, y=0x31, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(123, 14, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map225_npc11", ...)
		}

		-- maps[225].treasures[0] = {pos={x=111, y=52}, flag=73, item="🏹Chain Saw"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(111, 11, -1),
			treasureFlagIndex = 73,
			items = {items['🏹Chain Saw']},
		})

		-- maps[225].treasures[1] = {pos={x=66, y=50}, flag=74, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(66, 13, -1),
			treasureFlagIndex = 74,
			items = {items['Tincture']},
		})

		-- maps[225].treasures[2] = {pos={x=83, y=53}, flag=72, item="Tonic"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(83, 10, -1),
			treasureFlagIndex = 72,
			items = {items['Tonic']},
		})

		-- maps[225].treasures[3] = {pos={x=11, y=59}, flag=75, item="💍Thief Glove"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(11, 4, -1),
			treasureFlagIndex = 75,
			items = {items['💍Thief Glove']},
		})

		-- maps[225].treasures[4] = {pos={x=35, y=11}, flag=76, item="🐾Fire Knuckle"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(35, 52, -1),
			treasureFlagIndex = 76,
			items = {items['🐾Fire Knuckle']},
		})

		-- maps[225].treasures[5] = {pos={x=104, y=9}, flag=239, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(104, 54, -1),
			treasureFlagIndex = 239,
			items = {items['Tincture']},
		})

		-- maps[225].treasures[6] = {pos={x=105, y=9}, flag=240, item="Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(105, 54, -1),
			treasureFlagIndex = 240,
			items = {items['Potion']},
		})

		-- maps[225].touchTriggers[0] = {pos={x=125, y=46}, script={lo=38143, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(125, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map225_touch0", ...),
		})

		-- maps[225].touchTriggers[1] = {pos={x=98, y=59}, script={lo=38589, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(98, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map225_touch1", ...),
		})

		-- maps[225].touchTriggers[2] = {pos={x=103, y=55}, script={lo=38682, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(103, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map225_touch2", ...),
		})

		-- maps[225].doors[0] = {pos={x=12, y=44}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=44, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {44, 49},
				dir = 2,
			},
		})

		-- maps[225].doors[1] = {pos={x=11, y=17}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=44, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {44, 42},
				dir = 2,
			},
		})

		-- maps[225].doors[2] = {pos={x=21, y=15}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=49, y=39}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {49, 39},
				dir = 2,
			},
		})

		-- maps[225].doors[3] = {pos={x=52, y=57}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=38, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {38, 58},
				dir = 2,
			},
		})

		-- maps[225].doors[4] = {pos={x=47, y=47}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=35, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {35, 54},
				dir = 2,
			},
		})

		-- maps[225].doors[5] = {pos={x=59, y=35}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=34, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(59, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {34, 51},
				dir = 2,
			},
		})

		-- maps[225].doors[6] = {pos={x=46, y=9}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=30, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {30, 43},
				dir = 2,
			},
		})

		-- maps[225].doors[7] = {pos={x=118, y=27}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=15, y=40}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(118, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {15, 40},
				dir = 2,
			},
		})

		-- maps[225].doors[8] = {pos={x=104, y=27}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=12, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(104, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {12, 37},
				dir = 2,
			},
		})

		-- maps[225].doors[9] = {pos={x=83, y=62}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=23, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(83, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {23, 18},
				dir = 2,
			},
		})

		-- maps[225].doors[10] = {pos={x=124, y=56}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=13, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(124, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {13, 22},
				dir = 2,
			},
		})

		-- maps[225].doors[11] = {pos={x=98, y=62}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=42, y=29}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(98, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {42, 29},
				dir = 2,
			},
		})

		-- maps[225].doors[12] = {pos={x=110, y=55}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=43, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(110, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {43, 25},
				dir = 2,
			},
		})

		-- maps[225].doors[13] = {pos={x=66, y=57}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=54, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(66, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {54, 36},
				dir = 2,
			},
		})

		-- maps[225].doors[14] = {pos={x=11, y=62}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=35, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {35, 34},
				dir = 2,
			},
		})

		-- maps[225].doors[15] = {pos={x=30, y=62}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=31, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {31, 31},
				dir = 2,
			},
		})

		-- maps[225].doors[16] = {pos={x=30, y=34}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=30, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {30, 22},
				dir = 2,
			},
		})

		-- maps[225].doors[17] = {pos={x=35, y=14}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=35, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {35, 16},
				dir = 2,
			},
		})

		-- maps[225].doors[18] = {pos={x=11, y=62}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=35, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {35, 34},
				dir = 2,
			},
		})

		-- maps[225].doors[19] = {pos={x=30, y=62}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=31, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {31, 31},
				dir = 2,
			},
		})

		-- maps[225].doors[20] = {pos={x=30, y=34}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=30, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {30, 22},
				dir = 2,
			},
		})

		-- maps[225].doors[21] = {pos={x=35, y=14}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=35, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {35, 16},
				dir = 2,
			},
		})
	end,
}
