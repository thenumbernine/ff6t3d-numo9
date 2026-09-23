-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 114
return {
	name = "generated maps #114",
	originalName = nil,
	originalIndex = 114,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[114].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x1fc, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x1a, speed=0x0, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(20, 5, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 508,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			eventVehicle = vehicleNames[3],
			vehicleHideRider = true,
			onAct = |...| npcAct("map114_npc0", ...)
		}
		-- maps[114].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x1fd, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x12, speed=0x0, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 13, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 509,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			eventVehicle = vehicleNames[3],
			vehicleHideRider = true,
			onAct = |...| npcAct("map114_npc1", ...)
		}
		-- maps[114].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x15, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(20, 10, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map114_npc2", ...)
		}
		-- maps[114].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x0d, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(6, 18, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map114_npc3", ...)
		}

		-- maps[114].touchTriggers[0] = {pos={x=20, y=21}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map114_touch0", ...),
		})

		-- maps[114].touchTriggers[1] = {pos={x=6, y=13}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map114_touch1", ...),
		})

		-- maps[114].touchTriggers[2] = {pos={x=20, y=24}, script={lo=1308, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map114_touch2", ...),
		})

		-- maps[114].touchTriggers[3] = {pos={x=6, y=15}, script={lo=1372, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map114_touch3", ...),
		})
	end,
}
