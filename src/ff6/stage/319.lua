-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 319
return {
	name = "generated maps #319",
	originalName = nil,
	originalIndex = 319,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	randomBattleIndex = 182,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[319].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x245, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x19, speed=0x0, graphics=2, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(20, 6, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 581,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map319_npc0", ...)
		}
		-- maps[319].npcs[1] = {script=0x05eb3, palette=0x5, flag=0x245, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x19, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(17, 6, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 581,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map319_npc1", ...)
		}

		-- maps[319].touchTriggers[0] = {pos={x=14, y=25}, script={lo=38119, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map319_touch0", ...),
		})

		-- maps[319].touchTriggers[1] = {pos={x=24, y=25}, script={lo=38066, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map319_touch1", ...),
		})

		-- maps[319].doors[0] = {pos={x=6, y=7}, mapIndex=320, destFacingDir=0, unknown_3_6=0, dest={x=18, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 320,
				pos = {18, 12},
				dir = 0,
			},
		})

		-- maps[319].doors[1] = {pos={x=24, y=5}, mapIndex=320, destFacingDir=0, unknown_3_6=0, dest={x=22, y=24}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 320,
				pos = {22, 24},
				dir = 0,
			},
		})

		-- maps[319].doors[2] = {pos={x=25, y=24}, mapIndex=320, destFacingDir=0, unknown_3_6=0, dest={x=22, y=24}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 320,
				pos = {22, 24},
				dir = 0,
			},
		})

		-- maps[319].doors[3] = {pos={x=25, y=25}, mapIndex=320, destFacingDir=0, unknown_3_6=0, dest={x=22, y=24}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 320,
				pos = {22, 24},
				dir = 0,
			},
		})
	end,
}
