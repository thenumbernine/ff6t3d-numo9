-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 101 - MT. KOLTS
return {
	name = "generated maps #101",
	originalName = "MT. KOLTS",
	originalIndex = 101,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	randomBattleIndex = 64,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[101].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x01d, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x31, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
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
			onAct = |...| npcAct("map101_npc0", ...)
		}
		-- maps[101].npcs[1] = {script=0x08473, palette=0x1, flag=0x01d, vramAddr=0x73, masterNPC=0x04, masterOffset=0x4, x=0x0b, y=0x32, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(11, 13, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 29,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map101_npc1", ...)
		}

		-- maps[101].bigdoors[0] = {pos={x=10, y=48}, length=0x01, mapIndex=0x064, destFacingDir=0x0, unknown_3_6=0x0, dest={x=17, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 15, 0),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {17, 58},
				dir = 0,
			},
		})

		-- maps[101].bigdoors[1] = {pos={x=5, y=57}, length=0x12, mapIndex=0x000, destFacingDir=0x2, unknown_3_6=0x0, dest={x=98, y=93}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 6, 0),
			size = vec3(19, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {98, 93},
				dir = 2,
			},
		})
	end,
}
