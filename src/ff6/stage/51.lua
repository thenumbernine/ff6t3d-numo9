-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 51 - MOOGLE'S CAVE
return {
	name = "generated maps #51",
	voxelmap = "generated maps #51",
	sheet = sheetBlobIndexForName!["generated maps #51"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[51].npcs[0] = {script=0x05eb3, palette=0x5, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x07, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(14, 56, 0),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 777),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map51_npc0", ...)
		}
		-- maps[51].npcs[1] = {script=0x05eb3, palette=0x5, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x07, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(14, 56, 0),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 777),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map51_npc1", ...)
		}
		-- maps[51].npcs[2] = {script=0x2ada8, palette=0x1, flag=0x331, vramAddr=0x28, hflip=true, masterNPC=0x0d, masterOffset=0x5, isSlave=true, x=0x0f, y=0x28, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(15, 23, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 817),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map51_npc2", ...)
		}
		-- maps[51].npcs[3] = {script=0x2aadf, palette=0x4, flag=0x30a, vramAddr=0x5f, hflip=true, masterNPC=0x0a, masterOffset=0x5, isSlave=true, x=0x0f, y=0x22, speed=0x1, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(15, 29, 0),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 778),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map51_npc3", ...)
		}
		-- maps[51].npcs[4] = {script=0x2aaf7, palette=0x4, flag=0x30b, vramAddr=0x77, hflip=true, masterNPC=0x0a, masterOffset=0x5, isSlave=true, x=0x0f, y=0x23, speed=0x1, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(15, 28, 0),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 779),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map51_npc4", ...)
		}
		-- maps[51].npcs[5] = {script=0x2ab0f, palette=0x4, flag=0x30c, vramAddr=0x0f, masterNPC=0x0b, masterOffset=0x5, isSlave=true, x=0x0f, y=0x24, speed=0x1, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(15, 27, 0),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 780),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map51_npc5", ...)
		}
		-- maps[51].npcs[6] = {script=0x2ab27, palette=0x4, flag=0x30d, vramAddr=0x27, masterNPC=0x0b, masterOffset=0x5, isSlave=true, x=0x0f, y=0x25, speed=0x1, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(15, 26, 0),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 781),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map51_npc6", ...)
		}
		-- maps[51].npcs[7] = {script=0x2ab3f, palette=0x4, flag=0x30e, vramAddr=0x3f, masterNPC=0x0b, masterOffset=0x5, isSlave=true, x=0x0f, y=0x26, speed=0x1, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(15, 25, 0),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 782),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map51_npc7", ...)
		}
		-- maps[51].npcs[8] = {script=0x2ab57, palette=0x4, flag=0x30f, vramAddr=0x57, masterNPC=0x0b, masterOffset=0x5, isSlave=true, x=0x0f, y=0x27, speed=0x1, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(15, 24, 0),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 783),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map51_npc8", ...)
		}
		-- maps[51].npcs[9] = {script=0x2aab3, palette=0x2, flag=0x331, vramAddr=0x33, hflip=true, masterNPC=0x0a, masterOffset=0x5, isSlave=true, x=0x0e, y=0x0c, speed=0x2, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x3}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(14, 51, 0),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 817),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map51_npc9", ...)
		}
		-- maps[51].npcs[10] = {script=0x05eb3, palette=0x5, flag=0x310, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x24, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(20, 27, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 784),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map51_npc10", ...)
		}
		-- maps[51].npcs[11] = {script=0x05eb3, palette=0x5, flag=0x310, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x07, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(14, 56, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 784),
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map51_npc11", ...)
		}

		-- maps[51].doors[0] = {pos={x=20, y=35}, mapIndex=50, destFacingDir=0, unknown_3_6=0, dest={x=49, y=10}}
		TouchTrigger{
			stage = stage,
			pos = vec3(20, 28, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 50,
				pos = {49, 10},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[51].doors[1] = {pos={x=14, y=7}, mapIndex=52, destFacingDir=0, unknown_3_6=0, dest={x=121, y=60}}
		TouchTrigger{
			stage = stage,
			pos = vec3(14, 56, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 52,
				pos = {121, 60},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}
	end,
}
