-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 157 - MOBLIZ
return {
	name = "generated maps #157",
	originalName = "MOBLIZ",
	originalIndex = 157,
	size = {32, 64},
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
		-- maps[157].npcs[0] = {script=0x2669b, palette=0x0, flag=0x353, vramAddr=0x1b, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x14, y=0x28, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(20, 23, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map157_npc0", ...)
		}
		-- maps[157].npcs[1] = {script=0x2669f, palette=0x1, flag=0x353, vramAddr=0x1f, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x11, y=0x13, speed=0x3, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(17, 44, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map157_npc1", ...)
		}
		-- maps[157].npcs[2] = {script=0x266a3, palette=0x1, flag=0x353, vramAddr=0x23, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x0e, y=0x24, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(14, 27, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc2", ...)
		}
		-- maps[157].npcs[3] = {script=0x266a7, palette=0x0, flag=0x353, vramAddr=0x27, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x05, y=0x0c, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(5, 51, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map157_npc3", ...)
		}
		-- maps[157].npcs[4] = {script=0x266b3, palette=0x0, flag=0x353, vramAddr=0x33, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x0c, y=0x23, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(12, 28, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc4", ...)
		}
		-- maps[157].npcs[5] = {script=0x266bb, palette=0x3, flag=0x353, vramAddr=0x3b, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x14, y=0x1a, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(20, 37, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc5", ...)
		}
		-- maps[157].npcs[6] = {script=0x266b7, palette=0x3, flag=0x353, vramAddr=0x37, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x05, y=0x24, speed=0x1, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(5, 27, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc6", ...)
		}
		-- maps[157].npcs[7] = {script=0x266c7, palette=0x1, flag=0x353, vramAddr=0x47, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x16, y=0x11, speed=0x0, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(22, 46, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map157_npc7", ...)
		}
		-- maps[157].npcs[8] = {script=0x266bf, palette=0x0, flag=0x353, vramAddr=0x3f, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x02, y=0x16, speed=0x0, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(2, 41, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map157_npc8", ...)
		}
		-- maps[157].npcs[9] = {script=0x266c3, palette=0x1, flag=0x353, vramAddr=0x43, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x09, y=0x14, speed=0x3, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(9, 43, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map157_npc9", ...)
		}
		-- maps[157].npcs[10] = {script=0x26755, palette=0x0, flag=0x353, vramAddr=0x55, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x0a, y=0x14, speed=0x3, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(10, 43, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map157_npc10", ...)
		}
		-- maps[157].npcs[11] = {script=0x26759, palette=0x1, flag=0x353, vramAddr=0x59, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x1d, y=0x17, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(29, 40, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc11", ...)
		}
		-- maps[157].npcs[12] = {script=0x05eb3, palette=0x4, flag=0x353, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x1, graphics=40, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(17, 49, -1),
			anim = anims[1+40],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc12", ...)
		}
		-- maps[157].npcs[13] = {script=0x266ab, palette=0x1, flag=0x353, vramAddr=0x2b, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x05, y=0x06, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(5, 57, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc13", ...)
		}
		-- maps[157].npcs[14] = {script=0x26761, palette=0x4, flag=0x353, vramAddr=0x61, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x12, y=0x13, speed=0x1, graphics=40, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(18, 44, -1),
			anim = anims[1+40],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc14", ...)
		}
		-- maps[157].npcs[15] = {script=0x266af, palette=0x4, flag=0x353, vramAddr=0x2f, hflip=true, masterNPC=0x06, masterOffset=0x3, isSlave=true, x=0x06, y=0x06, speed=0x1, graphics=42, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(6, 57, -1),
			anim = anims[1+42],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map157_npc15", ...)
		}
		-- maps[157].npcs[16] = {script=0x2707f, palette=0x4, flag=0x353, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x14, y=0x19, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(20, 38, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map157_npc16", ...)
		}

		-- maps[157].doors[0] = {pos={x=22, y=36}, mapIndex=160, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 160,
				pos = {23, 23},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[157].doors[1] = {pos={x=26, y=21}, mapIndex=164, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=29, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 164,
				pos = {29, 52},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[157].doors[2] = {pos={x=8, y=29}, mapIndex=161, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=10, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 161,
				pos = {10, 47},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[157].doors[3] = {pos={x=16, y=16}, mapIndex=163, destFacingDir=0, unknown_3_6=0, dest={x=50, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 163,
				pos = {50, 16},
				dir = 0,
			},
		})

		-- maps[157].doors[4] = {pos={x=13, y=10}, mapIndex=162, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=29, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 162,
				pos = {29, 25},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[157].doors[5] = {pos={x=6, y=20}, mapIndex=165, destFacingDir=0, unknown_3_6=0, dest={x=11, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 165,
				pos = {11, 25},
				dir = 0,
			},
		})

		-- maps[157].doors[6] = {pos={x=12, y=29}, mapIndex=161, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=23, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 161,
				pos = {23, 47},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[157].bigdoors[0] = {pos={x=0, y=42}, length=0x1f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=220, y=116}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 21, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {220, 116},
				dir = 2,
			},
		})

		-- maps[157].bigdoors[1] = {pos={x=32, y=41}, length=0x02, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=220, y=116}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 20, 0),
			size = vec3(1, 3, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {220, 116},
				dir = 1,
			},
		})
	end,
}
