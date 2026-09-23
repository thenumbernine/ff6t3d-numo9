-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 205 - CHOCOBO STABLE
return {
	name = "generated maps #205",
	originalName = "CHOCOBO STABLE",
	originalIndex = 205,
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
		-- maps[205].npcs[0] = {script=0x07a8d, palette=0x1, flag=0x000, vramAddr=0x0d, hflip=true, masterNPC=0x1a, masterOffset=0x3, x=0x56, y=0x26, speed=0x0, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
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
			onAct = |...| npcAct("map205_npc0", ...)
		}
		-- maps[205].npcs[1] = {script=0x144cd, palette=0x1, flag=0x000, vramAddr=0x4d, hflip=true, masterNPC=0x04, masterOffset=0x2, masterOffsetAxis=true, x=0x55, y=0x2d, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(85, 18, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map205_npc1", ...)
		}

		-- maps[205].bigdoors[0] = {pos={x=87, y=47}, length=0x02, mapIndex=0x0c6, destFacingDir=0x2, unknown_3_6=0x0, dest={x=24, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 16, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {24, 55},
				dir = 2,
			},
		})
	end,
}
