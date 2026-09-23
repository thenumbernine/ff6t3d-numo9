-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 156 - BAREN FALLS
return {
	name = "generated maps #156",
	originalName = "BAREN FALLS",
	originalIndex = 156,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[156].npcs[0] = {script=0x05eb3, palette=0x6, scrollingLayer=true, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x27, speed=0x1, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(16, -8, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map156_npc0", ...)
		}
		-- maps[156].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x0b, speed=0x2, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(12, 20, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map156_npc1", ...)
		}
		-- maps[156].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x0d, speed=0x2, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(13, 18, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map156_npc2", ...)
		}
		-- maps[156].npcs[3] = {script=0x05eb3, palette=0x1, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x12, speed=0x2, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(11, 13, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map156_npc3", ...)
		}

		-- maps[156].touchTriggers[0] = {pos={x=15, y=19}, script={lo=49191, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch0", ...),
		})

		-- maps[156].touchTriggers[1] = {pos={x=16, y=20}, script={lo=49191, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch1", ...),
		})

		-- maps[156].touchTriggers[2] = {pos={x=14, y=20}, script={lo=49191, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch2", ...),
		})

		-- maps[156].touchTriggers[3] = {pos={x=12, y=12}, script={lo=49035, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch3", ...),
		})

		-- maps[156].touchTriggers[4] = {pos={x=13, y=12}, script={lo=48881, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch4", ...),
		})

		-- maps[156].touchTriggers[5] = {pos={x=14, y=12}, script={lo=48881, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch5", ...),
		})

		-- maps[156].touchTriggers[6] = {pos={x=15, y=12}, script={lo=48881, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch6", ...),
		})

		-- maps[156].touchTriggers[7] = {pos={x=16, y=12}, script={lo=48905, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch7", ...),
		})

		-- maps[156].touchTriggers[8] = {pos={x=17, y=12}, script={lo=48931, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch8", ...),
		})

		-- maps[156].touchTriggers[9] = {pos={x=11, y=12}, script={lo=48957, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch9", ...),
		})

		-- maps[156].touchTriggers[10] = {pos={x=10, y=12}, script={lo=48983, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch10", ...),
		})

		-- maps[156].touchTriggers[11] = {pos={x=9, y=12}, script={lo=49009, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch11", ...),
		})

		-- maps[156].touchTriggers[12] = {pos={x=10, y=10}, script={lo=49215, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch12", ...),
		})

		-- maps[156].touchTriggers[13] = {pos={x=11, y=10}, script={lo=49215, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch13", ...),
		})

		-- maps[156].touchTriggers[14] = {pos={x=12, y=10}, script={lo=49215, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch14", ...),
		})

		-- maps[156].touchTriggers[15] = {pos={x=13, y=10}, script={lo=49215, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch15", ...),
		})

		-- maps[156].touchTriggers[16] = {pos={x=14, y=10}, script={lo=49215, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch16", ...),
		})

		-- maps[156].touchTriggers[17] = {pos={x=15, y=10}, script={lo=49215, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch17", ...),
		})

		-- maps[156].touchTriggers[18] = {pos={x=16, y=10}, script={lo=49215, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch18", ...),
		})

		-- maps[156].touchTriggers[19] = {pos={x=12, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch19", ...),
		})

		-- maps[156].touchTriggers[20] = {pos={x=13, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch20", ...),
		})

		-- maps[156].touchTriggers[21] = {pos={x=14, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch21", ...),
		})

		-- maps[156].touchTriggers[22] = {pos={x=15, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch22", ...),
		})

		-- maps[156].touchTriggers[23] = {pos={x=16, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch23", ...),
		})

		-- maps[156].touchTriggers[24] = {pos={x=17, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch24", ...),
		})

		-- maps[156].touchTriggers[25] = {pos={x=18, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch25", ...),
		})

		-- maps[156].touchTriggers[26] = {pos={x=19, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch26", ...),
		})

		-- maps[156].touchTriggers[27] = {pos={x=20, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch27", ...),
		})

		-- maps[156].touchTriggers[28] = {pos={x=21, y=21}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map156_touch28", ...),
		})

		-- maps[156].bigdoors[0] = {pos={x=8, y=21}, length=0x0e, mapIndex=0x09b, destFacingDir=0x2, unknown_3_6=0x0, dest={x=10, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 10, 0),
			size = vec3(15, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 155,
				pos = {10, 5},
				dir = 2,
			},
		})
	end,
}
