-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 217 - ESPERVILLE
return {
	name = "generated maps #217",
	originalName = "ESPERVILLE",
	originalIndex = 217,
	size = {64, 64},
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
		-- maps[217].npcs[0] = {script=0x09d36, palette=0x4, flag=0x037, vramAddr=0x36, masterNPC=0x1d, masterOffset=0x4, x=0x20, y=0x0b, speed=0x2, graphics=45, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(32, 52, -1),
			anim = anims[1+45],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 55,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map217_npc0", ...)
		}
		-- maps[217].npcs[1] = {script=0x09eb2, palette=0x1, flag=0x038, vramAddr=0x32, hflip=true, masterNPC=0x1e, masterOffset=0x4, x=0x20, y=0x0b, speed=0x0, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(32, 52, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 56,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map217_npc1", ...)
		}
		-- maps[217].npcs[2] = {script=0x09e92, palette=0x2, flag=0x03d, vramAddr=0x12, hflip=true, masterNPC=0x1e, masterOffset=0x4, x=0x22, y=0x1a, speed=0x1, graphics=56, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(34, 37, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 61,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map217_npc2", ...)
		}
		-- maps[217].npcs[3] = {script=0x09ea0, palette=0x2, flag=0x03d, vramAddr=0x20, hflip=true, masterNPC=0x1e, masterOffset=0x4, x=0x1c, y=0x1e, speed=0x1, graphics=55, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(28, 33, -1),
			anim = anims[1+55],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 61,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map217_npc3", ...)
		}
		-- maps[217].npcs[4] = {script=0x09eae, palette=0x2, flag=0x03d, vramAddr=0x2e, hflip=true, masterNPC=0x1e, masterOffset=0x4, x=0x25, y=0x26, speed=0x3, graphics=55, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(37, 25, -1),
			anim = anims[1+55],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 61,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map217_npc4", ...)
		}
		-- maps[217].npcs[5] = {script=0x09e3e, palette=0x4, flag=0x03e, vramAddr=0x3e, masterNPC=0x1e, masterOffset=0x4, x=0x17, y=0x18, speed=0x1, graphics=44, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(23, 39, -1),
			anim = anims[1+44],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 62,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map217_npc5", ...)
		}
		-- maps[217].npcs[6] = {script=0x05eb3, palette=0x3, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x20, y=0x06, speed=0x1, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(32, 57, -1),
			anim = anims[1+22],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map217_npc6", ...)
		}
		-- maps[217].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x07, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(33, 56, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map217_npc7", ...)
		}
		-- maps[217].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x07, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(33, 56, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map217_npc8", ...)
		}
		-- maps[217].npcs[9] = {script=0x09e42, palette=0x4, flag=0x05c, vramAddr=0x42, masterNPC=0x1e, masterOffset=0x4, x=0x20, y=0x12, speed=0x1, graphics=44, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(32, 45, -1),
			anim = anims[1+44],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 92,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map217_npc9", ...)
		}

		-- maps[217].bigdoors[0] = {pos={x=38, y=46}, length=0x01, mapIndex=0x0db, destFacingDir=0x0, unknown_3_6=0x0, dest={x=18, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 17, 0),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 219,
				pos = {18, 32},
				dir = 0,
			},
		})

		-- maps[217].bigdoors[1] = {pos={x=22, y=19}, length=0x02, mapIndex=0x0db, destFacingDir=0x0, unknown_3_6=0x0, dest={x=36, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 44, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 219,
				pos = {36, 14},
				dir = 0,
			},
		})

		-- maps[217].bigdoors[2] = {pos={x=25, y=41}, length=0x02, mapIndex=0x0db, destFacingDir=0x0, unknown_3_6=0x0, dest={x=5, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 22, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 219,
				pos = {5, 15},
				dir = 0,
			},
		})

		-- maps[217].bigdoors[3] = {pos={x=45, y=29}, length=0x02, mapIndex=0x0db, destFacingDir=0x0, unknown_3_6=0x0, dest={x=6, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(45, 34, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 219,
				pos = {6, 54},
				dir = 0,
			},
		})

		-- maps[217].bigdoors[4] = {pos={x=54, y=24}, length=0x02, mapIndex=0x0db, destFacingDir=0x0, unknown_3_6=0x0, dest={x=41, y=55}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(54, 39, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 219,
				pos = {41, 55},
				dir = 0,
			},
		})

		-- maps[217].bigdoors[5] = {pos={x=32, y=6}, length=0x01, mapIndex=0x0da, destFacingDir=0x0, unknown_3_6=0x0, dest={x=56, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 57, 0),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 218,
				pos = {56, 49},
				dir = 0,
			},
		})
	end,
}
