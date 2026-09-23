-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 187
return {
	name = "generated maps #187",
	originalName = nil,
	originalIndex = 187,
	size = {32, 32},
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
		-- maps[187].npcs[0] = {script=0x08cbb, palette=0x1, flag=0x000, vramAddr=0x3b, hflip=true, masterNPC=0x0c, masterOffset=0x4, x=0x11, y=0x0f, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(17, 16, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map187_npc0", ...)
		}
		-- maps[187].npcs[1] = {script=0x0927e, palette=0x3, flag=0x077, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0f, y=0x0f, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 16, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 119,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map187_npc1", ...)
		}
		-- maps[187].npcs[2] = {script=0x0927e, palette=0x3, flag=0x077, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0f, y=0x10, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(15, 15, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 119,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map187_npc2", ...)
		}
		-- maps[187].npcs[3] = {script=0x0927e, palette=0x3, flag=0x077, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0f, y=0x11, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(15, 14, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 119,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map187_npc3", ...)
		}
		-- maps[187].npcs[4] = {script=0x0927e, palette=0x3, flag=0x077, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x0f, y=0x12, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(15, 13, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 119,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map187_npc4", ...)
		}
		-- maps[187].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x078, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x10, speed=0x1, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(17, 15, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 120,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map187_npc5", ...)
		}

		-- maps[187].touchTriggers[0] = {pos={x=17, y=4}, script={lo=37506, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map187_touch0", ...),
		})

		-- maps[187].bigdoors[0] = {pos={x=16, y=1}, length=0x02, mapIndex=0x0a9, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=14, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 30, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 169,
				pos = {14, 61},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
