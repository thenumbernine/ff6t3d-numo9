-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 209 - OWZER'S HOUSE
return {
	name = "generated maps #209",
	originalName = "OWZER'S HOUSE",
	originalIndex = 209,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[209].npcs[0] = {script=0x09337, palette=0x4, flag=0x02f, vramAddr=0x37, masterNPC=0x13, masterOffset=0x4, x=0x75, y=0x13, speed=0x2, graphics=43, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(117, 44, -1),
			anim = anims[1+43],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 47,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map209_npc0", ...)
		}
		-- maps[209].npcs[1] = {script=0x093ef, palette=0x0, flag=0x000, vramAddr=0x6f, hflip=true, masterNPC=0x13, masterOffset=0x4, x=0x7c, y=0x0e, speed=0x3, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(124, 49, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map209_npc1", ...)
		}
		-- maps[209].npcs[2] = {script=0x093fa, palette=0x3, flag=0x031, vramAddr=0x7a, hflip=true, masterNPC=0x13, masterOffset=0x4, x=0x76, y=0x19, speed=0x0, graphics=89, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(118, 38, -1),
			anim = anims[1+89],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 49,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map209_npc2", ...)
		}
		-- maps[209].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x192, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x63, y=0x15, speed=0x0, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(99, 42, -1),
			anim = anims[1+22],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 402,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map209_npc3", ...)
		}
		-- maps[209].npcs[4] = {script=0x05eb3, palette=0x5, flag=0x1f2, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x63, y=0x15, speed=0x0, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(99, 42, -1),
			anim = anims[1+31],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 498,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map209_npc4", ...)
		}

		-- maps[209].treasures[0] = {pos={x=125, y=11}, flag=66, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(125, 52, -1),
			treasureFlagIndex = 66,
			items = {items['Tincture']},
		})

		-- maps[209].touchTriggers[0] = {pos={x=99, y=30}, script={lo=18350, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch0", ...),
		})

		-- maps[209].touchTriggers[1] = {pos={x=111, y=18}, script={lo=18420, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 45, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch1", ...),
		})

		-- maps[209].touchTriggers[2] = {pos={x=111, y=25}, script={lo=18500, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch2", ...),
		})

		-- maps[209].touchTriggers[3] = {pos={x=105, y=29}, script={lo=18512, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(105, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch3", ...),
		})

		-- maps[209].touchTriggers[4] = {pos={x=105, y=22}, script={lo=18524, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(105, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch4", ...),
		})

		-- maps[209].touchTriggers[5] = {pos={x=99, y=16}, script={lo=18548, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch5", ...),
		})

		-- maps[209].touchTriggers[6] = {pos={x=105, y=15}, script={lo=18536, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(105, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch6", ...),
		})

		-- maps[209].touchTriggers[7] = {pos={x=99, y=23}, script={lo=19280, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 40, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch7", ...),
		})

		-- maps[209].touchTriggers[8] = {pos={x=114, y=11}, script={lo=18294, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(114, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch8", ...),
		})

		-- maps[209].touchTriggers[9] = {pos={x=118, y=14}, script={lo=18736, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(118, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch9", ...),
		})

		-- maps[209].touchTriggers[10] = {pos={x=116, y=17}, script={lo=18579, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map209_touch10", ...),
		})

		-- maps[209].doors[0] = {pos={x=118, y=29}, mapIndex=198, destFacingDir=2, unknown_3_6=0, dest={x=16, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(118, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 198,
				pos = {16, 14},
				dir = 2,
			},
		})

		-- maps[209].doors[1] = {pos={x=99, y=29}, mapIndex=207, destFacingDir=0, unknown_3_6=0, dest={x=127, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(99, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 207,
				pos = {127, 51},
				dir = 0,
			},
		})
	end,
}
