-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 413 - COLOSSEUM
return {
	name = "generated maps #413",
	originalName = "COLOSSEUM",
	originalIndex = 413,
	size = {64, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[413].npcs[0] = {script=0x23af8, palette=0x1, flag=0x38b, vramAddr=0x78, hflip=true, masterNPC=0x1a, masterOffset=0x1, isSlave=true, x=0x13, y=0x05, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(19, 26, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 907,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map413_npc0", ...)
		}
		-- maps[413].npcs[1] = {script=0x1797a, palette=0x5, flag=0x258, vramAddr=0x7a, masterNPC=0x19, masterOffset=0x3, masterOffsetAxis=true, x=0x1b, y=0x0a, speed=0x1, graphics=31, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(27, 21, -1),
			anim = anims[1+31],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map413_npc1", ...)
		}
		-- maps[413].npcs[2] = {script=0x17864, palette=0x1, flag=0x258, vramAddr=0x64, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x34, y=0x10, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(52, 15, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map413_npc2", ...)
		}
		-- maps[413].npcs[3] = {script=0x178a5, palette=0x1, flag=0x258, vramAddr=0x25, hflip=true, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x27, y=0x0b, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(39, 20, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map413_npc3", ...)
		}
		-- maps[413].npcs[4] = {script=0x178a9, palette=0x1, flag=0x258, vramAddr=0x29, hflip=true, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x27, y=0x10, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(39, 15, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map413_npc4", ...)
		}
		-- maps[413].npcs[5] = {script=0x178ad, palette=0x1, flag=0x258, vramAddr=0x2d, hflip=true, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x29, y=0x10, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(41, 15, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map413_npc5", ...)
		}
		-- maps[413].npcs[6] = {script=0x1797e, palette=0x4, flag=0x258, vramAddr=0x7e, masterNPC=0x19, masterOffset=0x3, masterOffsetAxis=true, x=0x05, y=0x07, speed=0x0, graphics=46, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(5, 24, -1),
			anim = anims[1+46],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map413_npc6", ...)
		}
		-- maps[413].npcs[7] = {script=0x178bb, palette=0x1, flag=0x258, vramAddr=0x3b, hflip=true, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x19, y=0x05, speed=0x0, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(25, 26, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map413_npc7", ...)
		}
		-- maps[413].npcs[8] = {script=0x17858, palette=0x0, flag=0x258, vramAddr=0x58, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x2a, y=0x07, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(42, 24, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map413_npc8", ...)
		}
		-- maps[413].npcs[9] = {script=0x178c3, palette=0x2, flag=0x258, vramAddr=0x43, hflip=true, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x17, y=0x04, speed=0x3, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(23, 27, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map413_npc9", ...)
		}
		-- maps[413].npcs[10] = {script=0x178b7, palette=0x1, flag=0x258, vramAddr=0x37, hflip=true, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x13, y=0x0d, speed=0x0, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(19, 18, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map413_npc10", ...)
		}
		-- maps[413].npcs[11] = {script=0x05eb3, palette=0x4, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x05, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(22, 26, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map413_npc11", ...)
		}
		-- maps[413].npcs[12] = {script=0x178bf, palette=0x2, flag=0x258, vramAddr=0x3f, hflip=true, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x19, y=0x0c, speed=0x3, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(25, 19, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map413_npc12", ...)
		}
		-- maps[413].npcs[13] = {script=0x178bf, palette=0x2, flag=0x258, vramAddr=0x3f, hflip=true, masterNPC=0x18, masterOffset=0x3, masterOffsetAxis=true, x=0x15, y=0x0c, speed=0x3, graphics=59, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(21, 19, -1),
			anim = anims[1+59],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 600,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map413_npc13", ...)
		}

		-- maps[413].doors[0] = {pos={x=18, y=2}, mapIndex=413, destFacingDir=0, unknown_3_6=0, dest={x=4, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 413,
				pos = {4, 10},
				dir = 0,
			},
		})

		-- maps[413].doors[1] = {pos={x=28, y=2}, mapIndex=413, destFacingDir=0, unknown_3_6=0, dest={x=48, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 413,
				pos = {48, 20},
				dir = 0,
			},
		})

		-- maps[413].doors[2] = {pos={x=4, y=11}, mapIndex=413, destFacingDir=2, unknown_3_6=0, dest={x=18, y=4}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 413,
				pos = {18, 4},
				dir = 2,
			},
		})

		-- maps[413].doors[3] = {pos={x=48, y=21}, mapIndex=413, destFacingDir=2, unknown_3_6=0, dest={x=28, y=4}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 413,
				pos = {28, 4},
				dir = 2,
			},
		})

		-- maps[413].bigdoors[0] = {pos={x=22, y=16}, length=0x02, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=50, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 15, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {50, 18},
				dir = 2,
			},
		})
	end,
}
