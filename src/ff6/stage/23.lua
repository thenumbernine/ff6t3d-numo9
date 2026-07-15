-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 23
return {
	name = "generated maps #23",
	voxelmap = "generated maps #23",
	sheet = sheetBlobIndexForName!["generated maps #23"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x680 >> 8),
	paletteOffset = 0x680 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[23].npcs[0] = {script=0x08000, palette=0x2, flag=0x313, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x08, showRider_or_specialGraphics=true, y=0x0b, speed=0x2, graphics=153, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 20, 0),
			anim = anims[1+153],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 787),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map23_npc0", ...)
		}
		-- maps[23].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, y=0x0e, speed=0x2, graphics=18, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(9, 17, 0),
			anim = anims[1+18],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map23_npc1", ...)
		}
		-- maps[23].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x07, speed=0x1, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(11, 24, 0),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map23_npc2", ...)
		}
		-- maps[23].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x1b, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(25, 4, 0),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map23_npc3", ...)
		}
		-- maps[23].npcs[4] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(17, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map23_npc4", ...)
		}
		-- maps[23].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(18, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map23_npc5", ...)
		}
		-- maps[23].npcs[6] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x13, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(19, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map23_npc6", ...)
		}
		-- maps[23].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(20, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map23_npc7", ...)
		}
		-- maps[23].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(21, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map23_npc8", ...)
		}
		-- maps[23].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(22, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 788),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map23_npc9", ...)
		}
		-- maps[23].npcs[10] = {script=0x05eb3, palette=0x4, flag=0x33f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x14, speed=0x3, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(14, 11, 0),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 831),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map23_npc10", ...)
		}
		-- maps[23].npcs[11] = {script=0x2d594, palette=0x4, flag=0x340, vramAddr=0x14, hflip=true, masterNPC=0x15, masterOffset=0x6, isSlave=true, x=0x09, y=0x0f, speed=0x2, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(9, 16, 0),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 832),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map23_npc11", ...)
		}
		-- maps[23].npcs[12] = {script=0x2d5df, palette=0x5, flag=0x340, vramAddr=0x5f, hflip=true, masterNPC=0x15, masterOffset=0x6, isSlave=true, x=0x09, y=0x10, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(9, 15, 0),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 832),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map23_npc12", ...)
		}
		-- maps[23].npcs[13] = {script=0x05eb3, palette=0x4, flag=0x341, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x14, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(14, 11, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 833),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map23_npc13", ...)
		}

		-- maps[23].touchTriggers[0] = {pos={x=22, y=20}, script={lo=54440, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(22, 11, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map23_touch0", ...),
		}

		-- maps[23].touchTriggers[1] = {pos={x=8, y=18}, script={lo=54493, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(8, 13, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map23_touch1", ...),
		}

		-- maps[23].touchTriggers[2] = {pos={x=9, y=18}, script={lo=54526, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(9, 13, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map23_touch2", ...),
		}

		-- maps[23].touchTriggers[3] = {pos={x=10, y=18}, script={lo=54513, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(10, 13, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map23_touch3", ...),
		}

		-- maps[23].touchTriggers[4] = {pos={x=8, y=19}, script={lo=54563, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(8, 12, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map23_touch4", ...),
		}

		-- maps[23].touchTriggers[5] = {pos={x=10, y=19}, script={lo=54563, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(10, 12, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map23_touch5", ...),
		}

		-- maps[23].touchTriggers[6] = {pos={x=9, y=20}, script={lo=54563, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(9, 11, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map23_touch6", ...),
		}

		-- maps[23].bigdoors[0] = {pos={x=23, y=32}, length=0x04, mapIndex=0x016, destFacingDir=0x2, unknown_3_6=0x0, dest={x=20, y=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(23, -1, 1),
			size = vec3(5, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 22,
				pos = {20, 2},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}
	end,
}
