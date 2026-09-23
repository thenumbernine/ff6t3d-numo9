-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 180 - MT. ZOZO
return {
	name = "generated maps #180",
	originalName = "MT. ZOZO",
	originalIndex = 180,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[180].npcs[0] = {script=0x23e41, palette=0x3, flag=0x381, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x27, y=0x35, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(39, 10, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 897,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map180_npc0", ...)
		}
		-- maps[180].npcs[1] = {script=0x23e41, palette=0x3, flag=0x381, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x28, y=0x35, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(40, 10, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 897,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map180_npc1", ...)
		}
		-- maps[180].npcs[2] = {script=0x23e41, palette=0x3, flag=0x381, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x29, y=0x35, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(41, 10, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 897,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map180_npc2", ...)
		}
		-- maps[180].npcs[3] = {script=0x23e41, palette=0x3, flag=0x381, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x26, y=0x37, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(38, 8, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 897,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map180_npc3", ...)
		}
		-- maps[180].npcs[4] = {script=0x23e41, palette=0x3, flag=0x381, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x28, y=0x37, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(40, 8, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 897,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map180_npc4", ...)
		}
		-- maps[180].npcs[5] = {script=0x23e41, palette=0x3, flag=0x381, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x29, y=0x37, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(41, 8, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 897,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map180_npc5", ...)
		}
		-- maps[180].npcs[6] = {script=0x23e41, palette=0x3, flag=0x381, vramAddr=0x41, masterNPC=0x1e, masterOffset=0x1, isSlave=true, x=0x25, y=0x38, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(37, 7, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 897,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map180_npc6", ...)
		}
		-- maps[180].npcs[7] = {script=0x242bb, palette=0x3, flag=0x381, vramAddr=0x3b, hflip=true, masterNPC=0x02, masterOffset=0x2, isSlave=true, x=0x27, y=0x38, speed=0x0, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(39, 7, -1),
			anim = anims[1+89],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 897,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map180_npc7", ...)
		}
		-- maps[180].npcs[8] = {script=0x23b11, palette=0x4, flag=0x382, vramAddr=0x11, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x2c, y=0x37, speed=0x2, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(44, 8, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 898,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map180_npc8", ...)
		}
		-- maps[180].npcs[9] = {script=0x242bf, palette=0x5, flag=0x384, vramAddr=0x3f, hflip=true, masterNPC=0x02, masterOffset=0x2, isSlave=true, x=0x2a, y=0x36, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(42, 9, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 900,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map180_npc9", ...)
		}

		-- maps[180].treasures[0] = {pos={x=42, y=54}, flag=238, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(42, 9, -1),
			treasureFlagIndex = 238,
			treasureEmpty = true,
		})

		-- maps[180].touchTriggers[0] = {pos={x=44, y=55}, script={lo=16295, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map180_touch0", ...),
		})

		-- maps[180].doors[0] = {pos={x=35, y=56}, mapIndex=178, destFacingDir=3, unknown_3_6=0, dest={x=21, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 178,
				pos = {21, 10},
				dir = 3,
			},
		})

		-- maps[180].doors[1] = {pos={x=44, y=55}, mapIndex=181, destFacingDir=0, unknown_3_6=0, dest={x=15, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(44, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 181,
				pos = {15, 20},
				dir = 0,
			},
		})
	end,
}
