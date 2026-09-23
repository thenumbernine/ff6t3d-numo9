-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 300 - BASEMENT 3
return {
	name = "generated maps #300",
	originalName = "BASEMENT 3",
	originalIndex = 300,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1400 >> 8),
	paletteOffset = 0x1400 & 0xff,
	allowWarp = true,
	wavyLayer3 = true,
	randomBattleIndex = 151,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[300].npcs[0] = {script=0x05eb3, palette=0x7, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x48, y=0x0c, speed=0x1, graphics=109, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(72, 51, -1),
			anim = anims[1+109],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map300_npc0", ...)
		}
		-- maps[300].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x096, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4c, y=0x10, speed=0x1, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(76, 47, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 150,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map300_npc1", ...)
		}
		-- maps[300].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x7a, y=0x0e, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(122, 49, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map300_npc2", ...)
		}

		-- maps[300].treasures[0] = {pos={x=43, y=60}, flag=158, item="🧥Czarina Gown"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(43, 3, -1),
			treasureFlagIndex = 158,
			items = {items['🧥Czarina Gown']},
		})

		-- maps[300].treasures[1] = {pos={x=55, y=58}, flag=159, item="💍Exp. Egg"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(55, 5, -1),
			treasureFlagIndex = 159,
			items = {items['💍Exp. Egg']},
		})

		-- maps[300].treasures[2] = {pos={x=124, y=9}, flag=160, item="🔪Man Eater"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(124, 54, -1),
			treasureFlagIndex = 160,
			items = {items['🔪Man Eater']},
		})

		-- maps[300].treasures[3] = {pos={x=120, y=9}, flag=161, monsterBattle="#257:Presenter, #309:Whelk Head"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(120, 54, -1),
			treasureFlagIndex = 161,
			eventBattleOptionsIndex = 116,
		})

		-- maps[300].touchTriggers[0] = {pos={x=61, y=33}, script={lo=16835, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(61, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map300_touch0", ...),
		})

		-- maps[300].touchTriggers[1] = {pos={x=70, y=8}, script={lo=16864, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(70, 55, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map300_touch1", ...),
		})

		-- maps[300].touchTriggers[2] = {pos={x=71, y=9}, script={lo=17016, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(71, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map300_touch2", ...),
		})

		-- maps[300].touchTriggers[3] = {pos={x=71, y=10}, script={lo=17037, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(71, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map300_touch3", ...),
		})

		-- maps[300].touchTriggers[4] = {pos={x=79, y=6}, script={lo=17088, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map300_touch4", ...),
		})

		-- maps[300].touchTriggers[5] = {pos={x=76, y=10}, script={lo=16918, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(76, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map300_touch5", ...),
		})

		-- maps[300].touchTriggers[6] = {pos={x=122, y=14}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(122, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map300_touch6", ...),
		})

		-- maps[300].doors[0] = {pos={x=36, y=57}, mapIndex=299, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=16, y=60}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 299,
				pos = {16, 60},
				dir = 3,
				showDestName = true,
			},
		})

		-- maps[300].doors[1] = {pos={x=43, y=57}, mapIndex=300, destFacingDir=0, unknown_3_6=0, dest={x=76, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 300,
				pos = {76, 19},
				dir = 0,
			},
		})

		-- maps[300].doors[2] = {pos={x=76, y=20}, mapIndex=300, destFacingDir=2, unknown_3_6=0, dest={x=43, y=59}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(76, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 300,
				pos = {43, 59},
				dir = 2,
			},
		})

		-- maps[300].doors[3] = {pos={x=69, y=6}, mapIndex=299, destFacingDir=0, unknown_3_6=0, dest={x=56, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(69, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 299,
				pos = {56, 20},
				dir = 0,
			},
		})

		-- maps[300].doors[4] = {pos={x=69, y=17}, mapIndex=299, destFacingDir=2, unknown_3_6=0, dest={x=77, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(69, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 299,
				pos = {77, 34},
				dir = 2,
			},
		})

		-- maps[300].doors[5] = {pos={x=79, y=3}, mapIndex=300, destFacingDir=0, unknown_3_6=0, dest={x=122, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 300,
				pos = {122, 28},
				dir = 0,
			},
		})

		-- maps[300].doors[6] = {pos={x=61, y=45}, mapIndex=299, destFacingDir=2, unknown_3_6=0, dest={x=28, y=40}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(61, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 299,
				pos = {28, 40},
				dir = 2,
			},
		})

		-- maps[300].doors[7] = {pos={x=122, y=29}, mapIndex=300, destFacingDir=2, unknown_3_6=0, dest={x=79, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(122, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 300,
				pos = {79, 5},
				dir = 2,
			},
		})

		-- maps[300].doors[8] = {pos={x=122, y=7}, mapIndex=299, destFacingDir=0, unknown_3_6=0, dest={x=100, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(122, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 299,
				pos = {100, 28},
				dir = 0,
			},
		})
	end,
}
