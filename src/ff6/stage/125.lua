-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 125
return {
	name = "generated maps #125",
	originalName = nil,
	originalIndex = 125,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x100 >> 8),
	paletteOffset = 0x100 & 0xff,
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
		-- maps[125].npcs[0] = {script=0x05eb3, palette=0x7, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2f, y=0x12, speed=0x0, graphics=38, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(47, 45, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map125_npc0", ...)
		}
		-- maps[125].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2f, y=0x14, speed=0x0, graphics=2, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(47, 43, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map125_npc1", ...)
		}
		-- maps[125].npcs[2] = {script=0x05eb3, palette=0x7, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x16, speed=0x0, graphics=38, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(13, 41, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map125_npc2", ...)
		}
		-- maps[125].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x246, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x16, speed=0x0, graphics=2, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(11, 41, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 582,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map125_npc3", ...)
		}
		-- maps[125].npcs[4] = {script=0x05eb3, palette=0x5, flag=0x200, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x1e, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(10, 33, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map125_npc4", ...)
		}
		-- maps[125].npcs[5] = {script=0x05eb3, palette=0x5, flag=0x200, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x2d, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(33, 18, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map125_npc5", ...)
		}

		-- maps[125].touchTriggers[0] = {pos={x=45, y=28}, script={lo=38387, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map125_touch0", ...),
		})

		-- maps[125].touchTriggers[1] = {pos={x=46, y=28}, script={lo=38387, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(46, 35, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map125_touch1", ...),
		})

		-- maps[125].touchTriggers[2] = {pos={x=15, y=30}, script={lo=38467, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map125_touch2", ...),
		})

		-- maps[125].touchTriggers[3] = {pos={x=16, y=30}, script={lo=38467, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map125_touch3", ...),
		})

		-- maps[125].doors[0] = {pos={x=28, y=12}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=51, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {51, 30},
				dir = 0,
			},
		})

		-- maps[125].doors[1] = {pos={x=28, y=31}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=10, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {10, 49},
				dir = 0,
			},
		})

		-- maps[125].doors[2] = {pos={x=37, y=11}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=18, y=38}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {18, 38},
				dir = 0,
			},
		})

		-- maps[125].doors[3] = {pos={x=50, y=37}, mapIndex=126, destFacingDir=0, unknown_3_6=0, dest={x=28, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 126,
				pos = {28, 54},
				dir = 0,
			},
		})
	end,
}
