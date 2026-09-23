-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 64 - ENGINE ROOM
return {
	name = "generated maps #64",
	originalName = "ENGINE ROOM",
	originalIndex = 64,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
	randomBattleIndex = 139,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[64].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x09, speed=0x0, graphics=114, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(25, 54, -1),
			anim = anims[1+114],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map64_npc0", ...)
		}
		-- maps[64].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1b, y=0x08, speed=0x1, graphics=115, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(27, 55, -1),
			anim = anims[1+115],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map64_npc1", ...)
		}
		-- maps[64].npcs[2] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x0b, speed=0x2, graphics=114, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(26, 52, -1),
			anim = anims[1+114],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map64_npc2", ...)
		}
		-- maps[64].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x0b, speed=0x1, graphics=115, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(28, 52, -1),
			anim = anims[1+115],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map64_npc3", ...)
		}
		-- maps[64].npcs[4] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x0d, speed=0x2, graphics=114, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(26, 50, -1),
			anim = anims[1+114],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map64_npc4", ...)
		}
		-- maps[64].npcs[5] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1f, y=0x09, speed=0x0, graphics=114, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(31, 54, -1),
			anim = anims[1+114],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map64_npc5", ...)
		}
		-- maps[64].npcs[6] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x08, speed=0x1, graphics=115, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(33, 55, -1),
			anim = anims[1+115],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map64_npc6", ...)
		}
		-- maps[64].npcs[7] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x0b, speed=0x2, graphics=114, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(32, 52, -1),
			anim = anims[1+114],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map64_npc7", ...)
		}
		-- maps[64].npcs[8] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x0b, speed=0x1, graphics=115, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(34, 52, -1),
			anim = anims[1+115],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map64_npc8", ...)
		}
		-- maps[64].npcs[9] = {script=0x05eb3, palette=0x3, flag=0x0f0, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x0d, speed=0x2, graphics=114, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(32, 50, -1),
			anim = anims[1+114],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 240,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map64_npc9", ...)
		}
		-- maps[64].npcs[10] = {script=0x06a48, palette=0x1, flag=0x0f1, vramAddr=0x48, masterNPC=0x0a, masterOffset=0x3, x=0x1d, y=0x10, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(29, 47, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 241,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map64_npc10", ...)
		}
		-- maps[64].npcs[11] = {script=0x05eb3, palette=0x3, flag=0x0f2, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x08, speed=0x3, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(29, 55, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 242,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map64_npc11", ...)
		}
		-- maps[64].npcs[12] = {script=0x05eb3, palette=0x3, flag=0x0f2, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1e, y=0x07, speed=0x3, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(30, 56, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 242,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map64_npc12", ...)
		}
		-- maps[64].npcs[13] = {script=0x05eb3, palette=0x3, flag=0x0f2, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x0a, speed=0x3, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(29, 53, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 242,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map64_npc13", ...)
		}
		-- maps[64].npcs[14] = {script=0x05eb3, palette=0x3, flag=0x0f2, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1d, y=0x0b, speed=0x3, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(29, 52, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 242,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map64_npc14", ...)
		}

		-- maps[64].doors[0] = {pos={x=29, y=21}, mapIndex=62, destFacingDir=2, unknown_3_6=0, dest={x=8, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 62,
				pos = {8, 8},
				dir = 2,
			},
		})

		-- maps[64].doors[1] = {pos={x=29, y=5}, mapIndex=65, destFacingDir=0, unknown_3_6=0, dest={x=68, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 65,
				pos = {68, 16},
				dir = 0,
			},
		})
	end,
}
