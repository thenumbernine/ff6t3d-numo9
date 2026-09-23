-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 188 - KOHLINGEN
return {
	name = "generated maps #188",
	originalName = "KOHLINGEN",
	originalIndex = 188,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1300 >> 8),
	paletteOffset = 0x1300 & 0xff,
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
		-- maps[188].npcs[0] = {script=0x269fe, palette=0x1, flag=0x34f, vramAddr=0x7e, hflip=true, masterNPC=0x09, masterOffset=0x3, isSlave=true, x=0x08, y=0x14, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 11, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map188_npc0", ...)
		}
		-- maps[188].npcs[1] = {script=0x26a06, palette=0x1, flag=0x34f, vramAddr=0x06, masterNPC=0x0a, masterOffset=0x3, isSlave=true, x=0x13, y=0x19, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(19, 6, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map188_npc1", ...)
		}
		-- maps[188].npcs[2] = {script=0x26a0a, palette=0x1, flag=0x34f, vramAddr=0x0a, masterNPC=0x0a, masterOffset=0x3, isSlave=true, x=0x17, y=0x13, speed=0x0, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(23, 12, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map188_npc2", ...)
		}
		-- maps[188].npcs[3] = {script=0x26a0e, palette=0x0, flag=0x34f, vramAddr=0x0e, masterNPC=0x0a, masterOffset=0x3, isSlave=true, x=0x11, y=0x10, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(17, 15, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map188_npc3", ...)
		}
		-- maps[188].npcs[4] = {script=0x26a12, palette=0x3, flag=0x34f, vramAddr=0x12, masterNPC=0x0a, masterOffset=0x3, isSlave=true, x=0x0b, y=0x0f, speed=0x1, graphics=36, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(11, 16, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map188_npc4", ...)
		}
		-- maps[188].npcs[5] = {script=0x26a21, palette=0x1, flag=0x34f, vramAddr=0x21, masterNPC=0x0a, masterOffset=0x3, isSlave=true, x=0x0f, y=0x07, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(15, 24, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map188_npc5", ...)
		}
		-- maps[188].npcs[6] = {script=0x26a25, palette=0x0, flag=0x34f, vramAddr=0x25, masterNPC=0x0a, masterOffset=0x3, isSlave=true, x=0x07, y=0x17, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(7, 8, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map188_npc6", ...)
		}
		-- maps[188].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x07, speed=0x1, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(4, 24, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map188_npc7", ...)
		}
		-- maps[188].npcs[8] = {script=0x05eb3, palette=0x0, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x07, speed=0x2, graphics=41, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x3, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(4, 24, -1),
			anim = anims[1+41],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc8", ...)
		}
		-- maps[188].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, y=0x14, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(9, 11, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc9", ...)
		}
		-- maps[188].npcs[10] = {script=0x05eb3, palette=0x6, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, y=0x0e, speed=0x2, graphics=18, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(9, 17, -1),
			anim = anims[1+18],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc10", ...)
		}
		-- maps[188].npcs[11] = {script=0x05eb3, palette=0x0, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x07, speed=0x2, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(4, 24, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc11", ...)
		}
		-- maps[188].npcs[12] = {script=0x26a29, palette=0x0, flag=0x34f, vramAddr=0x29, masterNPC=0x0a, masterOffset=0x3, isSlave=true, x=0x1a, y=0x14, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(26, 11, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map188_npc12", ...)
		}
		-- maps[188].npcs[13] = {script=0x26d1e, palette=0x3, flag=0x34f, vramAddr=0x1e, masterNPC=0x0d, masterOffset=0x3, isSlave=true, x=0x07, y=0x0b, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(7, 20, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 847,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map188_npc13", ...)
		}
		-- maps[188].npcs[14] = {script=0x05eb3, palette=0x4, flag=0x380, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x1e, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(26, 1, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 896,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc14", ...)
		}
		-- maps[188].npcs[15] = {script=0x05eb3, palette=0x4, flag=0x380, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x1f, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(25, 0, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 896,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc15", ...)
		}
		-- maps[188].npcs[16] = {script=0x05eb3, palette=0x4, flag=0x380, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1a, y=0x1f, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(26, 0, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 896,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc16", ...)
		}
		-- maps[188].npcs[17] = {script=0x05eb3, palette=0x4, flag=0x380, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1b, y=0x1f, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(27, 0, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 896,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc17", ...)
		}
		-- maps[188].npcs[18] = {script=0x05eb3, palette=0x4, flag=0x380, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x20, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(25, -1, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 896,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc18", ...)
		}
		-- maps[188].npcs[19] = {script=0x05eb3, palette=0x4, flag=0x380, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x20, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(28, -1, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 896,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc19", ...)
		}
		-- maps[188].npcs[20] = {script=0x05eb3, palette=0x4, flag=0x380, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x21, speed=0x2, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(24, -2, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 896,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map188_npc20", ...)
		}

		-- maps[188].doors[0] = {pos={x=4, y=7}, mapIndex=197, destFacingDir=0, unknown_3_6=0, dest={x=39, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 197,
				pos = {39, 18},
				dir = 0,
			},
		})

		-- maps[188].doors[1] = {pos={x=11, y=11}, mapIndex=194, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=12, y=39}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 194,
				pos = {12, 39},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[188].doors[2] = {pos={x=14, y=13}, mapIndex=194, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=21, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 194,
				pos = {21, 43},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[188].doors[3] = {pos={x=16, y=22}, mapIndex=191, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=17, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 191,
				pos = {17, 20},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[188].doors[4] = {pos={x=26, y=7}, mapIndex=195, destFacingDir=0, unknown_3_6=0, dest={x=38, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 195,
				pos = {38, 61},
				dir = 0,
			},
		})

		-- maps[188].doors[5] = {pos={x=26, y=4}, mapIndex=195, destFacingDir=2, unknown_3_6=0, dest={x=38, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 195,
				pos = {38, 53},
				dir = 2,
			},
		})

		-- maps[188].bigdoors[0] = {pos={x=1, y=31}, length=0x1e, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=27, y=41}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 0, 0),
			size = vec3(31, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {27, 41},
				dir = 2,
			},
		})

		-- maps[188].bigdoors[1] = {pos={x=0, y=8}, length=0x17, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=26, y=40}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(1, 24, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {26, 40},
				dir = 3,
			},
		})
	end,
}
