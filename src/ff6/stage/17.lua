-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 17
return {
	name = "generated maps #17",
	originalName = nil,
	originalIndex = 17,
	size = {64, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1680 >> 8),
	paletteOffset = 0x1680 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[17].npcs[0] = {script=0x00000, palette=0x6, flag=0x0ff, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x01, showRider_or_specialGraphics=true, y=0x09, speed=0x0, graphics=121, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(1, 22, -1),
			anim = anims[1+121],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map17_npc0", ...)
		}
		-- maps[17].npcs[1] = {script=0x22002, palette=0x6, flag=0x0ff, vramAddr=0x02, masterNPC=0x00, masterOffset=0x1, isSlave=true, x=0x02, showRider_or_specialGraphics=true, y=0x09, speed=0x0, graphics=152, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(2, 22, -1),
			anim = anims[1+152],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map17_npc1", ...)
		}
		-- maps[17].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x03, speed=0x3, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(4, 28, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map17_npc2", ...)
		}
		-- maps[17].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x08, speed=0x3, graphics=18, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(21, 23, -1),
			anim = anims[1+18],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map17_npc3", ...)
		}
		-- maps[17].npcs[4] = {script=0x18004, palette=0x2, flag=0x09f, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x08, showRider_or_specialGraphics=true, y=0x08, speed=0x2, graphics=123, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(8, 23, -1),
			anim = anims[1+123],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 159,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map17_npc4", ...)
		}
		-- maps[17].npcs[5] = {script=0x18010, palette=0x2, flag=0x09f, vramAddr=0x10, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x08, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=162, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(8, 24, -1),
			anim = anims[1+162],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 159,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map17_npc5", ...)
		}
		-- maps[17].npcs[6] = {script=0x18020, palette=0x2, flag=0x09f, vramAddr=0x20, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x09, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=163, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(9, 24, -1),
			anim = anims[1+163],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 159,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map17_npc6", ...)
		}
		-- maps[17].npcs[7] = {script=0x05eb3, palette=0x4, flag=0x09f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x09, speed=0x3, graphics=102, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(21, 22, -1),
			anim = anims[1+102],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 159,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map17_npc7", ...)
		}
		-- maps[17].npcs[8] = {script=0x05eb3, palette=0x4, flag=0x09f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x13, y=0x0a, speed=0x3, graphics=102, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(19, 21, -1),
			anim = anims[1+102],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 159,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map17_npc8", ...)
		}
		-- maps[17].npcs[9] = {script=0x05eb3, palette=0x4, flag=0x09f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x0c, speed=0x3, graphics=102, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(23, 19, -1),
			anim = anims[1+102],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 159,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map17_npc9", ...)
		}
		-- maps[17].npcs[10] = {script=0x05eb3, palette=0x4, flag=0x09f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x04, speed=0x2, graphics=102, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(20, 27, -1),
			anim = anims[1+102],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 159,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map17_npc10", ...)
		}
		-- maps[17].npcs[11] = {script=0x05eb3, palette=0x4, flag=0x09f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x0b, speed=0x3, graphics=102, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(22, 20, -1),
			anim = anims[1+102],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 159,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map17_npc11", ...)
		}
		-- maps[17].npcs[12] = {script=0x05eb3, palette=0x7, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x05, speed=0x3, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(13, 26, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map17_npc12", ...)
		}

		-- maps[17].touchTriggers[0] = {pos={x=15, y=8}, script={lo=418, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map17_touch0", ...),
		})

		-- maps[17].touchTriggers[1] = {pos={x=16, y=8}, script={lo=1029, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map17_touch1", ...),
		})

		-- maps[17].touchTriggers[2] = {pos={x=17, y=8}, script={lo=157, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map17_touch2", ...),
		})
	end,
}
