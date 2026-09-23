-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 144
return {
	name = "generated maps #144",
	originalName = nil,
	originalIndex = 144,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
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
		-- maps[144].npcs[0] = {script=0x05eb3, palette=0x5, flag=0x24a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x07, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(13, 8, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 586,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map144_npc0", ...)
		}
		-- maps[144].npcs[1] = {script=0x05eb3, palette=0x5, flag=0x24a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x07, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(14, 8, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 586,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map144_npc1", ...)
		}
		-- maps[144].npcs[2] = {script=0x05eb3, palette=0x5, flag=0x24a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x07, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(15, 8, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 586,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map144_npc2", ...)
		}

		-- maps[144].treasures[0] = {pos={x=25, y=5}, flag=188, item="💍Genji Glove"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(25, 10, -1),
			treasureFlagIndex = 188,
			items = {items['💍Genji Glove']},
		})

		-- maps[144].treasures[1] = {pos={x=14, y=5}, flag=189, item="🛡️Flame Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(14, 10, -1),
			treasureFlagIndex = 189,
			items = {items['🛡️Flame Shld']},
		})

		-- maps[144].touchTriggers[0] = {pos={x=27, y=5}, script={lo=37527, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch0", ...),
		})

		-- maps[144].touchTriggers[1] = {pos={x=23, y=5}, script={lo=37680, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch1", ...),
		})

		-- maps[144].touchTriggers[2] = {pos={x=30, y=7}, script={lo=37680, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch2", ...),
		})

		-- maps[144].touchTriggers[3] = {pos={x=30, y=8}, script={lo=37680, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch3", ...),
		})

		-- maps[144].touchTriggers[4] = {pos={x=5, y=6}, script={lo=37290, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch4", ...),
		})

		-- maps[144].touchTriggers[5] = {pos={x=3, y=6}, script={lo=37302, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch5", ...),
		})

		-- maps[144].touchTriggers[6] = {pos={x=13, y=8}, script={lo=37360, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch6", ...),
		})

		-- maps[144].touchTriggers[7] = {pos={x=14, y=8}, script={lo=37484, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch7", ...),
		})

		-- maps[144].touchTriggers[8] = {pos={x=15, y=8}, script={lo=37405, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch8", ...),
		})

		-- maps[144].touchTriggers[9] = {pos={x=13, y=9}, script={lo=37450, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch9", ...),
		})

		-- maps[144].touchTriggers[10] = {pos={x=12, y=8}, script={lo=37450, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch10", ...),
		})

		-- maps[144].touchTriggers[11] = {pos={x=15, y=9}, script={lo=37450, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch11", ...),
		})

		-- maps[144].touchTriggers[12] = {pos={x=9, y=5}, script={lo=37146, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch12", ...),
		})

		-- maps[144].touchTriggers[13] = {pos={x=8, y=7}, script={lo=36631, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch13", ...),
		})

		-- maps[144].touchTriggers[14] = {pos={x=9, y=7}, script={lo=36673, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch14", ...),
		})

		-- maps[144].touchTriggers[15] = {pos={x=10, y=7}, script={lo=36715, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch15", ...),
		})

		-- maps[144].touchTriggers[16] = {pos={x=8, y=9}, script={lo=36757, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch16", ...),
		})

		-- maps[144].touchTriggers[17] = {pos={x=9, y=9}, script={lo=36799, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch17", ...),
		})

		-- maps[144].touchTriggers[18] = {pos={x=10, y=9}, script={lo=36841, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map144_touch18", ...),
		})

		-- maps[144].doors[0] = {pos={x=1, y=7}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=74, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {74, 8},
				dir = 3,
			},
		})

		-- maps[144].doors[1] = {pos={x=1, y=8}, mapIndex=143, destFacingDir=3, unknown_3_6=0, dest={x=74, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {74, 8},
				dir = 3,
			},
		})

		-- maps[144].doors[2] = {pos={x=30, y=7}, mapIndex=143, destFacingDir=1, unknown_3_6=0, dest={x=83, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {83, 8},
				dir = 1,
			},
		})

		-- maps[144].doors[3] = {pos={x=30, y=8}, mapIndex=143, destFacingDir=1, unknown_3_6=0, dest={x=83, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 143,
				pos = {83, 8},
				dir = 1,
			},
		})
	end,
}
