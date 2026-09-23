-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 375
return {
	name = "generated maps #375",
	originalName = nil,
	originalIndex = 375,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	randomBattleIndex = 90,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[375].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x2c, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 19, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map375_npc0", ...)
		}
		-- maps[375].npcs[1] = {script=0x05eb3, palette=0x4, flag=0x21b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x1e, speed=0x0, graphics=45, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(12, 33, -1),
			anim = anims[1+45],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc1", ...)
		}
		-- maps[375].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x21b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x17, speed=0x0, graphics=55, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(17, 40, -1),
			anim = anims[1+55],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc2", ...)
		}
		-- maps[375].npcs[3] = {script=0x05eb3, palette=0x2, flag=0x21b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x16, speed=0x0, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(24, 41, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc3", ...)
		}
		-- maps[375].npcs[4] = {script=0x05eb3, palette=0x4, flag=0x21b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x13, y=0x1a, speed=0x0, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(19, 37, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc4", ...)
		}
		-- maps[375].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x21b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x1a, speed=0x0, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(13, 37, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc5", ...)
		}
		-- maps[375].npcs[6] = {script=0x05eb3, palette=0x3, flag=0x21b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x1b, speed=0x0, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(16, 36, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc6", ...)
		}
		-- maps[375].npcs[7] = {script=0x05eb3, palette=0x2, flag=0x21b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x1a, speed=0x0, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(18, 37, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 539,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc7", ...)
		}
		-- maps[375].npcs[8] = {script=0x05eb3, palette=0x2, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x1a, speed=0x0, graphics=55, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(14, 37, -1),
			anim = anims[1+55],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc8", ...)
		}
		-- maps[375].npcs[9] = {script=0x05eb3, palette=0x4, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x1b, speed=0x0, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(16, 36, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc9", ...)
		}
		-- maps[375].npcs[10] = {script=0x05eb3, palette=0x1, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x0e, speed=0x0, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(14, 49, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc10", ...)
		}
		-- maps[375].npcs[11] = {script=0x05eb3, palette=0x4, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x0d, speed=0x0, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(14, 50, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map375_npc11", ...)
		}
		-- maps[375].npcs[12] = {script=0x05eb3, palette=0x3, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x30, y=0x0a, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(48, 53, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 545,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map375_npc12", ...)
		}

		-- maps[375].treasures[0] = {pos={x=46, y=27}, flag=109, item="🪄Heal Rod"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(46, 36, -1),
			treasureFlagIndex = 109,
			items = {items['🪄Heal Rod']},
		})

		-- maps[375].touchTriggers[0] = {pos={x=53, y=17}, script={lo=61211, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch0", ...),
		})

		-- maps[375].touchTriggers[1] = {pos={x=47, y=57}, script={lo=61297, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch1", ...),
		})

		-- maps[375].touchTriggers[2] = {pos={x=8, y=44}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch2", ...),
		})

		-- maps[375].touchTriggers[3] = {pos={x=11, y=51}, script={lo=61071, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch3", ...),
		})

		-- maps[375].touchTriggers[4] = {pos={x=12, y=46}, script={lo=61118, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch4", ...),
		})

		-- maps[375].touchTriggers[5] = {pos={x=17, y=49}, script={lo=61164, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch5", ...),
		})

		-- maps[375].touchTriggers[6] = {pos={x=15, y=17}, script={lo=62133, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch6", ...),
		})

		-- maps[375].touchTriggers[7] = {pos={x=47, y=53}, script={lo=61026, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch7", ...),
		})

		-- maps[375].touchTriggers[8] = {pos={x=39, y=54}, script={lo=61041, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch8", ...),
		})

		-- maps[375].touchTriggers[9] = {pos={x=36, y=53}, script={lo=61056, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map375_touch9", ...),
		})

		-- maps[375].doors[0] = {pos={x=48, y=9}, mapIndex=372, destFacingDir=2, unknown_3_6=0, dest={x=16, y=41}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 372,
				pos = {16, 41},
				dir = 2,
			},
		})

		-- maps[375].doors[1] = {pos={x=55, y=32}, mapIndex=511, destFacingDir=2, unknown_3_6=0, dest={x=229, y=130}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {229, 130},
				dir = 2,
			},
		})

		-- maps[375].doors[2] = {pos={x=42, y=26}, mapIndex=372, destFacingDir=1, unknown_3_6=0, dest={x=33, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 372,
				pos = {33, 45},
				dir = 1,
			},
		})

		-- maps[375].doors[3] = {pos={x=60, y=16}, mapIndex=373, destFacingDir=3, unknown_3_6=0, dest={x=15, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 373,
				pos = {15, 23},
				dir = 3,
			},
		})

		-- maps[375].doors[4] = {pos={x=42, y=63}, mapIndex=373, destFacingDir=3, unknown_3_6=0, dest={x=24, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(42, 0, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 373,
				pos = {24, 15},
				dir = 3,
			},
		})

		-- maps[375].doors[5] = {pos={x=53, y=62}, mapIndex=371, destFacingDir=2, unknown_3_6=0, dest={x=19, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 371,
				pos = {19, 15},
				dir = 2,
			},
		})

		-- maps[375].doors[6] = {pos={x=2, y=45}, mapIndex=371, destFacingDir=3, unknown_3_6=0, dest={x=9, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 371,
				pos = {9, 9},
				dir = 3,
			},
		})

		-- maps[375].doors[7] = {pos={x=32, y=50}, mapIndex=373, destFacingDir=3, unknown_3_6=0, dest={x=17, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 373,
				pos = {17, 9},
				dir = 3,
			},
		})

		-- maps[375].doors[8] = {pos={x=36, y=41}, mapIndex=374, destFacingDir=1, unknown_3_6=0, dest={x=11, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 374,
				pos = {11, 12},
				dir = 1,
			},
		})

		-- maps[375].doors[9] = {pos={x=52, y=46}, mapIndex=372, destFacingDir=1, unknown_3_6=0, dest={x=40, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 372,
				pos = {40, 33},
				dir = 1,
			},
		})

		-- maps[375].doors[10] = {pos={x=45, y=41}, mapIndex=372, destFacingDir=2, unknown_3_6=0, dest={x=51, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 372,
				pos = {51, 17},
				dir = 2,
			},
		})

		-- maps[375].doors[11] = {pos={x=16, y=8}, mapIndex=372, destFacingDir=2, unknown_3_6=0, dest={x=40, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 372,
				pos = {40, 20},
				dir = 2,
			},
		})
	end,
}
