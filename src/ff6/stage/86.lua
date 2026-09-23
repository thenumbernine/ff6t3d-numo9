-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 86 - DUNCAN'S HOUSE
return {
	name = "generated maps #86",
	originalName = "DUNCAN'S HOUSE",
	originalIndex = 86,
	size = {128, 64},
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
		-- maps[86].npcs[0] = {script=0x07a90, palette=0x3, flag=0x000, vramAddr=0x10, hflip=true, masterNPC=0x1a, masterOffset=0x3, x=0x36, y=0x33, speed=0x0, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(54, 12, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map86_npc0", ...)
		}
		-- maps[86].npcs[1] = {script=0x07b88, palette=0x0, flag=0x000, vramAddr=0x08, hflip=true, masterNPC=0x1b, masterOffset=0x3, x=0x1c, y=0x11, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(28, 46, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map86_npc1", ...)
		}
		-- maps[86].npcs[2] = {script=0x07bc9, palette=0x0, flag=0x003, vramAddr=0x49, hflip=true, masterNPC=0x1b, masterOffset=0x3, x=0x1e, y=0x08, speed=0x1, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(30, 55, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map86_npc2", ...)
		}
		-- maps[86].npcs[3] = {script=0x07e06, palette=0x1, flag=0x00a, vramAddr=0x06, masterNPC=0x1e, masterOffset=0x3, x=0x1c, y=0x10, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(28, 47, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 10,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map86_npc3", ...)
		}
		-- maps[86].npcs[4] = {script=0x07bcd, palette=0x0, flag=0x00c, vramAddr=0x4d, hflip=true, masterNPC=0x1b, masterOffset=0x3, x=0x06, y=0x0a, speed=0x1, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(6, 53, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map86_npc4", ...)
		}

		-- maps[86].treasures[0] = {pos={x=15, y=10}, flag=30, item="Tonic"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(15, 53, -1),
			treasureFlagIndex = 30,
			items = {items['Tonic']},
		})

		-- maps[86].treasures[1] = {pos={x=7, y=31}, flag=31, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(7, 32, -1),
			treasureFlagIndex = 31,
			items = {items['Elixir']},
		})

		-- maps[86].touchTriggers[0] = {pos={x=52, y=29}, script={lo=35187, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map86_touch0", ...),
		})

		-- maps[86].touchTriggers[1] = {pos={x=3, y=53}, script={lo=31050, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map86_touch1", ...),
		})

		-- maps[86].touchTriggers[2] = {pos={x=6, y=38}, script={lo=31118, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map86_touch2", ...),
		})

		-- maps[86].touchTriggers[3] = {pos={x=8, y=25}, script={lo=32697, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map86_touch3", ...),
		})

		-- maps[86].touchTriggers[4] = {pos={x=4, y=4}, script={lo=32736, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map86_touch4", ...),
		})

		-- maps[86].touchTriggers[5] = {pos={x=36, y=23}, script={lo=32749, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map86_touch5", ...),
		})

		-- maps[86].touchTriggers[6] = {pos={x=49, y=55}, script={lo=32762, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map86_touch6", ...),
		})

		-- maps[86].touchTriggers[7] = {pos={x=52, y=27}, script={lo=32788, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map86_touch7", ...),
		})

		-- maps[86].doors[0] = {pos={x=8, y=25}, mapIndex=75, destFacingDir=0, unknown_3_6=0, dest={x=22, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {22, 13},
				dir = 0,
			},
		})

		-- maps[86].doors[1] = {pos={x=32, y=11}, mapIndex=86, destFacingDir=3, unknown_3_6=0, dest={x=9, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {9, 8},
				dir = 3,
			},
		})

		-- maps[86].doors[2] = {pos={x=10, y=7}, mapIndex=86, destFacingDir=1, unknown_3_6=0, dest={x=33, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {33, 10},
				dir = 1,
			},
		})

		-- maps[86].doors[3] = {pos={x=48, y=32}, mapIndex=87, destFacingDir=3, unknown_3_6=0, dest={x=56, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 87,
				pos = {56, 49},
				dir = 3,
			},
		})

		-- maps[86].doors[4] = {pos={x=52, y=27}, mapIndex=75, destFacingDir=0, unknown_3_6=0, dest={x=48, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {48, 36},
				dir = 0,
			},
		})

		-- maps[86].doors[5] = {pos={x=4, y=4}, mapIndex=75, destFacingDir=0, unknown_3_6=0, dest={x=34, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {34, 34},
				dir = 0,
			},
		})

		-- maps[86].doors[6] = {pos={x=36, y=23}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=37, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {37, 42},
				dir = 2,
			},
		})

		-- maps[86].doors[7] = {pos={x=49, y=55}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=46, y=41}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {46, 41},
				dir = 2,
			},
		})

		-- maps[86].doors[8] = {pos={x=7, y=49}, mapIndex=86, destFacingDir=0, unknown_3_6=0, dest={x=4, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {4, 14},
				dir = 0,
			},
		})

		-- maps[86].doors[9] = {pos={x=57, y=57}, mapIndex=84, destFacingDir=3, unknown_3_6=0, dest={x=56, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 84,
				pos = {56, 55},
				dir = 3,
			},
		})

		-- maps[86].doors[10] = {pos={x=4, y=15}, mapIndex=86, destFacingDir=2, unknown_3_6=0, dest={x=7, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {7, 51},
				dir = 2,
			},
		})
	end,
}
