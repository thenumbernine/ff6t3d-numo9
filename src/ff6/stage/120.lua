-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 120 - DOMA CASTLE
return {
	name = "generated maps #120",
	originalName = "DOMA CASTLE",
	originalIndex = 120,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x100 >> 8),
	paletteOffset = 0x100 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[120].npcs[0] = {script=0x19eb5, palette=0x4, flag=0x201, vramAddr=0x35, hflip=true, masterNPC=0x1e, masterOffset=0x4, masterOffsetAxis=true, x=0x21, y=0x3b, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(33, 4, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc0", ...)
		}
		-- maps[120].npcs[1] = {script=0x19ffb, palette=0x1, flag=0x201, vramAddr=0x7b, hflip=true, masterNPC=0x1f, masterOffset=0x4, masterOffsetAxis=true, x=0x20, y=0x3c, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(32, 3, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc1", ...)
		}
		-- maps[120].npcs[2] = {script=0x1a007, palette=0x1, flag=0x201, vramAddr=0x07, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x21, y=0x3c, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(33, 3, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc2", ...)
		}
		-- maps[120].npcs[3] = {script=0x1a013, palette=0x1, flag=0x201, vramAddr=0x13, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x22, y=0x3c, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(34, 3, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc3", ...)
		}
		-- maps[120].npcs[4] = {script=0x1a01f, palette=0x1, flag=0x201, vramAddr=0x1f, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x1f, y=0x3d, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(31, 2, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc4", ...)
		}
		-- maps[120].npcs[5] = {script=0x1a02b, palette=0x1, flag=0x201, vramAddr=0x2b, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x20, y=0x3d, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(32, 2, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc5", ...)
		}
		-- maps[120].npcs[6] = {script=0x1a037, palette=0x1, flag=0x201, vramAddr=0x37, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x21, y=0x3d, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(33, 2, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc6", ...)
		}
		-- maps[120].npcs[7] = {script=0x1a043, palette=0x1, flag=0x201, vramAddr=0x43, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x22, y=0x3d, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(34, 2, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc7", ...)
		}
		-- maps[120].npcs[8] = {script=0x1a04f, palette=0x1, flag=0x201, vramAddr=0x4f, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x23, y=0x3d, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(35, 2, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc8", ...)
		}
		-- maps[120].npcs[9] = {script=0x1a05b, palette=0x1, flag=0x201, vramAddr=0x5b, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x20, y=0x3e, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(32, 1, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc9", ...)
		}
		-- maps[120].npcs[10] = {script=0x1a067, palette=0x1, flag=0x201, vramAddr=0x67, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x21, y=0x3e, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(33, 1, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc10", ...)
		}
		-- maps[120].npcs[11] = {script=0x1a073, palette=0x1, flag=0x201, vramAddr=0x73, masterNPC=0x00, masterOffset=0x5, masterOffsetAxis=true, x=0x22, y=0x3e, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(34, 1, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc11", ...)
		}
		-- maps[120].npcs[12] = {script=0x19e98, palette=0x0, flag=0x201, vramAddr=0x18, hflip=true, masterNPC=0x1e, masterOffset=0x4, masterOffsetAxis=true, x=0x21, y=0x2c, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(33, 19, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc12", ...)
		}
		-- maps[120].npcs[13] = {script=0x19e98, palette=0x0, flag=0x201, vramAddr=0x18, hflip=true, masterNPC=0x1e, masterOffset=0x4, masterOffsetAxis=true, x=0x21, y=0x2b, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(33, 20, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc13", ...)
		}
		-- maps[120].npcs[14] = {script=0x05eb3, palette=0x0, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x29, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(39, 22, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc14", ...)
		}
		-- maps[120].npcs[15] = {script=0x05eb3, palette=0x0, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x2a, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(25, 21, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc15", ...)
		}
		-- maps[120].npcs[16] = {script=0x05eb3, palette=0x0, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1f, y=0x28, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(31, 23, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc16", ...)
		}
		-- maps[120].npcs[17] = {script=0x05eb3, palette=0x0, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x24, y=0x28, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(36, 23, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map120_npc17", ...)
		}

		-- maps[120].touchTriggers[0] = {pos={x=32, y=48}, script={lo=40592, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map120_touch0", ...),
		})

		-- maps[120].touchTriggers[1] = {pos={x=33, y=48}, script={lo=40592, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map120_touch1", ...),
		})

		-- maps[120].touchTriggers[2] = {pos={x=34, y=48}, script={lo=40592, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(34, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map120_touch2", ...),
		})

		-- maps[120].touchTriggers[3] = {pos={x=31, y=57}, script={lo=40604, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map120_touch3", ...),
		})

		-- maps[120].touchTriggers[4] = {pos={x=33, y=57}, script={lo=40604, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map120_touch4", ...),
		})

		-- maps[120].touchTriggers[5] = {pos={x=35, y=57}, script={lo=40604, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(35, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map120_touch5", ...),
		})
	end,
}
