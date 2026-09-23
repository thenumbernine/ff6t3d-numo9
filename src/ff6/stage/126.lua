-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 126
return {
	name = "generated maps #126",
	originalName = nil,
	originalIndex = 126,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	randomBattleIndex = 181,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[126].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x09, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 54, -1),
			anim = anims[1+94],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc0", ...)
		}
		-- maps[126].npcs[1] = {script=0x05eb3, palette=0x7, flag=0x247, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, y=0x07, speed=0x0, graphics=37, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(9, 56, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 583,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc1", ...)
		}
		-- maps[126].npcs[2] = {script=0x05eb3, palette=0x7, flag=0x247, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x07, speed=0x0, graphics=38, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(7, 56, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 583,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc2", ...)
		}
		-- maps[126].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x248, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x08, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(8, 55, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 584,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map126_npc3", ...)
		}
		-- maps[126].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1e, y=0x1f, speed=0x0, graphics=2, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(30, 32, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc4", ...)
		}
		-- maps[126].npcs[5] = {script=0x05eb3, palette=0x7, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x1e, speed=0x0, graphics=37, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(32, 33, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc5", ...)
		}
		-- maps[126].npcs[6] = {script=0x05eb3, palette=0x7, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x1f, speed=0x0, graphics=38, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(34, 32, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc6", ...)
		}
		-- maps[126].npcs[7] = {script=0x05eb3, palette=0x4, flag=0x248, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x06, speed=0x0, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(24, 57, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 584,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc7", ...)
		}
		-- maps[126].npcs[8] = {script=0x05eb3, palette=0x7, flag=0x248, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x05, speed=0x0, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(25, 58, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 584,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc8", ...)
		}
		-- maps[126].npcs[9] = {script=0x05eb3, palette=0x7, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x09, speed=0x0, graphics=37, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(24, 54, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc9", ...)
		}
		-- maps[126].npcs[10] = {script=0x05eb3, palette=0x7, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x09, speed=0x0, graphics=38, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(26, 54, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map126_npc10", ...)
		}
		-- maps[126].npcs[11] = {script=0x00f80, palette=0x4, flag=0x246, vramAddr=0x00, hflip=true, masterNPC=0x0f, masterOffset=0x0, x=0x19, showRider_or_specialGraphics=true, y=0x09, speed=0x2, graphics=138, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(25, 54, -1),
			anim = anims[1+138],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map126_npc11", ...)
		}
		-- maps[126].npcs[12] = {script=0x05eb3, palette=0x6, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x09, speed=0x1, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(24, 54, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map126_npc12", ...)
		}
		-- maps[126].npcs[13] = {script=0x05eb3, palette=0x6, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x09, speed=0x1, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(26, 54, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map126_npc13", ...)
		}
		-- maps[126].npcs[14] = {script=0x05eb3, palette=0x6, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x04, speed=0x1, graphics=105, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(25, 59, -1),
			anim = anims[1+105],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map126_npc14", ...)
		}
		-- maps[126].npcs[15] = {script=0x05eb3, palette=0x2, flag=0x249, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x05, speed=0x1, graphics=91, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(25, 58, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 585,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map126_npc15", ...)
		}

		-- maps[126].treasures[0] = {pos={x=52, y=47}, flag=51, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(52, 16, -1),
			treasureFlagIndex = 51,
			items = {items['Elixir']},
		})

		-- maps[126].treasures[1] = {pos={x=55, y=5}, flag=52, item="Remedy"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(55, 58, -1),
			treasureFlagIndex = 52,
			items = {items['Remedy']},
		})

		-- maps[126].treasures[2] = {pos={x=28, y=49}, flag=53, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(28, 14, -1),
			treasureFlagIndex = 53,
			items = {items['Fenix Down']},
		})

		-- maps[126].treasures[3] = {pos={x=31, y=50}, flag=54, item="💍Beads"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(31, 13, -1),
			treasureFlagIndex = 54,
			items = {items['💍Beads']},
		})

		-- maps[126].treasures[4] = {pos={x=33, y=34}, flag=96, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(33, 29, -1),
			treasureFlagIndex = 96,
			items = {items['X-Potion']},
		})

		-- maps[126].treasures[5] = {pos={x=56, y=47}, flag=179, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(56, 16, -1),
			treasureFlagIndex = 179,
			items = {items['Ether']},
		})

		-- maps[126].touchTriggers[0] = {pos={x=8, y=8}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch0", ...),
		})

		-- maps[126].touchTriggers[1] = {pos={x=28, y=36}, script={lo=38595, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch1", ...),
		})

		-- maps[126].touchTriggers[2] = {pos={x=25, y=11}, script={lo=38870, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch2", ...),
		})

		-- maps[126].touchTriggers[3] = {pos={x=27, y=11}, script={lo=38826, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch3", ...),
		})

		-- maps[126].touchTriggers[4] = {pos={x=26, y=11}, script={lo=38833, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch4", ...),
		})

		-- maps[126].touchTriggers[5] = {pos={x=24, y=11}, script={lo=38840, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch5", ...),
		})

		-- maps[126].touchTriggers[6] = {pos={x=23, y=11}, script={lo=38847, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch6", ...),
		})

		-- maps[126].touchTriggers[7] = {pos={x=22, y=10}, script={lo=38854, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch7", ...),
		})

		-- maps[126].touchTriggers[8] = {pos={x=28, y=10}, script={lo=38862, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map126_touch8", ...),
		})

		-- maps[126].doors[0] = {pos={x=51, y=31}, mapIndex=125, destFacingDir=2, unknown_3_6=0, dest={x=28, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(51, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 125,
				pos = {28, 14},
				dir = 2,
			},
		})

		-- maps[126].doors[1] = {pos={x=10, y=50}, mapIndex=125, destFacingDir=2, unknown_3_6=0, dest={x=28, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 125,
				pos = {28, 33},
				dir = 2,
			},
		})

		-- maps[126].doors[2] = {pos={x=18, y=39}, mapIndex=125, destFacingDir=2, unknown_3_6=0, dest={x=37, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 125,
				pos = {37, 13},
				dir = 2,
			},
		})

		-- maps[126].doors[3] = {pos={x=28, y=55}, mapIndex=125, destFacingDir=2, unknown_3_6=0, dest={x=50, y=39}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 125,
				pos = {50, 39},
				dir = 2,
			},
		})

		-- maps[126].doors[4] = {pos={x=4, y=14}, mapIndex=126, destFacingDir=2, unknown_3_6=0, dest={x=42, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {42, 9},
				dir = 2,
			},
		})

		-- maps[126].doors[5] = {pos={x=42, y=7}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=4, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {4, 13},
				dir = 0,
			},
		})

		-- maps[126].doors[6] = {pos={x=10, y=34}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=25, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {25, 17},
				dir = 0,
			},
		})

		-- maps[126].doors[7] = {pos={x=40, y=7}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=56, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {56, 53},
				dir = 0,
			},
		})

		-- maps[126].doors[8] = {pos={x=56, y=54}, mapIndex=126, destFacingDir=2, unknown_3_6=0, dest={x=40, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {40, 9},
				dir = 2,
			},
		})

		-- maps[126].doors[9] = {pos={x=40, y=12}, mapIndex=126, destFacingDir=2, unknown_3_6=0, dest={x=5, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {5, 45},
				dir = 2,
			},
		})

		-- maps[126].doors[10] = {pos={x=5, y=43}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=40, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {40, 11},
				dir = 0,
			},
		})

		-- maps[126].doors[11] = {pos={x=49, y=12}, mapIndex=126, destFacingDir=2, unknown_3_6=0, dest={x=15, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {15, 45},
				dir = 2,
			},
		})

		-- maps[126].doors[12] = {pos={x=15, y=43}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=49, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {49, 11},
				dir = 0,
			},
		})

		-- maps[126].doors[13] = {pos={x=6, y=24}, mapIndex=126, destFacingDir=1, unknown_3_6=0, dest={x=49, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {49, 27},
				dir = 1,
			},
		})

		-- maps[126].doors[14] = {pos={x=48, y=28}, mapIndex=126, destFacingDir=3, unknown_3_6=0, dest={x=5, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {5, 25},
				dir = 3,
			},
		})

		-- maps[126].doors[15] = {pos={x=16, y=32}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=28, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {28, 36},
				dir = 0,
			},
		})

		-- maps[126].doors[16] = {pos={x=28, y=37}, mapIndex=126, destFacingDir=2, unknown_3_6=0, dest={x=16, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {16, 34},
				dir = 2,
			},
		})

		-- maps[126].doors[17] = {pos={x=25, y=18}, mapIndex=126, destFacingDir=2, unknown_3_6=0, dest={x=10, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {10, 36},
				dir = 2,
			},
		})
	end,
}
