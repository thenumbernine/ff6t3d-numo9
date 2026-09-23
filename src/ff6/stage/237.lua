-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 237 - OPERA HOUSE
return {
	name = "generated maps #237",
	originalName = "OPERA HOUSE",
	originalIndex = 237,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x300 >> 8),
	paletteOffset = 0x300 & 0xff,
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
		-- maps[237].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x055, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x75, y=0x04, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(117, 59, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 85,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map237_npc0", ...)
		}
		-- maps[237].npcs[1] = {script=0x0b455, palette=0x1, flag=0x000, vramAddr=0x55, masterNPC=0x14, masterOffset=0x5, x=0x76, y=0x1d, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(118, 34, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map237_npc1", ...)
		}
		-- maps[237].npcs[2] = {script=0x0ae15, palette=0x4, flag=0x040, vramAddr=0x15, masterNPC=0x0e, masterOffset=0x5, x=0x3c, y=0x30, speed=0x2, graphics=43, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(60, 15, -1),
			anim = anims[1+43],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 64,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map237_npc2", ...)
		}
		-- maps[237].npcs[3] = {script=0x0ae0d, palette=0x4, flag=0x032, vramAddr=0x0d, masterNPC=0x0e, masterOffset=0x5, x=0x3b, y=0x2c, speed=0x2, graphics=43, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(59, 19, -1),
			anim = anims[1+43],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 50,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map237_npc3", ...)
		}
		-- maps[237].npcs[4] = {script=0x0adf1, palette=0x1, flag=0x041, vramAddr=0x71, hflip=true, masterNPC=0x0d, masterOffset=0x5, x=0x3c, y=0x30, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(60, 15, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 65,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map237_npc4", ...)
		}
		-- maps[237].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4d, y=0x27, speed=0x0, graphics=94, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(77, 24, -1),
			anim = anims[1+94],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map237_npc5", ...)
		}
		-- maps[237].npcs[6] = {script=0x05eb3, palette=0x5, flag=0x042, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x47, y=0x20, speed=0x2, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(71, 31, -1),
			anim = anims[1+31],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 66,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map237_npc6", ...)
		}
		-- maps[237].npcs[7] = {script=0x0bf3e, palette=0x3, flag=0x066, vramAddr=0x3e, masterNPC=0x1f, masterOffset=0x5, x=0x48, y=0x22, speed=0x3, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(72, 29, -1),
			anim = anims[1+89],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 102,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map237_npc7", ...)
		}
		-- maps[237].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x36, y=0x27, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(54, 24, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map237_npc8", ...)
		}
		-- maps[237].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x42, y=0x27, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(66, 24, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map237_npc9", ...)
		}
		-- maps[237].npcs[10] = {script=0x0adff, palette=0x1, flag=0x086, vramAddr=0x7f, hflip=true, masterNPC=0x0d, masterOffset=0x5, x=0x3c, y=0x29, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(60, 22, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 134,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map237_npc10", ...)
		}

		-- maps[237].touchTriggers[0] = {pos={x=72, y=30}, script={lo=24392, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(72, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map237_touch0", ...),
		})

		-- maps[237].touchTriggers[1] = {pos={x=48, y=30}, script={lo=24425, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map237_touch1", ...),
		})

		-- maps[237].doors[0] = {pos={x=60, y=52}, mapIndex=511, destFacingDir=2, unknown_3_6=0, dest={x=45, y=154}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {45, 154},
				dir = 2,
			},
		})

		-- maps[237].doors[1] = {pos={x=82, y=32}, mapIndex=238, destFacingDir=0, unknown_3_6=0, dest={x=100, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(82, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 238,
				pos = {100, 22},
				dir = 0,
			},
		})

		-- maps[237].doors[2] = {pos={x=117, y=15}, mapIndex=233, destFacingDir=2, unknown_3_6=0, dest={x=4, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(117, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 233,
				pos = {4, 26},
				dir = 2,
			},
		})

		-- maps[237].doors[3] = {pos={x=114, y=37}, mapIndex=233, destFacingDir=2, unknown_3_6=0, dest={x=28, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(114, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 233,
				pos = {28, 26},
				dir = 2,
			},
		})
	end,
}
