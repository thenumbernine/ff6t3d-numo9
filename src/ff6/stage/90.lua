-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 90
return {
	name = "generated maps #90",
	originalName = nil,
	originalIndex = 90,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	wavyLayer3 = true,
	randomBattleIndex = 140,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[90].npcs[0] = {script=0x05eb3, palette=0x7, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2d, y=0x1b, speed=0x0, graphics=109, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(45, 36, -1),
			anim = anims[1+109],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map90_npc0", ...)
		}
		-- maps[90].npcs[1] = {script=0x0927e, palette=0x3, flag=0x07f, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x2f, y=0x20, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(47, 31, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 127,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map90_npc1", ...)
		}
		-- maps[90].npcs[2] = {script=0x0927e, palette=0x3, flag=0x07f, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x2e, y=0x1f, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(46, 32, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 127,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map90_npc2", ...)
		}
		-- maps[90].npcs[3] = {script=0x0927e, palette=0x3, flag=0x07f, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x2e, y=0x20, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(46, 31, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 127,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map90_npc3", ...)
		}
		-- maps[90].npcs[4] = {script=0x0927e, palette=0x3, flag=0x07f, vramAddr=0x7e, masterNPC=0x12, masterOffset=0x4, x=0x31, y=0x1f, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(49, 32, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 127,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map90_npc4", ...)
		}
		-- maps[90].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x07f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2f, y=0x23, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(47, 28, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 127,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map90_npc5", ...)
		}
		-- maps[90].npcs[6] = {script=0x05eb3, palette=0x4, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x30, y=0x22, speed=0x2, graphics=46, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(48, 29, -1),
			anim = anims[1+46],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map90_npc6", ...)
		}

		-- maps[90].treasures[0] = {pos={x=52, y=14}, flag=19, item="💍Hero Ring"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(52, 49, -1),
			treasureFlagIndex = 19,
			items = {items['💍Hero Ring']},
		})

		-- maps[90].touchTriggers[0] = {pos={x=47, y=29}, script={lo=30387, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map90_touch0", ...),
		})

		-- maps[90].touchTriggers[1] = {pos={x=47, y=25}, script={lo=30410, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map90_touch1", ...),
		})

		-- maps[90].touchTriggers[2] = {pos={x=55, y=31}, script={lo=30433, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map90_touch2", ...),
		})

		-- maps[90].doors[0] = {pos={x=41, y=14}, mapIndex=68, destFacingDir=2, unknown_3_6=0, dest={x=4, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 68,
				pos = {4, 5},
				dir = 2,
			},
		})

		-- maps[90].doors[1] = {pos={x=55, y=32}, mapIndex=68, destFacingDir=2, unknown_3_6=0, dest={x=10, y=3}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 68,
				pos = {10, 3},
				dir = 2,
			},
		})

		-- maps[90].doors[2] = {pos={x=47, y=24}, mapIndex=92, destFacingDir=0, unknown_3_6=0, dest={x=68, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 39, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 92,
				pos = {68, 12},
				dir = 0,
			},
		})
	end,
}
