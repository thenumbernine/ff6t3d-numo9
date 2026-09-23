-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 165
return {
	name = "generated maps #165",
	originalName = nil,
	originalIndex = 165,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1200 >> 8),
	paletteOffset = 0x1200 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[165].npcs[0] = {script=0x2675d, palette=0x1, flag=0x353, vramAddr=0x5d, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x0f, y=0x2f, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 16, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map165_npc0", ...)
		}
		-- maps[165].npcs[1] = {script=0x26878, palette=0x1, flag=0x353, vramAddr=0x78, masterNPC=0x08, masterOffset=0x3, isSlave=true, x=0x0f, y=0x0e, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 49, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 851,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map165_npc1", ...)
		}
		-- maps[165].npcs[2] = {script=0x26768, palette=0x3, flag=0x354, vramAddr=0x68, masterNPC=0x07, masterOffset=0x3, isSlave=true, x=0x0a, y=0x0b, speed=0x0, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(10, 52, -1),
			anim = anims[1+89],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 852,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map165_npc2", ...)
		}
		-- maps[165].npcs[3] = {script=0x2707f, palette=0x4, flag=0x374, vramAddr=0x7f, masterNPC=0x10, masterOffset=0x3, isSlave=true, x=0x0c, y=0x19, speed=0x2, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(12, 38, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 884,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map165_npc3", ...)
		}
		-- maps[165].npcs[4] = {script=0x24b47, palette=0x1, flag=0x374, vramAddr=0x47, masterNPC=0x0b, masterOffset=0x2, isSlave=true, x=0x0e, y=0x10, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(14, 47, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 884,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map165_npc4", ...)
		}

		-- maps[165].touchTriggers[0] = {pos={x=11, y=26}, script={lo=20658, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map165_touch0", ...),
		})

		-- maps[165].touchTriggers[1] = {pos={x=11, y=24}, script={lo=19212, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map165_touch1", ...),
		})

		-- maps[165].touchTriggers[2] = {pos={x=7, y=17}, script={lo=19241, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map165_touch2", ...),
		})

		-- maps[165].doors[0] = {pos={x=18, y=39}, mapIndex=163, destFacingDir=1, unknown_3_6=0, dest={x=44, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 163,
				pos = {44, 21},
				dir = 1,
			},
		})

		-- maps[165].doors[1] = {pos={x=10, y=43}, mapIndex=154, destFacingDir=0, unknown_3_6=0, dest={x=52, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 154,
				pos = {52, 58},
				dir = 0,
			},
		})
	end,
}
