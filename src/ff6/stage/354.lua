-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 354
return {
	name = "generated maps #354",
	originalName = nil,
	originalIndex = 354,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf80 >> 8),
	paletteOffset = 0xf80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 226,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[354].npcs[0] = {script=0x08000, palette=0x7, flag=0x3b1, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x0b, showRider_or_specialGraphics=true, y=0x1d, speed=0x0, graphics=155, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(11, 34, -1),
			anim = anims[1+155],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 945,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map354_npc0", ...)
		}
		-- maps[354].npcs[1] = {script=0x08002, palette=0x7, flag=0x3b1, vramAddr=0x02, masterNPC=0x00, masterOffset=0x4, x=0x0b, showRider_or_specialGraphics=true, y=0x1f, speed=0x0, graphics=158, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(11, 32, -1),
			anim = anims[1+158],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 945,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map354_npc1", ...)
		}
		-- maps[354].npcs[2] = {script=0x08004, palette=0x7, flag=0x3b1, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, x=0x0c, showRider_or_specialGraphics=true, y=0x1f, speed=0x0, graphics=159, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(12, 32, -1),
			anim = anims[1+159],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 945,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map354_npc2", ...)
		}
		-- maps[354].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x3b9, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x1f, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(12, 32, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 953,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map354_npc3", ...)
		}
		-- maps[354].npcs[4] = {script=0x21906, palette=0x4, flag=0x3b4, vramAddr=0x06, masterNPC=0x19, masterOffset=0x0, isSlave=true, x=0x52, y=0x21, speed=0x3, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(82, 30, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 948,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map354_npc4", ...)
		}

		-- maps[354].touchTriggers[0] = {pos={x=11, y=32}, script={lo=5910, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map354_touch0", ...),
		})

		-- maps[354].touchTriggers[1] = {pos={x=12, y=32}, script={lo=5910, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map354_touch1", ...),
		})

		-- maps[354].touchTriggers[2] = {pos={x=13, y=32}, script={lo=5910, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map354_touch2", ...),
		})

		-- maps[354].touchTriggers[3] = {pos={x=12, y=31}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map354_touch3", ...),
		})

		-- maps[354].doors[0] = {pos={x=55, y=41}, mapIndex=337, destFacingDir=2, unknown_3_6=0, dest={x=5, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 337,
				pos = {5, 27},
				dir = 2,
			},
		})

		-- maps[354].doors[1] = {pos={x=51, y=45}, mapIndex=335, destFacingDir=2, unknown_3_6=0, dest={x=77, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(51, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 335,
				pos = {77, 32},
				dir = 2,
			},
		})

		-- maps[354].doors[2] = {pos={x=63, y=41}, mapIndex=337, destFacingDir=2, unknown_3_6=0, dest={x=11, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(63, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 337,
				pos = {11, 27},
				dir = 2,
			},
		})

		-- maps[354].doors[3] = {pos={x=67, y=45}, mapIndex=354, destFacingDir=2, unknown_3_6=0, dest={x=87, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(67, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 354,
				pos = {87, 32},
				dir = 2,
			},
		})

		-- maps[354].doors[4] = {pos={x=12, y=45}, mapIndex=291, destFacingDir=2, unknown_3_6=0, dest={x=18, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 291,
				pos = {18, 11},
				dir = 2,
			},
		})

		-- maps[354].doors[5] = {pos={x=82, y=43}, mapIndex=293, destFacingDir=2, unknown_3_6=0, dest={x=52, y=4}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(82, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 293,
				pos = {52, 4},
				dir = 2,
			},
		})

		-- maps[354].doors[6] = {pos={x=87, y=31}, mapIndex=354, destFacingDir=0, unknown_3_6=0, dest={x=67, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(87, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 354,
				pos = {67, 44},
				dir = 0,
			},
		})

		-- maps[354].doors[7] = {pos={x=12, y=29}, mapIndex=411, destFacingDir=0, unknown_3_6=0, dest={x=115, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 411,
				pos = {115, 47},
				dir = 0,
			},
		})
	end,
}
