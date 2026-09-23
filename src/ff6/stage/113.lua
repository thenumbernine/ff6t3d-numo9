-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 113 - LETE RIVER
return {
	name = "generated maps #113",
	originalName = "LETE RIVER",
	originalIndex = 113,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x380 >> 8),
	paletteOffset = 0x380 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[113].npcs[0] = {script=0x1059f, palette=0x5, flag=0x122, vramAddr=0x1f, hflip=true, masterNPC=0x05, masterOffset=0x0, masterOffsetAxis=true, x=0x7a, y=0x18, speed=0x3, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(122, 39, -1),
			anim = anims[1+31],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 290,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map113_npc0", ...)
		}
		-- maps[113].npcs[1] = {script=0x1059f, palette=0x0, flag=0x128, vramAddr=0x1f, hflip=true, masterNPC=0x05, masterOffset=0x0, masterOffsetAxis=true, x=0x1f, y=0x38, speed=0x3, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(31, 7, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 296,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[3],
			vehicleHideRider = true,
			onAct = |...| npcAct("map113_npc1", ...)
		}

		-- maps[113].touchTriggers[0] = {pos={x=31, y=51}, script={lo=1439, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map113_touch0", ...),
		})

		-- maps[113].bigdoors[0] = {pos={x=30, y=49}, length=0x01, mapIndex=0x070, destFacingDir=0x0, unknown_3_6=0x0, dest={x=8, y=59}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 14, 0),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 112,
				pos = {8, 59},
				dir = 0,
			},
		})
	end,
}
