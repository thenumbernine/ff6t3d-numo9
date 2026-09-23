-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 91
return {
	name = "generated maps #91",
	originalName = nil,
	originalIndex = 91,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x200 >> 8),
	paletteOffset = 0x200 & 0xff,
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
		-- maps[91].npcs[0] = {script=0x077d7, palette=0x1, flag=0x000, vramAddr=0x57, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x0e, y=0x09, speed=0x2, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(14, 6, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map91_npc0", ...)
		}
		-- maps[91].npcs[1] = {script=0x077d7, palette=0x1, flag=0x000, vramAddr=0x57, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x0f, y=0x0c, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 3, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map91_npc1", ...)
		}
		-- maps[91].npcs[2] = {script=0x0927e, palette=0x3, flag=0x0fe, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0b, y=0x0a, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(11, 5, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map91_npc2", ...)
		}
		-- maps[91].npcs[3] = {script=0x0927e, palette=0x3, flag=0x0fe, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0b, y=0x0b, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(11, 4, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map91_npc3", ...)
		}
		-- maps[91].npcs[4] = {script=0x0927e, palette=0x3, flag=0x0fe, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0b, y=0x0c, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(11, 3, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map91_npc4", ...)
		}
		-- maps[91].npcs[5] = {script=0x0927e, palette=0x3, flag=0x0fe, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0b, y=0x0d, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(11, 2, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map91_npc5", ...)
		}
		-- maps[91].npcs[6] = {script=0x05eb3, palette=0x1, flag=0x0fe, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x0b, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(13, 4, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 254,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map91_npc6", ...)
		}
		-- maps[91].npcs[7] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x09, speed=0x2, graphics=84, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(15, 6, -1),
			anim = anims[1+84],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map91_npc7", ...)
		}

		-- maps[91].touchTriggers[0] = {pos={x=7, y=1}, script={lo=32645, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map91_touch0", ...),
		})

		-- maps[91].touchTriggers[1] = {pos={x=8, y=1}, script={lo=32645, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map91_touch1", ...),
		})

		-- maps[91].touchTriggers[2] = {pos={x=9, y=1}, script={lo=32645, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map91_touch2", ...),
		})

		-- maps[91].touchTriggers[3] = {pos={x=12, y=9}, script={lo=30700, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map91_touch3", ...),
		})

		-- maps[91].touchTriggers[4] = {pos={x=13, y=9}, script={lo=30700, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map91_touch4", ...),
		})

		-- maps[91].bigdoors[0] = {pos={x=7, y=1}, length=0x02, mapIndex=0x04b, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=19, y=54}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 14, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {19, 54},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
