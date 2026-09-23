-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 332
return {
	name = "generated maps #332",
	originalName = nil,
	originalIndex = 332,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x200 >> 8),
	paletteOffset = 0x200 & 0xff,
	wavyLayer3 = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[332].npcs[0] = {script=0x1cc50, palette=0x1, flag=0x242, vramAddr=0x50, masterNPC=0x0c, masterOffset=0x6, masterOffsetAxis=true, x=0x0e, y=0x0c, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(14, 19, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 578,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc0", ...)
		}
		-- maps[332].npcs[1] = {script=0x1cc5e, palette=0x1, flag=0x242, vramAddr=0x5e, masterNPC=0x0c, masterOffset=0x6, masterOffsetAxis=true, x=0x17, y=0x04, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(23, 27, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 578,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc1", ...)
		}
		-- maps[332].npcs[2] = {script=0x1cc5a, palette=0x1, flag=0x242, vramAddr=0x5a, masterNPC=0x0c, masterOffset=0x6, masterOffsetAxis=true, x=0x09, y=0x17, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(9, 8, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 578,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc2", ...)
		}
		-- maps[332].npcs[3] = {script=0x1cc84, palette=0x0, flag=0x242, vramAddr=0x04, hflip=true, masterNPC=0x0c, masterOffset=0x6, masterOffsetAxis=true, x=0x0c, y=0x0f, speed=0x0, graphics=16, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(12, 16, -1),
			anim = anims[1+16],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 578,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc3", ...)
		}
		-- maps[332].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x222, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x06, speed=0x0, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(14, 25, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 546,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc4", ...)
		}
		-- maps[332].npcs[5] = {script=0x1ce26, palette=0x4, flag=0x222, vramAddr=0x26, masterNPC=0x0e, masterOffset=0x6, masterOffsetAxis=true, x=0x0f, y=0x06, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(15, 25, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 546,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc5", ...)
		}
		-- maps[332].npcs[6] = {script=0x16abf, palette=0x4, flag=0x211, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x10, y=0x06, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(16, 25, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc6", ...)
		}
		-- maps[332].npcs[7] = {script=0x1ce2a, palette=0x4, flag=0x213, vramAddr=0x2a, masterNPC=0x0e, masterOffset=0x6, masterOffsetAxis=true, x=0x13, y=0x16, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(19, 9, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 531,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc7", ...)
		}
		-- maps[332].npcs[8] = {script=0x16abf, palette=0x4, flag=0x213, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x14, y=0x17, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(20, 8, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 531,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc8", ...)
		}
		-- maps[332].npcs[9] = {script=0x1cc4c, palette=0x1, flag=0x242, vramAddr=0x4c, masterNPC=0x0c, masterOffset=0x6, masterOffsetAxis=true, x=0x0d, y=0x0f, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(13, 16, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 578,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc9", ...)
		}
		-- maps[332].npcs[10] = {script=0x1cc48, palette=0x1, flag=0x242, vramAddr=0x48, masterNPC=0x0c, masterOffset=0x6, masterOffsetAxis=true, x=0x16, y=0x10, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(22, 15, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 578,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc10", ...)
		}
		-- maps[332].npcs[11] = {script=0x05eb3, palette=0x2, flag=0x206, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x10, speed=0x2, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(8, 15, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map332_npc11", ...)
		}
		-- maps[332].npcs[12] = {script=0x05eb3, palette=0x0, flag=0x206, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x0e, speed=0x0, graphics=16, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(8, 17, -1),
			anim = anims[1+16],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc12", ...)
		}
		-- maps[332].npcs[13] = {script=0x1d209, palette=0x1, flag=0x206, vramAddr=0x09, masterNPC=0x12, masterOffset=0x6, masterOffsetAxis=true, x=0x09, y=0x10, speed=0x1, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(9, 15, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map332_npc13", ...)
		}
		-- maps[332].npcs[14] = {script=0x1ce2a, palette=0x4, flag=0x208, vramAddr=0x2a, masterNPC=0x0e, masterOffset=0x6, masterOffsetAxis=true, x=0x11, y=0x0c, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(17, 19, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 520,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc14", ...)
		}
		-- maps[332].npcs[15] = {script=0x1cc72, palette=0x1, flag=0x207, vramAddr=0x72, masterNPC=0x0c, masterOffset=0x6, masterOffsetAxis=true, x=0x11, y=0x0c, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(17, 19, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc15", ...)
		}
		-- maps[332].npcs[16] = {script=0x1cc68, palette=0x1, flag=0x207, vramAddr=0x68, masterNPC=0x0c, masterOffset=0x6, masterOffsetAxis=true, x=0x12, y=0x10, speed=0x0, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(18, 15, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc16", ...)
		}
		-- maps[332].npcs[17] = {script=0x1cefc, palette=0x0, flag=0x207, vramAddr=0x7c, hflip=true, masterNPC=0x0e, masterOffset=0x6, masterOffsetAxis=true, x=0x08, y=0x0d, speed=0x0, graphics=16, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(8, 18, -1),
			anim = anims[1+16],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc17", ...)
		}
		-- maps[332].npcs[18] = {script=0x1d1f3, palette=0x0, flag=0x265, vramAddr=0x73, hflip=true, masterNPC=0x11, masterOffset=0x6, masterOffsetAxis=true, x=0x0c, y=0x0e, speed=0x0, graphics=16, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(12, 17, -1),
			anim = anims[1+16],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 613,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map332_npc18", ...)
		}

		-- maps[332].treasures[0] = {pos={x=23, y=2}, flag=99, item="Warp Stone"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(23, 29, -1),
			treasureFlagIndex = 99,
			items = {items['Warp Stone']},
		})

		-- maps[332].touchTriggers[0] = {pos={x=21, y=1}, script={lo=51322, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map332_touch0", ...),
		})

		-- maps[332].touchTriggers[1] = {pos={x=22, y=1}, script={lo=51322, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map332_touch1", ...),
		})

		-- maps[332].touchTriggers[2] = {pos={x=10, y=10}, script={lo=52084, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map332_touch2", ...),
		})

		-- maps[332].touchTriggers[3] = {pos={x=11, y=10}, script={lo=52190, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map332_touch3", ...),
		})
	end,
}
