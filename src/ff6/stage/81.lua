-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 81
return {
	name = "generated maps #81",
	originalName = nil,
	originalIndex = 81,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[81].npcs[0] = {script=0x079d7, palette=0x1, flag=0x004, vramAddr=0x57, hflip=true, masterNPC=0x19, masterOffset=0x3, x=0x26, y=0x0b, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(38, 52, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 4,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map81_npc0", ...)
		}
		-- maps[81].npcs[1] = {script=0x079f8, palette=0x0, flag=0x004, vramAddr=0x78, hflip=true, masterNPC=0x19, masterOffset=0x3, x=0x33, y=0x0a, speed=0x2, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(51, 53, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 4,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map81_npc1", ...)
		}
		-- maps[81].npcs[2] = {script=0x079fc, palette=0x1, flag=0x004, vramAddr=0x7c, hflip=true, masterNPC=0x19, masterOffset=0x3, x=0x35, y=0x0a, speed=0x2, graphics=39, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(53, 53, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 4,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map81_npc2", ...)
		}
		-- maps[81].npcs[3] = {script=0x07a14, palette=0x0, flag=0x003, vramAddr=0x14, masterNPC=0x1a, masterOffset=0x3, x=0x21, y=0x0a, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(33, 53, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map81_npc3", ...)
		}
		-- maps[81].npcs[4] = {script=0x07a18, palette=0x0, flag=0x004, vramAddr=0x18, masterNPC=0x1a, masterOffset=0x3, x=0x10, y=0x0b, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(16, 52, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 4,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map81_npc4", ...)
		}
		-- maps[81].npcs[5] = {script=0x07f11, palette=0x1, flag=0x00c, vramAddr=0x11, masterNPC=0x1f, masterOffset=0x3, x=0x07, y=0x0b, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(7, 52, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map81_npc5", ...)
		}
		-- maps[81].npcs[6] = {script=0x07f11, palette=0x1, flag=0x00c, vramAddr=0x11, masterNPC=0x1f, masterOffset=0x3, x=0x04, y=0x10, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(4, 47, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map81_npc6", ...)
		}
		-- maps[81].npcs[7] = {script=0x07f15, palette=0x1, flag=0x00c, vramAddr=0x15, masterNPC=0x1f, masterOffset=0x3, x=0x33, y=0x0b, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(51, 52, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map81_npc7", ...)
		}

		-- maps[81].touchTriggers[0] = {pos={x=16, y=15}, script={lo=31540, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch0", ...),
		})

		-- maps[81].touchTriggers[1] = {pos={x=13, y=53}, script={lo=31540, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch1", ...),
		})

		-- maps[81].touchTriggers[2] = {pos={x=7, y=5}, script={lo=31540, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch2", ...),
		})

		-- maps[81].touchTriggers[3] = {pos={x=39, y=17}, script={lo=31573, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch3", ...),
		})

		-- maps[81].touchTriggers[4] = {pos={x=35, y=9}, script={lo=31590, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch4", ...),
		})

		-- maps[81].touchTriggers[5] = {pos={x=35, y=10}, script={lo=31590, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch5", ...),
		})

		-- maps[81].touchTriggers[6] = {pos={x=35, y=11}, script={lo=31590, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch6", ...),
		})

		-- maps[81].touchTriggers[7] = {pos={x=35, y=12}, script={lo=31590, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch7", ...),
		})

		-- maps[81].touchTriggers[8] = {pos={x=30, y=9}, script={lo=31607, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch8", ...),
		})

		-- maps[81].touchTriggers[9] = {pos={x=28, y=9}, script={lo=31607, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch9", ...),
		})

		-- maps[81].touchTriggers[10] = {pos={x=4, y=17}, script={lo=32671, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch10", ...),
		})

		-- maps[81].touchTriggers[11] = {pos={x=16, y=16}, script={lo=32684, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map81_touch11", ...),
		})

		-- maps[81].doors[0] = {pos={x=4, y=17}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=15, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {15, 20},
				dir = 2,
			},
		})

		-- maps[81].doors[1] = {pos={x=16, y=16}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=23, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {23, 17},
				dir = 2,
			},
		})

		-- maps[81].doors[2] = {pos={x=3, y=5}, mapIndex=81, destFacingDir=3, unknown_3_6=0, dest={x=5, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {5, 54},
				dir = 3,
			},
		})

		-- maps[81].doors[3] = {pos={x=6, y=55}, mapIndex=81, destFacingDir=1, unknown_3_6=0, dest={x=4, y=6}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {4, 6},
				dir = 1,
			},
		})

		-- maps[81].doors[4] = {pos={x=13, y=51}, mapIndex=81, destFacingDir=0, unknown_3_6=0, dest={x=39, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {39, 17},
				dir = 0,
			},
		})

		-- maps[81].doors[5] = {pos={x=39, y=18}, mapIndex=81, destFacingDir=2, unknown_3_6=0, dest={x=13, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {13, 53},
				dir = 2,
			},
		})

		-- maps[81].doors[6] = {pos={x=52, y=15}, mapIndex=81, destFacingDir=2, unknown_3_6=0, dest={x=19, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {19, 53},
				dir = 2,
			},
		})

		-- maps[81].doors[7] = {pos={x=19, y=51}, mapIndex=81, destFacingDir=0, unknown_3_6=0, dest={x=52, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {52, 14},
				dir = 0,
			},
		})

		-- maps[81].doors[8] = {pos={x=27, y=10}, mapIndex=83, destFacingDir=3, unknown_3_6=0, dest={x=7, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 83,
				pos = {7, 5},
				dir = 3,
			},
		})
	end,
}
