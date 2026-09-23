-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 384 - BASEMENT 3
return {
	name = "generated maps #384",
	originalName = "BASEMENT 3",
	originalIndex = 384,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1000 >> 8),
	paletteOffset = 0x1000 & 0xff,
	allowWarp = true,
	randomBattleIndex = 94,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[384].npcs[0] = {script=0x13dcb, palette=0x0, flag=0x171, vramAddr=0x4b, hflip=true, masterNPC=0x1d, masterOffset=0x1, masterOffsetAxis=true, x=0x0a, y=0x1b, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(10, 36, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 369,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map384_npc0", ...)
		}
		-- maps[384].npcs[1] = {script=0x13dcb, palette=0x0, flag=0x171, vramAddr=0x4b, hflip=true, masterNPC=0x1d, masterOffset=0x1, masterOffsetAxis=true, x=0x0b, y=0x1b, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(11, 36, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 369,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map384_npc1", ...)
		}
		-- maps[384].npcs[2] = {script=0x13dcb, palette=0x0, flag=0x171, vramAddr=0x4b, hflip=true, masterNPC=0x1d, masterOffset=0x1, masterOffsetAxis=true, x=0x09, y=0x1b, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(9, 36, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 369,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map384_npc2", ...)
		}
		-- maps[384].npcs[3] = {script=0x1307e, palette=0x3, flag=0x185, vramAddr=0x7e, masterNPC=0x10, masterOffset=0x1, masterOffsetAxis=true, x=0x41, y=0x04, speed=0x3, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(65, 59, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 389,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map384_npc3", ...)
		}

		-- maps[384].treasures[0] = {pos={x=29, y=23}, flag=124, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(29, 40, -1),
			treasureFlagIndex = 124,
			items = {items['Ether']},
		})

		-- maps[384].treasures[1] = {pos={x=47, y=11}, flag=125, item="💍Genji Glove"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(47, 52, -1),
			treasureFlagIndex = 125,
			items = {items['💍Genji Glove']},
		})

		-- maps[384].treasures[2] = {pos={x=88, y=23}, flag=126, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(88, 40, -1),
			treasureFlagIndex = 126,
			items = {items['Elixir']},
		})

		-- maps[384].treasures[3] = {pos={x=113, y=6}, flag=127, item="Magicite"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(113, 57, -1),
			treasureFlagIndex = 127,
			items = {items['Magicite']},
		})

		-- maps[384].treasures[4] = {pos={x=71, y=30}, flag=128, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(71, 33, -1),
			treasureFlagIndex = 128,
			items = {items['Ether']},
		})

		-- maps[384].treasures[5] = {pos={x=88, y=53}, flag=129, item="Magicite"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(88, 10, -1),
			treasureFlagIndex = 129,
			items = {items['Magicite']},
		})

		-- maps[384].treasures[6] = {pos={x=89, y=51}, flag=130, item="Ether"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(89, 12, -1),
			treasureFlagIndex = 130,
			items = {items['Ether']},
		})

		-- maps[384].treasures[7] = {pos={x=91, y=49}, flag=131, item="Magicite"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(91, 14, -1),
			treasureFlagIndex = 131,
			items = {items['Magicite']},
		})

		-- maps[384].treasures[8] = {pos={x=92, y=49}, flag=132, item="🗡️Atma Weapon"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(92, 14, -1),
			treasureFlagIndex = 132,
			items = {items['🗡️Atma Weapon']},
		})

		-- maps[384].touchTriggers[0] = {pos={x=5, y=43}, script={lo=10911, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch0", ...),
		})

		-- maps[384].touchTriggers[1] = {pos={x=40, y=11}, script={lo=12133, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch1", ...),
		})

		-- maps[384].touchTriggers[2] = {pos={x=46, y=11}, script={lo=12032, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch2", ...),
		})

		-- maps[384].touchTriggers[3] = {pos={x=58, y=18}, script={lo=12263, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(58, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch3", ...),
		})

		-- maps[384].touchTriggers[4] = {pos={x=62, y=11}, script={lo=12386, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(62, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch4", ...),
		})

		-- maps[384].touchTriggers[5] = {pos={x=66, y=11}, script={lo=12414, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(66, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch5", ...),
		})

		-- maps[384].touchTriggers[6] = {pos={x=71, y=15}, script={lo=12662, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(71, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch6", ...),
		})

		-- maps[384].touchTriggers[7] = {pos={x=89, y=29}, script={lo=12784, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(89, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch7", ...),
		})

		-- maps[384].touchTriggers[8] = {pos={x=96, y=18}, script={lo=12881, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(96, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch8", ...),
		})

		-- maps[384].touchTriggers[9] = {pos={x=99, y=18}, script={lo=12943, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch9", ...),
		})

		-- maps[384].touchTriggers[10] = {pos={x=104, y=17}, script={lo=13257, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(104, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch10", ...),
		})

		-- maps[384].touchTriggers[11] = {pos={x=112, y=16}, script={lo=14005, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(112, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch11", ...),
		})

		-- maps[384].touchTriggers[12] = {pos={x=99, y=13}, script={lo=14340, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch12", ...),
		})

		-- maps[384].touchTriggers[13] = {pos={x=100, y=12}, script={lo=14373, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(100, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch13", ...),
		})

		-- maps[384].touchTriggers[14] = {pos={x=101, y=13}, script={lo=14406, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(101, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch14", ...),
		})

		-- maps[384].touchTriggers[15] = {pos={x=75, y=28}, script={lo=12495, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch15", ...),
		})

		-- maps[384].touchTriggers[16] = {pos={x=79, y=30}, script={lo=12525, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch16", ...),
		})

		-- maps[384].touchTriggers[17] = {pos={x=75, y=34}, script={lo=12555, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch17", ...),
		})

		-- maps[384].touchTriggers[18] = {pos={x=71, y=26}, script={lo=12585, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(71, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map384_touch18", ...),
		})

		-- maps[384].doors[0] = {pos={x=29, y=48}, mapIndex=383, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=118, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 383,
				pos = {118, 54},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[384].doors[1] = {pos={x=4, y=36}, mapIndex=384, destFacingDir=0, unknown_3_6=0, dest={x=121, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 384,
				pos = {121, 22},
				dir = 0,
			},
		})

		-- maps[384].doors[2] = {pos={x=121, y=23}, mapIndex=384, destFacingDir=2, unknown_3_6=0, dest={x=4, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(121, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 384,
				pos = {4, 37},
				dir = 2,
			},
		})

		-- maps[384].doors[3] = {pos={x=26, y=7}, mapIndex=385, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=13, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 385,
				pos = {13, 12},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[384].doors[4] = {pos={x=64, y=10}, mapIndex=386, destFacingDir=0, unknown_3_6=0, dest={x=73, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(64, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 386,
				pos = {73, 58},
				dir = 0,
			},
		})

		-- maps[384].doors[5] = {pos={x=94, y=25}, mapIndex=384, destFacingDir=0, unknown_3_6=0, dest={x=90, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(94, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 384,
				pos = {90, 58},
				dir = 0,
			},
		})

		-- maps[384].doors[6] = {pos={x=90, y=59}, mapIndex=384, destFacingDir=2, unknown_3_6=0, dest={x=94, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(90, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 384,
				pos = {94, 27},
				dir = 2,
			},
		})

		-- maps[384].bigdoors[0] = {pos={x=9, y=27}, length=0x02, mapIndex=0x187, destFacingDir=0x0, unknown_3_6=0x0, dest={x=8, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 36, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 391,
				pos = {8, 21},
				dir = 0,
			},
		})
	end,
}
