-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 207 - OWZER'S HOUSE
return {
	name = "generated maps #207",
	originalName = "OWZER'S HOUSE",
	originalIndex = 207,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	randomBattleIndex = 157,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[207].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x192, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x51, y=0x31, speed=0x0, graphics=26, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(81, 14, -1),
			anim = anims[1+26],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 402,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc0", ...)
		}
		-- maps[207].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x193, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x51, y=0x33, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(81, 12, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 403,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc1", ...)
		}
		-- maps[207].npcs[2] = {script=0x05eb3, palette=0x0, flag=0x194, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x58, y=0x32, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(88, 13, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 404,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc2", ...)
		}
		-- maps[207].npcs[3] = {script=0x05eb3, palette=0x0, flag=0x195, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x5a, y=0x32, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(90, 13, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 405,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc3", ...)
		}
		-- maps[207].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x196, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x5c, y=0x32, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(92, 13, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 406,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc4", ...)
		}
		-- maps[207].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x57, y=0x29, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(87, 22, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map207_npc5", ...)
		}
		-- maps[207].npcs[6] = {script=0x14a4e, palette=0x7, flag=0x1ad, vramAddr=0x4e, masterNPC=0x0a, masterOffset=0x2, masterOffsetAxis=true, x=0x49, y=0x32, speed=0x0, graphics=84, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(73, 13, -1),
			anim = anims[1+84],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 429,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc6", ...)
		}
		-- maps[207].npcs[7] = {script=0x14a8e, palette=0x7, flag=0x1ae, vramAddr=0x0e, hflip=true, masterNPC=0x0a, masterOffset=0x2, masterOffsetAxis=true, x=0x4b, y=0x31, speed=0x0, graphics=84, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(75, 14, -1),
			anim = anims[1+84],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 430,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc7", ...)
		}
		-- maps[207].npcs[8] = {script=0x14acd, palette=0x7, flag=0x1af, vramAddr=0x4d, hflip=true, masterNPC=0x0a, masterOffset=0x2, masterOffsetAxis=true, x=0x4d, y=0x32, speed=0x0, graphics=84, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(77, 13, -1),
			anim = anims[1+84],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 431,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc8", ...)
		}
		-- maps[207].npcs[9] = {script=0x14b0c, palette=0x7, flag=0x1b0, vramAddr=0x0c, masterNPC=0x0b, masterOffset=0x2, masterOffsetAxis=true, x=0x4f, y=0x31, speed=0x0, graphics=84, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(79, 14, -1),
			anim = anims[1+84],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 432,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc9", ...)
		}
		-- maps[207].npcs[10] = {script=0x149f3, palette=0x3, flag=0x1b2, vramAddr=0x73, hflip=true, masterNPC=0x09, masterOffset=0x2, masterOffsetAxis=true, x=0x6b, y=0x33, speed=0x0, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(107, 12, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 434,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map207_npc10", ...)
		}

		-- maps[207].treasures[0] = {pos={x=92, y=58}, flag=213, item="🧥Moogle Suit"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(92, 5, -1),
			treasureFlagIndex = 213,
			items = {items['🧥Moogle Suit']},
		})

		-- maps[207].treasures[1] = {pos={x=90, y=47}, flag=258, item="💍Relic Ring"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(90, 16, -1),
			treasureFlagIndex = 258,
			items = {items['💍Relic Ring']},
		})

		-- maps[207].touchTriggers[0] = {pos={x=95, y=60}, script={lo=18786, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(95, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch0", ...),
		})

		-- maps[207].touchTriggers[1] = {pos={x=90, y=50}, script={lo=19334, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(90, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch1", ...),
		})

		-- maps[207].touchTriggers[2] = {pos={x=92, y=50}, script={lo=19334, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(92, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch2", ...),
		})

		-- maps[207].touchTriggers[3] = {pos={x=85, y=50}, script={lo=19381, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(85, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch3", ...),
		})

		-- maps[207].touchTriggers[4] = {pos={x=86, y=38}, script={lo=19434, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(86, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch4", ...),
		})

		-- maps[207].touchTriggers[5] = {pos={x=87, y=41}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch5", ...),
		})

		-- maps[207].touchTriggers[6] = {pos={x=76, y=52}, script={lo=19527, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(76, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch6", ...),
		})

		-- maps[207].touchTriggers[7] = {pos={x=76, y=51}, script={lo=19604, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(76, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch7", ...),
		})

		-- maps[207].touchTriggers[8] = {pos={x=107, y=56}, script={lo=18931, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(107, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch8", ...),
		})

		-- maps[207].touchTriggers[9] = {pos={x=73, y=54}, script={lo=19022, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch9", ...),
		})

		-- maps[207].touchTriggers[10] = {pos={x=75, y=55}, script={lo=19086, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch10", ...),
		})

		-- maps[207].touchTriggers[11] = {pos={x=77, y=54}, script={lo=19149, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(77, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch11", ...),
		})

		-- maps[207].touchTriggers[12] = {pos={x=79, y=55}, script={lo=19212, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map207_touch12", ...),
		})

		-- maps[207].doors[0] = {pos={x=127, y=52}, mapIndex=209, destFacingDir=2, unknown_3_6=0, dest={x=99, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(127, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 209,
				pos = {99, 30},
				dir = 2,
			},
		})

		-- maps[207].doors[1] = {pos={x=124, y=52}, mapIndex=207, destFacingDir=3, unknown_3_6=0, dest={x=112, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(124, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {112, 47},
				dir = 3,
			},
		})

		-- maps[207].doors[2] = {pos={x=113, y=46}, mapIndex=207, destFacingDir=1, unknown_3_6=0, dest={x=125, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(113, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {125, 51},
				dir = 1,
			},
		})

		-- maps[207].doors[3] = {pos={x=104, y=46}, mapIndex=207, destFacingDir=0, unknown_3_6=0, dest={x=92, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(104, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {92, 61},
				dir = 0,
			},
		})

		-- maps[207].doors[4] = {pos={x=92, y=62}, mapIndex=207, destFacingDir=2, unknown_3_6=0, dest={x=104, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(92, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {104, 48},
				dir = 2,
			},
		})

		-- maps[207].doors[5] = {pos={x=106, y=46}, mapIndex=207, destFacingDir=0, unknown_3_6=0, dest={x=95, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(106, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {95, 61},
				dir = 0,
			},
		})

		-- maps[207].doors[6] = {pos={x=95, y=62}, mapIndex=207, destFacingDir=2, unknown_3_6=0, dest={x=106, y=48}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(95, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {106, 48},
				dir = 2,
			},
		})

		-- maps[207].doors[7] = {pos={x=88, y=50}, mapIndex=207, destFacingDir=0, unknown_3_6=0, dest={x=90, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(88, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {90, 61},
				dir = 0,
			},
		})

		-- maps[207].doors[8] = {pos={x=90, y=62}, mapIndex=207, destFacingDir=2, unknown_3_6=0, dest={x=88, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(90, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {88, 51},
				dir = 2,
			},
		})

		-- maps[207].doors[9] = {pos={x=88, y=35}, mapIndex=208, destFacingDir=0, unknown_3_6=0, dest={x=75, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(88, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 208,
				pos = {75, 36},
				dir = 0,
			},
		})

		-- maps[207].doors[10] = {pos={x=76, y=50}, mapIndex=207, destFacingDir=0, unknown_3_6=0, dest={x=85, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(76, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {85, 46},
				dir = 0,
			},
		})
	end,
}
