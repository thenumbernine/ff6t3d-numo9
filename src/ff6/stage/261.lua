-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 261
return {
	name = "generated maps #261",
	originalName = nil,
	originalIndex = 261,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[261].npcs[0] = {script=0x18a20, palette=0x6, flag=0x000, vramAddr=0x20, masterNPC=0x0a, masterOffset=0x4, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x1b, speed=0x3, graphics=118, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(16, 36, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map261_npc0", ...)
		}
		-- maps[261].npcs[1] = {script=0x04a20, palette=0x6, flag=0x000, vramAddr=0x20, masterNPC=0x0a, masterOffset=0x2, x=0x0f, showRider_or_specialGraphics=true, y=0x1c, speed=0x3, graphics=118, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 35, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map261_npc1", ...)
		}
		-- maps[261].npcs[2] = {script=0x1aa20, palette=0x6, flag=0x000, vramAddr=0x20, masterNPC=0x0a, masterOffset=0x5, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x1c, speed=0x3, graphics=118, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(16, 35, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map261_npc2", ...)
		}
		-- maps[261].npcs[3] = {script=0x00a20, palette=0x6, flag=0x000, vramAddr=0x20, masterNPC=0x0a, masterOffset=0x0, x=0x11, showRider_or_specialGraphics=true, y=0x1c, speed=0x3, graphics=118, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(17, 35, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map261_npc3", ...)
		}
		-- maps[261].npcs[4] = {script=0x05eb3, palette=0x4, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x2d, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(57, 18, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map261_npc4", ...)
		}
		-- maps[261].npcs[5] = {script=0x00000, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x0e, showRider_or_specialGraphics=true, y=0x06, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(14, 57, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map261_npc5", ...)
		}
		-- maps[261].npcs[6] = {script=0x32500, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x05, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x0e, showRider_or_specialGraphics=true, y=0x07, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(14, 56, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map261_npc6", ...)
		}
		-- maps[261].npcs[7] = {script=0x34500, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x05, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x0e, showRider_or_specialGraphics=true, y=0x08, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(14, 55, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map261_npc7", ...)
		}
		-- maps[261].npcs[8] = {script=0x36500, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x05, masterOffset=0x3, masterOffsetAxis=true, isSlave=true, x=0x0e, showRider_or_specialGraphics=true, y=0x09, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(14, 54, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map261_npc8", ...)
		}
		-- maps[261].npcs[9] = {script=0x38500, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x05, masterOffset=0x4, masterOffsetAxis=true, isSlave=true, x=0x0e, showRider_or_specialGraphics=true, y=0x0a, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(14, 53, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map261_npc9", ...)
		}
		-- maps[261].npcs[10] = {script=0x3a501, palette=0x6, flag=0x000, vramAddr=0x01, masterNPC=0x05, masterOffset=0x5, masterOffsetAxis=true, isSlave=true, x=0x0e, showRider_or_specialGraphics=true, y=0x0b, speed=0x1, graphics=128, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(14, 52, -1),
			anim = anims[1+128],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map261_npc10", ...)
		}
		-- maps[261].npcs[11] = {script=0x3c502, palette=0x6, flag=0x000, vramAddr=0x02, masterNPC=0x05, masterOffset=0x6, masterOffsetAxis=true, isSlave=true, x=0x0e, showRider_or_specialGraphics=true, y=0x0c, speed=0x1, graphics=132, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(14, 51, -1),
			anim = anims[1+132],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map261_npc11", ...)
		}
	end,
}
