-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 349
return {
	name = "generated maps #349",
	originalName = nil,
	originalIndex = 349,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[349].npcs[0] = {script=0x1d982, palette=0x3, flag=0x216, vramAddr=0x02, hflip=true, masterNPC=0x19, masterOffset=0x6, masterOffsetAxis=true, x=0x25, y=0x12, speed=0x1, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(37, 45, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 534,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map349_npc0", ...)
		}
		-- maps[349].npcs[1] = {script=0x1dcbb, palette=0x3, flag=0x216, vramAddr=0x3b, hflip=true, masterNPC=0x1c, masterOffset=0x6, masterOffsetAxis=true, x=0x24, y=0x0d, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(36, 50, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 534,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map349_npc1", ...)
		}
		-- maps[349].npcs[2] = {script=0x1dcb3, palette=0x3, flag=0x263, vramAddr=0x33, hflip=true, masterNPC=0x1c, masterOffset=0x6, masterOffsetAxis=true, x=0x27, y=0x13, speed=0x0, graphics=7, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(39, 44, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 611,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc2", ...)
		}
		-- maps[349].npcs[3] = {script=0x1dcb7, palette=0x3, flag=0x263, vramAddr=0x37, hflip=true, masterNPC=0x1c, masterOffset=0x6, masterOffsetAxis=true, x=0x2f, y=0x14, speed=0x2, graphics=8, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(47, 43, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 611,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map349_npc3", ...)
		}
		-- maps[349].npcs[4] = {script=0x16abf, palette=0x4, flag=0x203, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x24, y=0x14, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(36, 43, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 515,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc4", ...)
		}
		-- maps[349].npcs[5] = {script=0x1dcc3, palette=0x3, flag=0x219, vramAddr=0x43, hflip=true, masterNPC=0x1c, masterOffset=0x6, masterOffsetAxis=true, x=0x3f, y=0x0c, speed=0x1, graphics=8, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(63, 51, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 537,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map349_npc5", ...)
		}
		-- maps[349].npcs[6] = {script=0x05eb3, palette=0x4, flag=0x20a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3b, y=0x0d, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(59, 50, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 522,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc6", ...)
		}
		-- maps[349].npcs[7] = {script=0x16abf, palette=0x4, flag=0x20a, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x3b, y=0x0f, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(59, 48, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 522,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc7", ...)
		}
		-- maps[349].npcs[8] = {script=0x05eb3, palette=0x4, flag=0x257, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x28, y=0x14, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(40, 43, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 599,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc8", ...)
		}
		-- maps[349].npcs[9] = {script=0x05eb3, palette=0x3, flag=0x257, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2a, y=0x13, speed=0x1, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(42, 44, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 599,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map349_npc9", ...)
		}
		-- maps[349].npcs[10] = {script=0x05eb3, palette=0x3, flag=0x257, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2b, y=0x13, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(43, 44, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 599,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc10", ...)
		}
		-- maps[349].npcs[11] = {script=0x17414, palette=0x1, flag=0x25c, vramAddr=0x14, masterNPC=0x14, masterOffset=0x3, masterOffsetAxis=true, x=0x41, y=0x0d, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(65, 50, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 604,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc11", ...)
		}
		-- maps[349].npcs[12] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3e, y=0x0c, speed=0x1, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(62, 51, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map349_npc12", ...)
		}
		-- maps[349].npcs[13] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x40, y=0x0d, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(64, 50, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc13", ...)
		}
		-- maps[349].npcs[14] = {script=0x05eb3, palette=0x3, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x0a, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(39, 53, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc14", ...)
		}
		-- maps[349].npcs[15] = {script=0x05eb3, palette=0x3, flag=0x2f6, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x0a, speed=0x1, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(39, 53, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 758,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map349_npc15", ...)
		}
		-- maps[349].npcs[16] = {script=0x05eb3, palette=0x3, flag=0x25f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3e, y=0x14, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(62, 43, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 607,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc16", ...)
		}
		-- maps[349].npcs[17] = {script=0x05eb3, palette=0x3, flag=0x25f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3d, y=0x14, speed=0x1, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(61, 43, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 607,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map349_npc17", ...)
		}
		-- maps[349].npcs[18] = {script=0x05eb3, palette=0x1, flag=0x25f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2b, y=0x15, speed=0x0, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(43, 42, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 607,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc18", ...)
		}
		-- maps[349].npcs[19] = {script=0x05eb3, palette=0x3, flag=0x25f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2d, y=0x15, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(45, 42, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 607,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc19", ...)
		}
		-- maps[349].npcs[20] = {script=0x17d08, palette=0x4, flag=0x256, vramAddr=0x08, masterNPC=0x1d, masterOffset=0x3, masterOffsetAxis=true, x=0x3d, y=0x0d, speed=0x0, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(61, 50, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 598,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc20", ...)
		}
		-- maps[349].npcs[21] = {script=0x17d1c, palette=0x3, flag=0x266, vramAddr=0x1c, masterNPC=0x1d, masterOffset=0x3, masterOffsetAxis=true, x=0x3d, y=0x0d, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(61, 50, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 614,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map349_npc21", ...)
		}
		-- maps[349].npcs[22] = {script=0x16abf, palette=0x4, flag=0x25b, vramAddr=0x3f, hflip=true, masterNPC=0x0a, masterOffset=0x3, masterOffsetAxis=true, x=0x3c, y=0x0f, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(60, 48, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 603,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map349_npc22", ...)
		}

		-- maps[349].treasures[0] = {pos={x=56, y=16}, flag=227, item="💍Memento Ring"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(56, 47, -1),
			treasureFlagIndex = 227,
			items = {items['💍Memento Ring']},
		})

		-- maps[349].touchTriggers[0] = {pos={x=37, y=25}, script={lo=60562, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map349_touch0", ...),
		})

		-- maps[349].doors[0] = {pos={x=37, y=25}, mapIndex=343, destFacingDir=2, unknown_3_6=0, dest={x=29, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 343,
				pos = {29, 15},
				dir = 2,
			},
		})

		-- maps[349].doors[1] = {pos={x=39, y=10}, mapIndex=349, destFacingDir=1, unknown_3_6=0, dest={x=61, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 349,
				pos = {61, 20},
				dir = 1,
			},
		})

		-- maps[349].doors[2] = {pos={x=60, y=21}, mapIndex=349, destFacingDir=3, unknown_3_6=0, dest={x=38, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 349,
				pos = {38, 11},
				dir = 3,
			},
		})
	end,
}
