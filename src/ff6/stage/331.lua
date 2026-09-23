-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 331
return {
	name = "generated maps #331",
	originalName = nil,
	originalIndex = 331,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf80 >> 8),
	paletteOffset = 0xf80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 215,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[331].npcs[0] = {script=0x218b4, palette=0x3, flag=0x3bd, vramAddr=0x34, hflip=true, masterNPC=0x18, masterOffset=0x0, isSlave=true, x=0x4c, y=0x33, speed=0x2, graphics=86, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(76, 12, -1),
			anim = anims[1+86],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 957,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map331_npc0", ...)
		}
		-- maps[331].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x3be, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4c, y=0x33, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(76, 12, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 958,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map331_npc1", ...)
		}

		-- maps[331].touchTriggers[0] = {pos={x=81, y=60}, script={lo=4956, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(81, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map331_touch0", ...),
		})

		-- maps[331].touchTriggers[1] = {pos={x=76, y=51}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(76, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map331_touch1", ...),
		})

		-- maps[331].doors[0] = {pos={x=86, y=48}, mapIndex=338, destFacingDir=0, unknown_3_6=0, dest={x=5, y=59}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(86, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 338,
				pos = {5, 59},
				dir = 0,
			},
		})
	end,
}
