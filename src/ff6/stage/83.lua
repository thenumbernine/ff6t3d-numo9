-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 83 - BASEMENT 1
return {
	name = "generated maps #83",
	originalName = "BASEMENT 1",
	originalIndex = 83,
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
		-- maps[83].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x06, speed=0x2, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(57, 57, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map83_npc0", ...)
		}
		-- maps[83].npcs[1] = {script=0x07f19, palette=0x1, flag=0x00c, vramAddr=0x19, masterNPC=0x1f, masterOffset=0x3, x=0x3b, y=0x09, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(59, 54, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map83_npc1", ...)
		}
		-- maps[83].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x08, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(57, 55, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map83_npc2", ...)
		}
		-- maps[83].npcs[3] = {script=0x08837, palette=0x0, flag=0x017, vramAddr=0x37, masterNPC=0x08, masterOffset=0x4, x=0x39, y=0x06, speed=0x2, graphics=65, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(57, 57, -1),
			anim = anims[1+65],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 23,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map83_npc3", ...)
		}

		-- maps[83].touchTriggers[0] = {pos={x=35, y=14}, script={lo=34460, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map83_touch0", ...),
		})

		-- maps[83].touchTriggers[1] = {pos={x=35, y=15}, script={lo=34443, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map83_touch1", ...),
		})

		-- maps[83].touchTriggers[2] = {pos={x=29, y=9}, script={lo=34354, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map83_touch2", ...),
		})

		-- maps[83].touchTriggers[3] = {pos={x=7, y=11}, script={lo=31540, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map83_touch3", ...),
		})

		-- maps[83].touchTriggers[4] = {pos={x=18, y=5}, script={lo=31558, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map83_touch4", ...),
		})

		-- maps[83].doors[0] = {pos={x=8, y=4}, mapIndex=81, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=28, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 81,
				pos = {28, 9},
				dir = 1,
				showDestName = true,
			},
		})

		-- maps[83].doors[1] = {pos={x=8, y=12}, mapIndex=83, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=18, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 83,
				pos = {18, 5},
				dir = 1,
				showDestName = true,
			},
		})

		-- maps[83].doors[2] = {pos={x=17, y=4}, mapIndex=83, showDestName=true, destFacingDir=3, unknown_3_6=0, dest={x=7, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 83,
				pos = {7, 11},
				dir = 3,
				showDestName = true,
			},
		})

		-- maps[83].doors[3] = {pos={x=35, y=12}, mapIndex=83, destFacingDir=0, unknown_3_6=0, dest={x=57, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 83,
				pos = {57, 12},
				dir = 0,
			},
		})

		-- maps[83].doors[4] = {pos={x=57, y=13}, mapIndex=83, destFacingDir=2, unknown_3_6=0, dest={x=35, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 50, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 83,
				pos = {35, 14},
				dir = 2,
			},
		})

		-- maps[83].doors[5] = {pos={x=45, y=12}, mapIndex=84, destFacingDir=0, unknown_3_6=0, dest={x=8, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 84,
				pos = {8, 57},
				dir = 0,
			},
		})

		-- maps[83].doors[6] = {pos={x=40, y=12}, mapIndex=88, destFacingDir=0, unknown_3_6=0, dest={x=11, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 88,
				pos = {11, 36},
				dir = 0,
			},
		})

		-- maps[83].doors[7] = {pos={x=32, y=18}, mapIndex=89, showDestName=true, destFacingDir=1, unknown_3_6=0, dest={x=106, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 89,
				pos = {106, 54},
				dir = 1,
				showDestName = true,
			},
		})
	end,
}
