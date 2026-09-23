-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 362
return {
	name = "generated maps #362",
	originalName = nil,
	originalIndex = 362,
	size = {16, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1500 >> 8),
	paletteOffset = 0x1500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[362].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x378, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x05, y=0x0b, speed=0x0, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(5, 20, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc0", ...)
		}
		-- maps[362].npcs[1] = {script=0x05eb3, palette=0x4, flag=0x378, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x0b, speed=0x0, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 20, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc1", ...)
		}
		-- maps[362].npcs[2] = {script=0x05eb3, palette=0x4, flag=0x378, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x0b, speed=0x0, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(7, 20, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc2", ...)
		}
		-- maps[362].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x379, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x0b, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(8, 20, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 889,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc3", ...)
		}
		-- maps[362].npcs[4] = {script=0x05eb3, palette=0x4, flag=0x378, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, y=0x0b, speed=0x0, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(9, 20, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc4", ...)
		}
		-- maps[362].npcs[5] = {script=0x05eb3, palette=0x4, flag=0x378, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x0b, speed=0x0, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(10, 20, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc5", ...)
		}
		-- maps[362].npcs[6] = {script=0x251f7, palette=0x3, flag=0x378, vramAddr=0x77, hflip=true, masterNPC=0x11, masterOffset=0x2, isSlave=true, x=0x01, y=0x05, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(1, 26, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc6", ...)
		}
		-- maps[362].npcs[7] = {script=0x251fb, palette=0x3, flag=0x378, vramAddr=0x7b, hflip=true, masterNPC=0x11, masterOffset=0x2, isSlave=true, x=0x0a, y=0x02, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(10, 29, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc7", ...)
		}
		-- maps[362].npcs[8] = {script=0x251ff, palette=0x3, flag=0x378, vramAddr=0x7f, hflip=true, masterNPC=0x11, masterOffset=0x2, isSlave=true, x=0x02, y=0x04, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(2, 27, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc8", ...)
		}
		-- maps[362].npcs[9] = {script=0x2522a, palette=0x3, flag=0x378, vramAddr=0x2a, masterNPC=0x12, masterOffset=0x2, isSlave=true, x=0x03, y=0x05, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(3, 26, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 888,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map362_npc9", ...)
		}

		-- maps[362].touchTriggers[0] = {pos={x=8, y=12}, script={lo=21109, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map362_touch0", ...),
		})

		-- maps[362].touchTriggers[1] = {pos={x=7, y=13}, script={lo=21038, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map362_touch1", ...),
		})

		-- maps[362].touchTriggers[2] = {pos={x=9, y=13}, script={lo=21064, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map362_touch2", ...),
		})

		-- maps[362].touchTriggers[3] = {pos={x=8, y=14}, script={lo=21090, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map362_touch3", ...),
		})

		-- maps[362].doors[0] = {pos={x=8, y=1}, mapIndex=363, destFacingDir=1, unknown_3_6=0, dest={x=8, y=28}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 363,
				pos = {8, 28},
				dir = 1,
			},
		})

		-- maps[362].bigdoors[0] = {pos={x=0, y=15}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=160, y=127}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 16, 0),
			size = vec3(16, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {160, 127},
				dir = 2,
			},
		})
	end,
}
