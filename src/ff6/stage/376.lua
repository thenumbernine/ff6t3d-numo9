-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 376
return {
	name = "generated maps #376",
	originalName = nil,
	originalIndex = 376,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x980 >> 8),
	paletteOffset = 0x980 & 0xff,
	randomBattleIndex = 0,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[376].npcs[0] = {script=0x04000, palette=0x7, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x2, x=0x3c, showRider_or_specialGraphics=true, y=0x03, speed=0x0, graphics=155, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(60, 60, -1),
			anim = anims[1+155],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc0", ...)
		}
		-- maps[376].npcs[1] = {script=0x04006, palette=0x7, flag=0x000, vramAddr=0x06, masterNPC=0x00, masterOffset=0x2, x=0x3c, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=158, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(60, 58, -1),
			anim = anims[1+158],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc1", ...)
		}
		-- maps[376].npcs[2] = {script=0x04007, palette=0x7, flag=0x000, vramAddr=0x07, masterNPC=0x00, masterOffset=0x2, x=0x3d, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=159, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(61, 58, -1),
			anim = anims[1+159],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc2", ...)
		}
		-- maps[376].npcs[3] = {script=0x04002, palette=0x7, flag=0x000, vramAddr=0x02, masterNPC=0x00, masterOffset=0x2, x=0x3b, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=156, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(59, 57, -1),
			anim = anims[1+156],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc3", ...)
		}
		-- maps[376].npcs[4] = {script=0x04096, palette=0x7, flag=0x000, vramAddr=0x16, hflip=true, masterNPC=0x00, masterOffset=0x2, x=0x3c, showRider_or_specialGraphics=true, y=0x08, speed=0x0, graphics=160, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(60, 55, -1),
			anim = anims[1+160],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc4", ...)
		}
		-- maps[376].npcs[5] = {script=0x04097, palette=0x7, flag=0x000, vramAddr=0x17, hflip=true, masterNPC=0x00, masterOffset=0x2, x=0x3b, showRider_or_specialGraphics=true, y=0x08, speed=0x0, graphics=161, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(59, 55, -1),
			anim = anims[1+161],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc5", ...)
		}
		-- maps[376].npcs[6] = {script=0x04004, palette=0x7, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x2, x=0x3c, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=157, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(60, 56, -1),
			anim = anims[1+157],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc6", ...)
		}
		-- maps[376].npcs[7] = {script=0x04016, palette=0x7, flag=0x000, vramAddr=0x16, masterNPC=0x00, masterOffset=0x2, x=0x3c, showRider_or_specialGraphics=true, y=0x09, speed=0x0, graphics=160, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(60, 54, -1),
			anim = anims[1+160],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc7", ...)
		}
		-- maps[376].npcs[8] = {script=0x04017, palette=0x7, flag=0x000, vramAddr=0x17, masterNPC=0x00, masterOffset=0x2, x=0x3d, showRider_or_specialGraphics=true, y=0x09, speed=0x0, graphics=161, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(61, 54, -1),
			anim = anims[1+161],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map376_npc8", ...)
		}
		-- maps[376].npcs[9] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3c, y=0x06, speed=0x3, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(60, 57, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map376_npc9", ...)
		}
		-- maps[376].npcs[10] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3c, y=0x06, speed=0x3, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(60, 57, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map376_npc10", ...)
		}
		-- maps[376].npcs[11] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x09, speed=0x2, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(32, 54, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map376_npc11", ...)
		}
		-- maps[376].npcs[12] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map376_npc12", ...)
		}
	end,
}
