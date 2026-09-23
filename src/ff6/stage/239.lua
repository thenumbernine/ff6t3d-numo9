-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 239
return {
	name = "generated maps #239",
	originalName = nil,
	originalIndex = 239,
	size = {32, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x580 >> 8),
	paletteOffset = 0x580 & 0xff,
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
		-- maps[239].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc0", ...)
		}
		-- maps[239].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc1", ...)
		}
		-- maps[239].npcs[2] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc2", ...)
		}
		-- maps[239].npcs[3] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc3", ...)
		}
		-- maps[239].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc4", ...)
		}
		-- maps[239].npcs[5] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc5", ...)
		}
		-- maps[239].npcs[6] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc6", ...)
		}
		-- maps[239].npcs[7] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc7", ...)
		}
		-- maps[239].npcs[8] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc8", ...)
		}
		-- maps[239].npcs[9] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc9", ...)
		}
		-- maps[239].npcs[10] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc10", ...)
		}
		-- maps[239].npcs[11] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc11", ...)
		}
		-- maps[239].npcs[12] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc12", ...)
		}
		-- maps[239].npcs[13] = {script=0x05eb3, palette=0x0, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=99, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+99],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map239_npc13", ...)
		}
	end,
}
