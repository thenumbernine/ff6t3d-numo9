-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 121 - DOMA CASTLE
return {
	name = "generated maps #121",
	originalName = "DOMA CASTLE",
	originalIndex = 121,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x100 >> 8),
	paletteOffset = 0x100 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[121].npcs[0] = {script=0x1a382, palette=0x0, flag=0x20c, vramAddr=0x02, hflip=true, masterNPC=0x03, masterOffset=0x5, masterOffsetAxis=true, x=0x1c, y=0x13, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(28, 44, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 524,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc0", ...)
		}
		-- maps[121].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x20c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x29, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(28, 22, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 524,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc1", ...)
		}
		-- maps[121].npcs[2] = {script=0x05eb3, palette=0x0, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x29, y=0x2a, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(41, 21, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc2", ...)
		}
		-- maps[121].npcs[3] = {script=0x05eb3, palette=0x0, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x23, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(33, 28, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc3", ...)
		}
		-- maps[121].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x22, y=0x23, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(34, 28, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc4", ...)
		}
		-- maps[121].npcs[5] = {script=0x05eb3, palette=0x0, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x1a, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(39, 37, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc5", ...)
		}
		-- maps[121].npcs[6] = {script=0x05eb3, palette=0x0, flag=0x20c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x1d, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(16, 34, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 524,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc6", ...)
		}
		-- maps[121].npcs[7] = {script=0x05eb3, palette=0x0, flag=0x211, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x20, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(10, 31, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 529,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc7", ...)
		}
		-- maps[121].npcs[8] = {script=0x05eb3, palette=0x0, flag=0x20b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1b, y=0x32, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(27, 13, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 523,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc8", ...)
		}
		-- maps[121].npcs[9] = {script=0x05eb3, palette=0x0, flag=0x20b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x1d, speed=0x0, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(17, 34, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 523,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map121_npc9", ...)
		}

		-- maps[121].doors[0] = {pos={x=28, y=12}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=51, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {51, 30},
				dir = 0,
			},
		})

		-- maps[121].doors[1] = {pos={x=28, y=31}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=10, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {10, 49},
				dir = 0,
			},
		})

		-- maps[121].doors[2] = {pos={x=37, y=11}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=17, y=38}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {17, 38},
				dir = 0,
			},
		})

		-- maps[121].doors[3] = {pos={x=50, y=37}, mapIndex=123, destFacingDir=0, unknown_3_6=0, dest={x=28, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 123,
				pos = {28, 54},
				dir = 0,
			},
		})

		-- maps[121].bigdoors[0] = {pos={x=16, y=63}, length=0x1f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=156, y=85}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 0, 0),
			size = vec3(32, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {156, 85},
				dir = 2,
			},
		})
	end,
}
