-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 399
return {
	name = "generated maps #399",
	originalName = nil,
	originalIndex = 399,
	size = {16, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1600 >> 8),
	paletteOffset = 0x1600 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[399].npcs[0] = {script=0x054ba, palette=0x4, flag=0x070, vramAddr=0x3a, hflip=true, masterNPC=0x14, masterOffset=0x2, x=0x0a, y=0x09, speed=0x2, graphics=40, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(10, 22, -1),
			anim = anims[1+40],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 112,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map399_npc0", ...)
		}
		-- maps[399].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x0b, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(5, 20, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map399_npc1", ...)
		}
		-- maps[399].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x0b, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(5, 20, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map399_npc2", ...)
		}
		-- maps[399].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0d, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(4, 18, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map399_npc3", ...)
		}
		-- maps[399].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0d, speed=0x0, graphics=106, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(4, 18, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map399_npc4", ...)
		}

		-- maps[399].touchTriggers[0] = {pos={x=5, y=31}, script={lo=22009, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 0, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map399_touch0", ...),
		})

		-- maps[399].touchTriggers[1] = {pos={x=6, y=31}, script={lo=22009, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 0, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map399_touch1", ...),
		})

		-- maps[399].touchTriggers[2] = {pos={x=7, y=31}, script={lo=22009, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 0, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map399_touch2", ...),
		})

		-- maps[399].bigdoors[0] = {pos={x=4, y=31}, length=0x0c, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=73, y=231}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 0, 0),
			size = vec3(13, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {73, 231},
				dir = 2,
			},
		})
	end,
}
