-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 407
return {
	name = "generated maps #407",
	originalName = nil,
	originalIndex = 407,
	size = {32, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x100 >> 8),
	paletteOffset = 0x100 & 0xff,
	randomBattleIndex = 145,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[407].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0a, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 53, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map407_npc0", ...)
		}
		-- maps[407].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x09, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 54, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map407_npc1", ...)
		}
		-- maps[407].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x08, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(15, 55, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map407_npc2", ...)
		}
		-- maps[407].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x09, speed=0x0, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(7, 54, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map407_npc3", ...)
		}
		-- maps[407].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x0a, speed=0x0, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(7, 53, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map407_npc4", ...)
		}
		-- maps[407].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x0b, speed=0x0, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(7, 52, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map407_npc5", ...)
		}
		-- maps[407].npcs[6] = {script=0x05eb3, palette=0x6, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x09, speed=0x0, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(6, 54, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map407_npc6", ...)
		}
		-- maps[407].npcs[7] = {script=0x05eb3, palette=0x6, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x0b, speed=0x0, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(6, 52, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map407_npc7", ...)
		}
		-- maps[407].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x39b, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0a, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(15, 53, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 923,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map407_npc8", ...)
		}

		-- maps[407].touchTriggers[0] = {pos={x=15, y=33}, script={lo=6740, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map407_touch0", ...),
		})

		-- maps[407].touchTriggers[1] = {pos={x=16, y=33}, script={lo=6752, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map407_touch1", ...),
		})

		-- maps[407].touchTriggers[2] = {pos={x=17, y=33}, script={lo=6721, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map407_touch2", ...),
		})

		-- maps[407].doors[0] = {pos={x=9, y=10}, mapIndex=406, destFacingDir=0, unknown_3_6=0, dest={x=8, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {8, 21},
				dir = 0,
			},
		})

		-- maps[407].doors[1] = {pos={x=11, y=10}, mapIndex=406, destFacingDir=0, unknown_3_6=0, dest={x=10, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {10, 21},
				dir = 0,
			},
		})

		-- maps[407].doors[2] = {pos={x=15, y=10}, mapIndex=406, destFacingDir=0, unknown_3_6=0, dest={x=10, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {10, 46},
				dir = 0,
			},
		})

		-- maps[407].doors[3] = {pos={x=19, y=11}, mapIndex=406, destFacingDir=0, unknown_3_6=0, dest={x=55, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 406,
				pos = {55, 11},
				dir = 0,
			},
		})

		-- maps[407].bigdoors[0] = {pos={x=14, y=47}, length=0x04, mapIndex=0x192, destFacingDir=0x2, unknown_3_6=0x0, dest={x=15, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 16, 0),
			size = vec3(5, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 402,
				pos = {15, 42},
				dir = 2,
			},
		})
	end,
}
