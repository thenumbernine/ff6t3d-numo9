-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 279
return {
	name = "generated maps #279",
	originalName = nil,
	originalIndex = 279,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[279].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x04, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(24, 59, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map279_npc0", ...)
		}

		-- maps[279].touchTriggers[0] = {pos={x=24, y=4}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map279_touch0", ...),
		})

		-- maps[279].doors[0] = {pos={x=31, y=2}, mapIndex=276, destFacingDir=0, unknown_3_6=0, dest={x=21, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 276,
				pos = {21, 32},
				dir = 0,
			},
		})

		-- maps[279].doors[1] = {pos={x=22, y=3}, mapIndex=280, destFacingDir=0, unknown_3_6=0, dest={x=54, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 280,
				pos = {54, 52},
				dir = 0,
			},
		})
	end,
}
