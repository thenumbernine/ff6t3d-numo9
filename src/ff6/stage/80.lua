-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 80 - CHOCOBO STABLE
return {
	name = "generated maps #80",
	originalName = "CHOCOBO STABLE",
	originalIndex = 80,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[80].npcs[0] = {script=0x07a8d, palette=0x1, flag=0x000, vramAddr=0x0d, hflip=true, masterNPC=0x1a, masterOffset=0x3, x=0x56, y=0x26, speed=0x0, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(86, 25, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			eventVehicle = vehicleNames[1],
			vehicleHideRider = true,
			onAct = |...| npcAct("map80_npc0", ...)
		}
		-- maps[80].npcs[1] = {script=0x07a36, palette=0x1, flag=0x000, vramAddr=0x36, masterNPC=0x1a, masterOffset=0x3, x=0x55, y=0x2d, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(85, 18, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map80_npc1", ...)
		}

		-- maps[80].touchTriggers[0] = {pos={x=87, y=47}, script={lo=32801, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map80_touch0", ...),
		})

		-- maps[80].touchTriggers[1] = {pos={x=88, y=47}, script={lo=32801, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(88, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map80_touch1", ...),
		})

		-- maps[80].touchTriggers[2] = {pos={x=89, y=47}, script={lo=32801, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(89, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map80_touch2", ...),
		})

		-- maps[80].bigdoors[0] = {pos={x=87, y=47}, length=0x02, mapIndex=0x04b, destFacingDir=0x2, unknown_3_6=0x0, dest={x=9, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 16, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {9, 33},
				dir = 2,
			},
		})
	end,
}
