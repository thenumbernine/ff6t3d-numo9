-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 117 - IMPERIAL CAMP
return {
	name = "generated maps #117",
	originalName = "IMPERIAL CAMP",
	originalIndex = 117,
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
		-- maps[117].npcs[0] = {script=0x10d9b, palette=0x1, flag=0x100, vramAddr=0x1b, hflip=true, masterNPC=0x0d, masterOffset=0x0, masterOffsetAxis=true, x=0x20, y=0x0b, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(32, 52, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 256,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map117_npc0", ...)
		}
		-- maps[117].npcs[1] = {script=0x10d9b, palette=0x1, flag=0x101, vramAddr=0x1b, hflip=true, masterNPC=0x0d, masterOffset=0x0, masterOffsetAxis=true, x=0x29, y=0x07, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(41, 56, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 257,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map117_npc1", ...)
		}
		-- maps[117].npcs[2] = {script=0x10d9b, palette=0x1, flag=0x102, vramAddr=0x1b, hflip=true, masterNPC=0x0d, masterOffset=0x0, masterOffsetAxis=true, x=0x24, y=0x0d, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(36, 50, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 258,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map117_npc2", ...)
		}
		-- maps[117].npcs[3] = {script=0x10f2e, palette=0x0, flag=0x103, vramAddr=0x2e, masterNPC=0x0f, masterOffset=0x0, masterOffsetAxis=true, x=0x2c, y=0x1c, speed=0x2, graphics=16, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(44, 35, -1),
			anim = anims[1+16],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 259,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map117_npc3", ...)
		}
		-- maps[117].npcs[4] = {script=0x05eb3, palette=0x3, flag=0x104, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2c, y=0x08, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(44, 55, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 260,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map117_npc4", ...)
		}
		-- maps[117].npcs[5] = {script=0x11126, palette=0x3, flag=0x105, vramAddr=0x26, masterNPC=0x11, masterOffset=0x0, masterOffsetAxis=true, x=0x28, y=0x21, speed=0x1, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(40, 30, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 261,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map117_npc5", ...)
		}
		-- maps[117].npcs[6] = {script=0x10d9b, palette=0x1, flag=0x106, vramAddr=0x1b, hflip=true, masterNPC=0x0d, masterOffset=0x0, masterOffsetAxis=true, x=0x1d, y=0x1d, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(29, 34, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 262,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map117_npc6", ...)
		}
		-- maps[117].npcs[7] = {script=0x111e9, palette=0x1, flag=0x107, vramAddr=0x69, hflip=true, masterNPC=0x11, masterOffset=0x0, masterOffsetAxis=true, x=0x10, y=0x1e, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(16, 33, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 263,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map117_npc7", ...)
		}
		-- maps[117].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x108, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x1c, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(26, 35, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 264,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map117_npc8", ...)
		}
		-- maps[117].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x109, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2a, y=0x1c, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(42, 35, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 265,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map117_npc9", ...)
		}
		-- maps[117].npcs[10] = {script=0x10db3, palette=0x1, flag=0x10a, vramAddr=0x33, hflip=true, masterNPC=0x0d, masterOffset=0x0, masterOffsetAxis=true, x=0x2e, y=0x0b, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(46, 52, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 266,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map117_npc10", ...)
		}
		-- maps[117].npcs[11] = {script=0x05eb3, palette=0x1, flag=0x10b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x0d, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(49, 50, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 267,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map117_npc11", ...)
		}
		-- maps[117].npcs[12] = {script=0x10f2e, palette=0x4, flag=0x10c, vramAddr=0x2e, masterNPC=0x0f, masterOffset=0x0, masterOffsetAxis=true, x=0x23, y=0x0f, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(35, 48, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 268,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map117_npc12", ...)
		}
		-- maps[117].npcs[13] = {script=0x10dbe, palette=0x0, flag=0x1ee, vramAddr=0x3e, hflip=true, masterNPC=0x0d, masterOffset=0x0, masterOffsetAxis=true, x=0x2d, y=0x05, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(45, 58, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 494,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map117_npc13", ...)
		}

		-- maps[117].treasures[0] = {pos={x=45, y=5}, flag=50, item="💍Star Pendant"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(45, 58, -1),
			treasureFlagIndex = 50,
			items = {items['💍Star Pendant']},
		})

		-- maps[117].treasures[1] = {pos={x=15, y=8}, flag=210, item="💍Barrier Ring"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(15, 55, -1),
			treasureFlagIndex = 210,
			items = {items['💍Barrier Ring']},
		})

		-- maps[117].treasures[2] = {pos={x=19, y=18}, flag=211, item="💍MithrilGlove"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(19, 45, -1),
			treasureFlagIndex = 211,
			items = {items['💍MithrilGlove']},
		})

		-- maps[117].treasures[3] = {pos={x=17, y=18}, flag=212, monsterBattle="#68:Telstar"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(17, 45, -1),
			treasureFlagIndex = 212,
			eventBattleOptionsIndex = 32,
		})

		-- maps[117].touchTriggers[0] = {pos={x=36, y=3}, script={lo=3119, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch0", ...),
		})

		-- maps[117].touchTriggers[1] = {pos={x=37, y=2}, script={lo=3143, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch1", ...),
		})

		-- maps[117].touchTriggers[2] = {pos={x=34, y=2}, script={lo=3166, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch2", ...),
		})

		-- maps[117].touchTriggers[3] = {pos={x=36, y=22}, script={lo=3886, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch3", ...),
		})

		-- maps[117].touchTriggers[4] = {pos={x=36, y=23}, script={lo=4146, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch4", ...),
		})

		-- maps[117].touchTriggers[5] = {pos={x=17, y=29}, script={lo=4555, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch5", ...),
		})

		-- maps[117].touchTriggers[6] = {pos={x=17, y=31}, script={lo=4570, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch6", ...),
		})

		-- maps[117].touchTriggers[7] = {pos={x=35, y=14}, script={lo=4356, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch7", ...),
		})

		-- maps[117].touchTriggers[8] = {pos={x=36, y=14}, script={lo=4356, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch8", ...),
		})

		-- maps[117].touchTriggers[9] = {pos={x=37, y=14}, script={lo=4356, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch9", ...),
		})

		-- maps[117].touchTriggers[10] = {pos={x=18, y=32}, script={lo=4370, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch10", ...),
		})

		-- maps[117].touchTriggers[11] = {pos={x=18, y=31}, script={lo=4370, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch11", ...),
		})

		-- maps[117].touchTriggers[12] = {pos={x=18, y=30}, script={lo=4370, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch12", ...),
		})

		-- maps[117].touchTriggers[13] = {pos={x=18, y=29}, script={lo=4370, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch13", ...),
		})

		-- maps[117].touchTriggers[14] = {pos={x=16, y=16}, script={lo=3843, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch14", ...),
		})

		-- maps[117].touchTriggers[15] = {pos={x=16, y=13}, script={lo=3865, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch15", ...),
		})

		-- maps[117].touchTriggers[16] = {pos={x=44, y=9}, script={lo=3832, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch16", ...),
		})

		-- maps[117].touchTriggers[17] = {pos={x=32, y=9}, script={lo=3832, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch17", ...),
		})

		-- maps[117].touchTriggers[18] = {pos={x=43, y=25}, script={lo=3832, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch18", ...),
		})

		-- maps[117].touchTriggers[19] = {pos={x=18, y=22}, script={lo=3832, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch19", ...),
		})

		-- maps[117].touchTriggers[20] = {pos={x=16, y=12}, script={lo=3832, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch20", ...),
		})

		-- maps[117].touchTriggers[21] = {pos={x=15, y=12}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch21", ...),
		})

		-- maps[117].touchTriggers[22] = {pos={x=16, y=11}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch22", ...),
		})

		-- maps[117].touchTriggers[23] = {pos={x=17, y=12}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch23", ...),
		})

		-- maps[117].touchTriggers[24] = {pos={x=17, y=22}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch24", ...),
		})

		-- maps[117].touchTriggers[25] = {pos={x=18, y=21}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch25", ...),
		})

		-- maps[117].touchTriggers[26] = {pos={x=19, y=22}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch26", ...),
		})

		-- maps[117].touchTriggers[27] = {pos={x=42, y=25}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch27", ...),
		})

		-- maps[117].touchTriggers[28] = {pos={x=44, y=25}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch28", ...),
		})

		-- maps[117].touchTriggers[29] = {pos={x=43, y=9}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch29", ...),
		})

		-- maps[117].touchTriggers[30] = {pos={x=44, y=8}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch30", ...),
		})

		-- maps[117].touchTriggers[31] = {pos={x=45, y=9}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch31", ...),
		})

		-- maps[117].touchTriggers[32] = {pos={x=31, y=9}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch32", ...),
		})

		-- maps[117].touchTriggers[33] = {pos={x=32, y=8}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch33", ...),
		})

		-- maps[117].touchTriggers[34] = {pos={x=33, y=9}, script={lo=3821, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map117_touch34", ...),
		})

		-- maps[117].bigdoors[0] = {pos={x=16, y=0}, length=0x1f, mapIndex=0x000, destFacingDir=0x0, unknown_3_6=0x0, dest={x=179, y=70}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 63, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {179, 70},
				dir = 0,
			},
		})
	end,
}
