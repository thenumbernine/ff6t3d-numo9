-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 254
return {
	name = "generated maps #254",
	originalName = nil,
	originalIndex = 254,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[254].npcs[0] = {script=0x14003, palette=0x4, flag=0x000, vramAddr=0x03, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x27, showRider_or_specialGraphics=true, y=0x09, speed=0x0, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(39, 54, -1),
			anim = anims[1+117],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map254_npc0", ...)
		}
		-- maps[254].npcs[1] = {script=0x00000, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x43, showRider_or_specialGraphics=true, y=0x00, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(67, 63, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map254_npc1", ...)
		}
		-- maps[254].npcs[2] = {script=0x32100, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x01, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x43, showRider_or_specialGraphics=true, y=0x01, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(67, 62, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map254_npc2", ...)
		}
		-- maps[254].npcs[3] = {script=0x34100, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x01, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x43, showRider_or_specialGraphics=true, y=0x02, speed=0x1, graphics=119, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(67, 61, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map254_npc3", ...)
		}
		-- maps[254].npcs[4] = {script=0x36100, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x01, masterOffset=0x3, masterOffsetAxis=true, isSlave=true, x=0x43, showRider_or_specialGraphics=true, y=0x03, speed=0x1, graphics=119, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(67, 60, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map254_npc4", ...)
		}
		-- maps[254].npcs[5] = {script=0x38100, palette=0x6, flag=0x000, vramAddr=0x00, masterNPC=0x01, masterOffset=0x4, masterOffsetAxis=true, isSlave=true, x=0x43, showRider_or_specialGraphics=true, y=0x04, speed=0x1, graphics=119, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(67, 59, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map254_npc5", ...)
		}
		-- maps[254].npcs[6] = {script=0x3a101, palette=0x6, flag=0x000, vramAddr=0x01, masterNPC=0x01, masterOffset=0x5, masterOffsetAxis=true, isSlave=true, x=0x43, showRider_or_specialGraphics=true, y=0x05, speed=0x1, graphics=128, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(67, 58, -1),
			anim = anims[1+128],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map254_npc6", ...)
		}
		-- maps[254].npcs[7] = {script=0x3c102, palette=0x6, flag=0x000, vramAddr=0x02, masterNPC=0x01, masterOffset=0x6, masterOffsetAxis=true, isSlave=true, x=0x43, showRider_or_specialGraphics=true, y=0x06, speed=0x1, graphics=132, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(67, 57, -1),
			anim = anims[1+132],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map254_npc7", ...)
		}
		-- maps[254].npcs[8] = {script=0x18004, palette=0x6, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x51, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=116, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(81, 58, -1),
			anim = anims[1+116],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map254_npc8", ...)
		}
		-- maps[254].npcs[9] = {script=0x18004, palette=0x6, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x53, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=116, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(83, 57, -1),
			anim = anims[1+116],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map254_npc9", ...)
		}
		-- maps[254].npcs[10] = {script=0x18004, palette=0x6, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x54, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=116, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(84, 57, -1),
			anim = anims[1+116],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map254_npc10", ...)
		}
		-- maps[254].npcs[11] = {script=0x18004, palette=0x6, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x56, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=116, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(86, 57, -1),
			anim = anims[1+116],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map254_npc11", ...)
		}
		-- maps[254].npcs[12] = {script=0x18004, palette=0x6, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x57, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=116, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(87, 57, -1),
			anim = anims[1+116],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map254_npc12", ...)
		}
		-- maps[254].npcs[13] = {script=0x18004, palette=0x6, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x59, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=116, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(89, 58, -1),
			anim = anims[1+116],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map254_npc13", ...)
		}
		-- maps[254].npcs[14] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map254_npc14", ...)
		}
	end,
}
