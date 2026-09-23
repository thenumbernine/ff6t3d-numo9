-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 397
return {
	name = "generated maps #397",
	originalName = nil,
	originalIndex = 397,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[397].npcs[0] = {script=0x05370, palette=0x3, flag=0x067, vramAddr=0x70, masterNPC=0x13, masterOffset=0x2, x=0x64, y=0x26, speed=0x1, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(100, 25, -1),
			anim = anims[1+47],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 103,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map397_npc0", ...)
		}
		-- maps[397].npcs[1] = {script=0x05370, palette=0x3, flag=0x06e, vramAddr=0x70, masterNPC=0x13, masterOffset=0x2, x=0x63, y=0x28, speed=0x1, graphics=47, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(99, 23, -1),
			anim = anims[1+47],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 110,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map397_npc1", ...)
		}
		-- maps[397].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x068, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x5e, y=0x27, speed=0x1, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(94, 24, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 104,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map397_npc2", ...)
		}
		-- maps[397].npcs[3] = {script=0x055fe, palette=0x7, flag=0x06d, vramAddr=0x7e, hflip=true, masterNPC=0x15, masterOffset=0x2, x=0x55, y=0x33, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(85, 12, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 109,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			eventVehicle = vehicleNames[3],
			vehicleHideRider = true,
			onAct = |...| npcAct("map397_npc3", ...)
		}
		-- maps[397].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x64, y=0x27, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(100, 24, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map397_npc4", ...)
		}
		-- maps[397].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x64, y=0x27, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(100, 24, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map397_npc5", ...)
		}
		-- maps[397].npcs[6] = {script=0x055e5, palette=0x3, flag=0x072, vramAddr=0x65, hflip=true, masterNPC=0x15, masterOffset=0x2, x=0x65, y=0x27, speed=0x2, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(101, 24, -1),
			anim = anims[1+89],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 114,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map397_npc6", ...)
		}

		-- maps[397].doors[0] = {pos={x=100, y=46}, mapIndex=396, destFacingDir=2, unknown_3_6=0, dest={x=8, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(100, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 396,
				pos = {8, 7},
				dir = 2,
			},
		})
	end,
}
