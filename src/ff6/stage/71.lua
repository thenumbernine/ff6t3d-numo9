-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 71
return {
	name = "generated maps #71",
	originalName = nil,
	originalIndex = 71,
	size = {64, 64},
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
		-- maps[71].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x01d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x31, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(10, 14, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 29,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			vehicleHideRider = true,
			onAct = |...| npcAct("map71_npc0", ...)
		}
		-- maps[71].npcs[1] = {script=0x08468, palette=0x1, flag=0x01d, vramAddr=0x68, masterNPC=0x04, masterOffset=0x4, x=0x0b, y=0x32, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(11, 13, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 29,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map71_npc1", ...)
		}
		-- maps[71].npcs[2] = {script=0x075ee, palette=0x2, flag=0x012, vramAddr=0x6e, hflip=true, masterNPC=0x15, masterOffset=0x3, x=0x0a, y=0x31, speed=0x2, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(10, 14, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 18,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map71_npc2", ...)
		}
		-- maps[71].npcs[3] = {script=0x05eb3, palette=0x2, flag=0x012, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x31, speed=0x3, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(11, 14, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 18,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[1],
			vehicleHideRider = true,
			onAct = |...| npcAct("map71_npc3", ...)
		}

		-- maps[71].touchTriggers[0] = {pos={x=10, y=48}, script={lo=24311, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map71_touch0", ...),
		})

		-- maps[71].touchTriggers[1] = {pos={x=11, y=48}, script={lo=24311, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map71_touch1", ...),
		})

		-- maps[71].bigdoors[0] = {pos={x=5, y=56}, length=0x12, mapIndex=0x000, destFacingDir=0x2, unknown_3_6=0x0, dest={x=73, y=94}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 7, 0),
			size = vec3(19, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {73, 94},
				dir = 2,
			},
		})
	end,
}
