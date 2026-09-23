-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 115
return {
	name = "generated maps #115",
	originalName = nil,
	originalIndex = 115,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x80 >> 8),
	paletteOffset = 0x80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[115].npcs[0] = {script=0x10a5f, palette=0x4, flag=0x126, vramAddr=0x5f, masterNPC=0x0a, masterOffset=0x0, masterOffsetAxis=true, x=0x04, y=0x0c, speed=0x1, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(4, 3, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 294,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map115_npc0", ...)
		}
		-- maps[115].npcs[1] = {script=0x10b10, palette=0x4, flag=0x127, vramAddr=0x10, masterNPC=0x0b, masterOffset=0x0, masterOffsetAxis=true, x=0x03, y=0x0c, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(3, 3, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 295,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map115_npc1", ...)
		}
		-- maps[115].npcs[2] = {script=0x10b7e, palette=0x0, flag=0x134, vramAddr=0x7e, masterNPC=0x0b, masterOffset=0x0, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x0c, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(16, 3, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 308,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			eventVehicle = vehicleNames[1],
			onAct = |...| npcAct("map115_npc2", ...)
		}

		-- maps[115].doors[0] = {pos={x=7, y=6}, mapIndex=116, destFacingDir=0, unknown_3_6=0, dest={x=116, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 116,
				pos = {116, 14},
				dir = 0,
			},
		})

		-- maps[115].bigdoors[0] = {pos={x=0, y=15}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=165, y=36}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(16, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {165, 36},
				dir = 2,
			},
		})
	end,
}
