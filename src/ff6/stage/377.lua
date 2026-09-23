-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 377 - IMPERIAL BASE
return {
	name = "generated maps #377",
	originalName = "IMPERIAL BASE",
	originalIndex = 377,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x880 >> 8),
	paletteOffset = 0x880 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[377].npcs[0] = {script=0x12599, palette=0x1, flag=0x15e, vramAddr=0x19, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x0f, showRider_or_specialGraphics=true, y=0x09, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 22, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 350,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map377_npc0", ...)
		}
		-- maps[377].npcs[1] = {script=0x12583, palette=0x1, flag=0x15f, vramAddr=0x03, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x08, y=0x0d, speed=0x2, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(8, 18, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 351,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map377_npc1", ...)
		}
		-- maps[377].npcs[2] = {script=0x1258e, palette=0x0, flag=0x160, vramAddr=0x0e, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x0b, y=0x15, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(11, 10, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 352,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map377_npc2", ...)
		}
		-- maps[377].npcs[3] = {script=0x12583, palette=0x1, flag=0x161, vramAddr=0x03, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x0f, y=0x15, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(15, 10, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 353,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map377_npc3", ...)
		}
		-- maps[377].npcs[4] = {script=0x1258e, palette=0x0, flag=0x162, vramAddr=0x0e, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x11, y=0x0c, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(17, 19, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 354,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map377_npc4", ...)
		}
		-- maps[377].npcs[5] = {script=0x12583, palette=0x1, flag=0x163, vramAddr=0x03, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x0c, y=0x19, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(12, 6, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 355,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map377_npc5", ...)
		}
		-- maps[377].npcs[6] = {script=0x1258e, palette=0x0, flag=0x164, vramAddr=0x0e, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x03, y=0x12, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(3, 13, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 356,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map377_npc6", ...)
		}
		-- maps[377].npcs[7] = {script=0x12583, palette=0x1, flag=0x165, vramAddr=0x03, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x03, y=0x05, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(3, 26, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 357,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map377_npc7", ...)
		}
		-- maps[377].npcs[8] = {script=0x12583, palette=0x1, flag=0x166, vramAddr=0x03, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x0f, y=0x02, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(15, 29, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 358,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map377_npc8", ...)
		}
		-- maps[377].npcs[9] = {script=0x1258e, palette=0x0, flag=0x167, vramAddr=0x0e, hflip=true, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, x=0x1a, y=0x03, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(26, 28, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 359,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map377_npc9", ...)
		}

		-- maps[377].touchTriggers[0] = {pos={x=6, y=16}, script={lo=9686, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map377_touch0", ...),
		})

		-- maps[377].touchTriggers[1] = {pos={x=7, y=17}, script={lo=9686, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map377_touch1", ...),
		})

		-- maps[377].touchTriggers[2] = {pos={x=6, y=18}, script={lo=9686, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map377_touch2", ...),
		})

		-- maps[377].doors[0] = {pos={x=13, y=18}, mapIndex=378, destFacingDir=0, unknown_3_6=0, dest={x=33, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 378,
				pos = {33, 43},
				dir = 0,
			},
		})

		-- maps[377].doors[1] = {pos={x=5, y=17}, mapIndex=0, destFacingDir=3, unknown_3_6=0, dest={x=164, y=194}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {164, 194},
				dir = 3,
			},
		})

		-- maps[377].doors[2] = {pos={x=5, y=18}, mapIndex=0, destFacingDir=3, unknown_3_6=0, dest={x=164, y=194}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {164, 194},
				dir = 3,
			},
		})

		-- maps[377].bigdoors[0] = {pos={x=31, y=12}, length=0x02, vertical=true, mapIndex=0x000, destFacingDir=0x1, unknown_3_6=0x0, dest={x=167, y=194}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 17, 0),
			size = vec3(1, 3, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {167, 194},
				dir = 1,
			},
		})
	end,
}
