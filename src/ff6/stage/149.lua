-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 149
return {
	name = "generated maps #149",
	originalName = nil,
	originalIndex = 149,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
	randomBattleIndex = 71,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[149].npcs[0] = {script=0x1ab09, palette=0x0, flag=0x201, vramAddr=0x09, masterNPC=0x0b, masterOffset=0x5, masterOffsetAxis=true, x=0x0e, y=0x0a, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(14, 5, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map149_npc0", ...)
		}
		-- maps[149].npcs[1] = {script=0x1ad36, palette=0x0, flag=0x201, vramAddr=0x36, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x14, y=0x06, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(20, 9, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map149_npc1", ...)
		}
		-- maps[149].npcs[2] = {script=0x1ad3d, palette=0x0, flag=0x201, vramAddr=0x3d, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x05, y=0x09, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(5, 6, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map149_npc2", ...)
		}
		-- maps[149].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x06, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(24, 9, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map149_npc3", ...)
		}

		-- maps[149].touchTriggers[0] = {pos={x=24, y=8}, script={lo=41990, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map149_touch0", ...),
		})

		-- maps[149].touchTriggers[1] = {pos={x=2, y=7}, script={lo=41990, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map149_touch1", ...),
		})

		-- maps[149].touchTriggers[2] = {pos={x=2, y=8}, script={lo=41990, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map149_touch2", ...),
		})

		-- maps[149].touchTriggers[3] = {pos={x=31, y=7}, script={lo=42898, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map149_touch3", ...),
		})

		-- maps[149].touchTriggers[4] = {pos={x=31, y=8}, script={lo=42898, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map149_touch4", ...),
		})

		-- maps[149].touchTriggers[5] = {pos={x=28, y=5}, script={lo=46661, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map149_touch5", ...),
		})

		-- maps[149].touchTriggers[6] = {pos={x=24, y=6}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map149_touch6", ...),
		})

		-- maps[149].doors[0] = {pos={x=1, y=7}, mapIndex=141, destFacingDir=3, unknown_3_6=0, dest={x=108, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 141,
				pos = {108, 8},
				dir = 3,
			},
		})

		-- maps[149].doors[1] = {pos={x=1, y=8}, mapIndex=141, destFacingDir=3, unknown_3_6=0, dest={x=108, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 141,
				pos = {108, 8},
				dir = 3,
			},
		})
	end,
}
