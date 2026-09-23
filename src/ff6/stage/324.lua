-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 324 - ALBROOK
return {
	name = "generated maps #324",
	originalName = "ALBROOK",
	originalIndex = 324,
	size = {64, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1480 >> 8),
	paletteOffset = 0x1480 & 0xff,
	wavyLayer3 = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[324].npcs[0] = {script=0x25bca, palette=0x6, flag=0x365, vramAddr=0x4a, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x1a, y=0x14, speed=0x1, graphics=112, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(26, 11, -1),
			anim = anims[1+112],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map324_npc0", ...)
		}
		-- maps[324].npcs[1] = {script=0x25bd9, palette=0x1, flag=0x365, vramAddr=0x59, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x06, y=0x0f, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 16, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map324_npc1", ...)
		}
		-- maps[324].npcs[2] = {script=0x25bdd, palette=0x3, flag=0x365, vramAddr=0x5d, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x08, y=0x11, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(8, 14, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map324_npc2", ...)
		}
		-- maps[324].npcs[3] = {script=0x25be1, palette=0x3, flag=0x365, vramAddr=0x61, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x1b, y=0x14, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(27, 11, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map324_npc3", ...)
		}
		-- maps[324].npcs[4] = {script=0x25be5, palette=0x3, flag=0x365, vramAddr=0x65, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x19, y=0x14, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(25, 11, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map324_npc4", ...)
		}
		-- maps[324].npcs[5] = {script=0x25be9, palette=0x1, flag=0x365, vramAddr=0x69, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x0a, y=0x09, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(10, 22, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map324_npc5", ...)
		}
		-- maps[324].npcs[6] = {script=0x25bed, palette=0x1, flag=0x365, vramAddr=0x6d, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x10, y=0x0b, speed=0x0, graphics=54, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(16, 20, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map324_npc6", ...)
		}
		-- maps[324].npcs[7] = {script=0x25bf1, palette=0x0, flag=0x365, vramAddr=0x71, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x23, y=0x14, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(35, 11, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map324_npc7", ...)
		}
		-- maps[324].npcs[8] = {script=0x25bf5, palette=0x0, flag=0x365, vramAddr=0x75, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x2e, y=0x03, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(46, 28, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map324_npc8", ...)
		}
		-- maps[324].npcs[9] = {script=0x25bf9, palette=0x0, flag=0x365, vramAddr=0x79, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x36, y=0x0f, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(54, 16, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map324_npc9", ...)
		}
		-- maps[324].npcs[10] = {script=0x25bfd, palette=0x0, flag=0x365, vramAddr=0x7d, hflip=true, masterNPC=0x1b, masterOffset=0x2, isSlave=true, x=0x12, y=0x14, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(18, 11, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map324_npc10", ...)
		}
		-- maps[324].npcs[11] = {script=0x25c01, palette=0x1, flag=0x365, vramAddr=0x01, masterNPC=0x1c, masterOffset=0x2, isSlave=true, x=0x32, y=0x0d, speed=0x0, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(50, 18, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 869,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map324_npc11", ...)
		}

		-- maps[324].treasures[0] = {pos={x=56, y=13}, flag=98, item="Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(56, 18, -1),
			treasureFlagIndex = 98,
			items = {items['Potion']},
		})

		-- maps[324].doors[0] = {pos={x=54, y=12}, mapIndex=325, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=58, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 325,
				pos = {58, 56},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[324].doors[1] = {pos={x=23, y=19}, mapIndex=326, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=4, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 326,
				pos = {4, 55},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[324].doors[2] = {pos={x=39, y=19}, mapIndex=327, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=101, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 327,
				pos = {101, 23},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[324].doors[3] = {pos={x=7, y=13}, mapIndex=328, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=37, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 328,
				pos = {37, 54},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[324].doors[4] = {pos={x=18, y=11}, mapIndex=330, destFacingDir=0, unknown_3_6=0, dest={x=8, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 330,
				pos = {8, 26},
				dir = 0,
			},
		})

		-- maps[324].doors[5] = {pos={x=44, y=12}, mapIndex=330, destFacingDir=0, unknown_3_6=0, dest={x=37, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 330,
				pos = {37, 30},
				dir = 0,
			},
		})

		-- maps[324].bigdoors[0] = {pos={x=0, y=0}, length=0x1d, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=137, y=203}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 2, 0),
			size = vec3(1, 30, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {137, 203},
				dir = 3,
			},
		})

		-- maps[324].bigdoors[1] = {pos={x=0, y=1}, length=0x1f, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=138, y=202}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 30, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {138, 202},
				dir = 0,
			},
		})

		-- maps[324].bigdoors[2] = {pos={x=0, y=0}, length=0x1f, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=138, y=202}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 31, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {138, 202},
				dir = 0,
			},
		})

		-- maps[324].bigdoors[3] = {pos={x=43, y=29}, length=0x03, mapIndex=0x14c, destFacingDir=0x2, unknown_3_6=0x0, dest={x=22, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 2, 0),
			size = vec3(4, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 332,
				pos = {22, 2},
				dir = 2,
			},
		})
	end,
}
