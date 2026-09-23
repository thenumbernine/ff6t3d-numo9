-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 238
return {
	name = "generated maps #238",
	originalName = nil,
	originalIndex = 238,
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
		-- maps[238].npcs[0] = {script=0x0bf31, palette=0x3, flag=0x045, vramAddr=0x31, masterNPC=0x1f, masterOffset=0x5, x=0x63, y=0x14, speed=0x2, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(99, 43, -1),
			anim = anims[1+89],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 69,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map238_npc0", ...)
		}
		-- maps[238].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x055, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x75, y=0x04, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(117, 59, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 85,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map238_npc1", ...)
		}
		-- maps[238].npcs[2] = {script=0x0b455, palette=0x1, flag=0x000, vramAddr=0x55, masterNPC=0x14, masterOffset=0x5, x=0x76, y=0x1d, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(118, 34, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map238_npc2", ...)
		}

		-- maps[238].touchTriggers[0] = {pos={x=99, y=18}, script={lo=47846, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map238_touch0", ...),
		})

		-- maps[238].touchTriggers[1] = {pos={x=97, y=7}, script={lo=47869, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(97, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map238_touch1", ...),
		})

		-- maps[238].doors[0] = {pos={x=100, y=23}, mapIndex=237, destFacingDir=2, unknown_3_6=0, dest={x=82, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(100, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 237,
				pos = {82, 34},
				dir = 2,
			},
		})

		-- maps[238].doors[1] = {pos={x=117, y=15}, mapIndex=234, destFacingDir=2, unknown_3_6=0, dest={x=4, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(117, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 234,
				pos = {4, 26},
				dir = 2,
			},
		})

		-- maps[238].doors[2] = {pos={x=114, y=37}, mapIndex=234, destFacingDir=2, unknown_3_6=0, dest={x=28, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(114, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 234,
				pos = {28, 26},
				dir = 2,
			},
		})
	end,
}
