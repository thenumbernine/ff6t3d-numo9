-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 232
return {
	name = "generated maps #232",
	originalName = nil,
	originalIndex = 232,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	showTimer = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[232].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x055, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x75, y=0x04, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(117, 59, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 85,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map232_npc0", ...)
		}
		-- maps[232].npcs[1] = {script=0x0b455, palette=0x1, flag=0x000, vramAddr=0x55, masterNPC=0x14, masterOffset=0x5, x=0x76, y=0x1d, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(118, 34, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map232_npc1", ...)
		}

		-- maps[232].touchTriggers[0] = {pos={x=120, y=27}, script={lo=46212, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(120, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map232_touch0", ...),
		})

		-- maps[232].touchTriggers[1] = {pos={x=118, y=27}, script={lo=46231, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(118, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map232_touch1", ...),
		})

		-- maps[232].touchTriggers[2] = {pos={x=117, y=27}, script={lo=46448, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(117, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map232_touch2", ...),
		})

		-- maps[232].touchTriggers[3] = {pos={x=116, y=27}, script={lo=46843, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map232_touch3", ...),
		})

		-- maps[232].doors[0] = {pos={x=117, y=3}, mapIndex=235, destFacingDir=0, unknown_3_6=0, dest={x=6, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(117, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 235,
				pos = {6, 17},
				dir = 0,
			},
		})

		-- maps[232].doors[1] = {pos={x=117, y=15}, mapIndex=231, destFacingDir=2, unknown_3_6=0, dest={x=4, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(117, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 231,
				pos = {4, 26},
				dir = 2,
			},
		})

		-- maps[232].doors[2] = {pos={x=114, y=37}, mapIndex=231, destFacingDir=2, unknown_3_6=0, dest={x=28, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(114, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 231,
				pos = {28, 26},
				dir = 2,
			},
		})
	end,
}
