-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 305 - TZEN
return {
	name = "generated maps #305",
	originalName = "TZEN",
	originalIndex = 305,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1480 >> 8),
	paletteOffset = 0x1480 & 0xff,
	showTimer = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[305].npcs[0] = {script=0x25ddd, palette=0x3, flag=0x366, vramAddr=0x5d, hflip=true, masterNPC=0x1d, masterOffset=0x2, isSlave=true, x=0x1d, y=0x03, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(29, 28, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 870,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map305_npc0", ...)
		}
		-- maps[305].npcs[1] = {script=0x25976, palette=0x0, flag=0x36c, vramAddr=0x76, masterNPC=0x19, masterOffset=0x2, isSlave=true, x=0x0f, y=0x08, speed=0x1, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 23, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 876,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc1", ...)
		}
		-- maps[305].npcs[2] = {script=0x25ac9, palette=0x0, flag=0x36a, vramAddr=0x49, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x12, y=0x09, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(18, 22, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 874,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc2", ...)
		}
		-- maps[305].npcs[3] = {script=0x25add, palette=0x0, flag=0x368, vramAddr=0x5d, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x13, y=0x0a, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(19, 21, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc3", ...)
		}
		-- maps[305].npcs[4] = {script=0x25acd, palette=0x1, flag=0x36a, vramAddr=0x4d, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x13, y=0x0b, speed=0x3, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(19, 20, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 874,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map305_npc4", ...)
		}
		-- maps[305].npcs[5] = {script=0x25ae1, palette=0x1, flag=0x368, vramAddr=0x61, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x18, y=0x15, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(24, 10, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc5", ...)
		}
		-- maps[305].npcs[6] = {script=0x25ad1, palette=0x1, flag=0x36a, vramAddr=0x51, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x13, y=0x0a, speed=0x3, graphics=54, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(19, 21, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 874,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map305_npc6", ...)
		}
		-- maps[305].npcs[7] = {script=0x25ae5, palette=0x1, flag=0x368, vramAddr=0x65, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x11, y=0x16, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(17, 9, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc7", ...)
		}
		-- maps[305].npcs[8] = {script=0x25ad5, palette=0x0, flag=0x36a, vramAddr=0x55, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x12, y=0x0d, speed=0x3, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(18, 18, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 874,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map305_npc8", ...)
		}
		-- maps[305].npcs[9] = {script=0x25ae9, palette=0x0, flag=0x368, vramAddr=0x69, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x1a, y=0x18, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(26, 7, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map305_npc9", ...)
		}
		-- maps[305].npcs[10] = {script=0x25ad9, palette=0x3, flag=0x36a, vramAddr=0x59, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x12, y=0x0e, speed=0x3, graphics=36, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(18, 17, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 874,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map305_npc10", ...)
		}
		-- maps[305].npcs[11] = {script=0x25aed, palette=0x3, flag=0x368, vramAddr=0x6d, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x14, y=0x1b, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(20, 4, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc11", ...)
		}
		-- maps[305].npcs[12] = {script=0x25af1, palette=0x1, flag=0x368, vramAddr=0x71, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x1b, y=0x0a, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(27, 21, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc12", ...)
		}
		-- maps[305].npcs[13] = {script=0x25af5, palette=0x0, flag=0x368, vramAddr=0x75, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x06, y=0x0c, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(6, 19, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map305_npc13", ...)
		}
		-- maps[305].npcs[14] = {script=0x25af9, palette=0x2, flag=0x368, vramAddr=0x79, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x07, y=0x1d, speed=0x1, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(7, 2, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc14", ...)
		}
		-- maps[305].npcs[15] = {script=0x25afd, palette=0x0, flag=0x368, vramAddr=0x7d, hflip=true, masterNPC=0x1a, masterOffset=0x2, isSlave=true, x=0x13, y=0x0b, speed=0x1, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(19, 20, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 872,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map305_npc15", ...)
		}
		-- maps[305].npcs[16] = {script=0x05eb3, palette=0x1, flag=0x364, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x12, speed=0x3, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(23, 13, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 868,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map305_npc16", ...)
		}

		-- maps[305].touchTriggers[0] = {pos={x=22, y=28}, script={lo=22740, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map305_touch0", ...),
		})

		-- maps[305].touchTriggers[1] = {pos={x=23, y=28}, script={lo=22740, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map305_touch1", ...),
		})

		-- maps[305].touchTriggers[2] = {pos={x=22, y=25}, script={lo=22590, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map305_touch2", ...),
		})

		-- maps[305].touchTriggers[3] = {pos={x=23, y=25}, script={lo=22590, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map305_touch3", ...),
		})

		-- maps[305].touchTriggers[4] = {pos={x=16, y=9}, script={lo=22783, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map305_touch4", ...),
		})

		-- maps[305].doors[0] = {pos={x=16, y=7}, mapIndex=311, destFacingDir=0, unknown_3_6=0, dest={x=123, y=60}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 311,
				pos = {123, 60},
				dir = 0,
			},
		})

		-- maps[305].doors[1] = {pos={x=8, y=17}, mapIndex=310, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=56, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 310,
				pos = {56, 51},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[305].doors[2] = {pos={x=6, y=22}, mapIndex=309, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=39, y=50}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 309,
				pos = {39, 50},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[305].doors[3] = {pos={x=28, y=18}, mapIndex=308, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=18, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 13, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 308,
				pos = {18, 57},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[305].doors[4] = {pos={x=21, y=21}, mapIndex=307, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=34, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 307,
				pos = {34, 20},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[305].doors[5] = {pos={x=25, y=7}, mapIndex=312, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=81, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 312,
				pos = {81, 21},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[305].bigdoors[0] = {pos={x=13, y=31}, length=0x12, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=119, y=151}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 0, 0),
			size = vec3(19, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {119, 151},
				dir = 2,
			},
		})
	end,
}
