-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 215
return {
	name = "generated maps #215",
	originalName = nil,
	originalIndex = 215,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc80 >> 8),
	paletteOffset = 0xc80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[215].npcs[0] = {script=0x00010, palette=0x7, flag=0x000, vramAddr=0x10, masterNPC=0x00, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x04, speed=0x0, graphics=149, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(4, 27, -1),
			anim = anims[1+149],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc0", ...)
		}
		-- maps[215].npcs[1] = {script=0x00000, palette=0x7, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x04, speed=0x0, graphics=150, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 27, -1),
			anim = anims[1+150],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc1", ...)
		}
		-- maps[215].npcs[2] = {script=0x00001, palette=0x7, flag=0x000, vramAddr=0x01, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=151, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(6, 26, -1),
			anim = anims[1+151],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc2", ...)
		}
		-- maps[215].npcs[3] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x05, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(5, 16, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc3", ...)
		}
		-- maps[215].npcs[4] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(4, 16, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc4", ...)
		}
		-- maps[215].npcs[5] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x05, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(5, 16, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc5", ...)
		}
		-- maps[215].npcs[6] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(6, 16, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc6", ...)
		}
		-- maps[215].npcs[7] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x02, showRider_or_specialGraphics=true, y=0x09, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(2, 22, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc7", ...)
		}
		-- maps[215].npcs[8] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x03, showRider_or_specialGraphics=true, y=0x08, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(3, 23, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc8", ...)
		}
		-- maps[215].npcs[9] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x0a, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(4, 21, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc9", ...)
		}
		-- maps[215].npcs[10] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x0d, showRider_or_specialGraphics=true, y=0x02, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(13, 29, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc10", ...)
		}
		-- maps[215].npcs[11] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x0f, showRider_or_specialGraphics=true, y=0x03, speed=0x0, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(15, 28, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map215_npc11", ...)
		}
		-- maps[215].npcs[12] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x0b, showRider_or_specialGraphics=true, y=0x00, speed=0x1, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(11, 31, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map215_npc12", ...)
		}
		-- maps[215].npcs[13] = {script=0x00004, palette=0x4, flag=0x000, vramAddr=0x04, masterNPC=0x00, masterOffset=0x0, x=0x0a, showRider_or_specialGraphics=true, y=0x01, speed=0x1, graphics=164, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(10, 30, -1),
			anim = anims[1+164],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map215_npc13", ...)
		}
	end,
}
