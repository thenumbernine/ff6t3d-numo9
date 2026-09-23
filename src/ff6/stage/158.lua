-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 158 - MOBLIZ
return {
	name = "generated maps #158",
	originalName = "MOBLIZ",
	originalIndex = 158,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb00 >> 8),
	paletteOffset = 0xb00 & 0xff,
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
		-- maps[158].npcs[0] = {script=0x2707f, palette=0x4, flag=0x36f, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x15, y=0x0c, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(21, 19, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 879,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map158_npc0", ...)
		}
		-- maps[158].npcs[1] = {script=0x2707f, palette=0x4, flag=0x36f, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x19, y=0x0a, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(25, 21, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 879,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map158_npc1", ...)
		}
		-- maps[158].npcs[2] = {script=0x05eb3, palette=0x0, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x10, speed=0x3, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(16, 15, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map158_npc2", ...)
		}
		-- maps[158].npcs[3] = {script=0x05eb3, palette=0x0, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x10, speed=0x3, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(16, 15, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map158_npc3", ...)
		}
		-- maps[158].npcs[4] = {script=0x05eb3, palette=0x1, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x10, speed=0x1, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(16, 15, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map158_npc4", ...)
		}
		-- maps[158].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x10, speed=0x1, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(16, 15, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map158_npc5", ...)
		}
		-- maps[158].npcs[6] = {script=0x05eb3, palette=0x0, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x14, speed=0x3, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(6, 11, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map158_npc6", ...)
		}
		-- maps[158].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x14, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(6, 11, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map158_npc7", ...)
		}
		-- maps[158].npcs[8] = {script=0x05eb3, palette=0x4, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x14, speed=0x1, graphics=42, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(6, 11, -1),
			anim = anims[1+42],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map158_npc8", ...)
		}
		-- maps[158].npcs[9] = {script=0x05eb3, palette=0x6, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x11, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(11, 14, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map158_npc9", ...)
		}
		-- maps[158].npcs[10] = {script=0x05eb3, palette=0x6, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x12, speed=0x0, graphics=105, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(11, 13, -1),
			anim = anims[1+105],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map158_npc10", ...)
		}
		-- maps[158].npcs[11] = {script=0x05eb3, palette=0x6, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x13, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(11, 12, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map158_npc11", ...)
		}
		-- maps[158].npcs[12] = {script=0x05eb3, palette=0x7, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x0e, speed=0x2, graphics=18, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(11, 17, -1),
			anim = anims[1+18],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map158_npc12", ...)
		}
		-- maps[158].npcs[13] = {script=0x05eb3, palette=0x2, flag=0x36e, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x13, speed=0x2, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(6, 12, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 878,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map158_npc13", ...)
		}

		-- maps[158].treasures[0] = {pos={x=9, y=17}, flag=251, item="Fenix Down"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(9, 14, -1),
			treasureFlagIndex = 251,
			items = {items['Fenix Down']},
		})

		-- maps[158].touchTriggers[0] = {pos={x=27, y=15}, script={lo=17378, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map158_touch0", ...),
		})

		-- maps[158].touchTriggers[1] = {pos={x=27, y=16}, script={lo=17378, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map158_touch1", ...),
		})

		-- maps[158].doors[0] = {pos={x=16, y=16}, mapIndex=163, destFacingDir=0, unknown_3_6=0, dest={x=50, y=16}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 163,
				pos = {50, 16},
				dir = 0,
			},
		})

		-- maps[158].doors[1] = {pos={x=13, y=10}, mapIndex=162, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=29, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 162,
				pos = {29, 25},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[158].doors[2] = {pos={x=6, y=20}, mapIndex=165, destFacingDir=0, unknown_3_6=0, dest={x=11, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 165,
				pos = {11, 25},
				dir = 0,
			},
		})

		-- maps[158].bigdoors[0] = {pos={x=32, y=16}, length=0x0f, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=237, y=123}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 0, 0),
			size = vec3(1, 16, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {237, 123},
				dir = 1,
			},
		})

		-- maps[158].bigdoors[1] = {pos={x=21, y=31}, length=0x0b, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=237, y=136}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 0, 0),
			size = vec3(12, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {237, 136},
				dir = 2,
			},
		})
	end,
}
