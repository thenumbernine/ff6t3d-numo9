-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 291
return {
	name = "generated maps #291",
	originalName = nil,
	originalIndex = 291,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf80 >> 8),
	paletteOffset = 0xf80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 221,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[291].npcs[0] = {script=0x00000, palette=0x7, flag=0x3bb, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x0b, showRider_or_specialGraphics=true, y=0x0a, speed=0x0, graphics=125, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(11, 53, -1),
			anim = anims[1+125],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc0", ...)
		}
		-- maps[291].npcs[1] = {script=0x32001, palette=0x7, flag=0x3bb, vramAddr=0x01, masterNPC=0x00, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x0, graphics=126, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+126],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc1", ...)
		}
		-- maps[291].npcs[2] = {script=0x34002, palette=0x7, flag=0x3bb, vramAddr=0x02, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x0, graphics=127, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+127],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc2", ...)
		}
		-- maps[291].npcs[3] = {script=0x00310, palette=0x7, flag=0x3bb, vramAddr=0x10, masterNPC=0x03, masterOffset=0x0, x=0x0c, showRider_or_specialGraphics=true, y=0x0a, speed=0x0, graphics=129, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(12, 53, -1),
			anim = anims[1+129],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc3", ...)
		}
		-- maps[291].npcs[4] = {script=0x32311, palette=0x7, flag=0x3bb, vramAddr=0x11, masterNPC=0x03, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x0, graphics=130, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+130],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc4", ...)
		}
		-- maps[291].npcs[5] = {script=0x34312, palette=0x7, flag=0x3bb, vramAddr=0x12, masterNPC=0x03, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x0, graphics=131, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+131],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc5", ...)
		}
		-- maps[291].npcs[6] = {script=0x00693, palette=0x7, flag=0x3bb, vramAddr=0x13, hflip=true, masterNPC=0x06, masterOffset=0x0, x=0x0d, showRider_or_specialGraphics=true, y=0x0a, speed=0x0, graphics=125, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(13, 53, -1),
			anim = anims[1+125],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc6", ...)
		}
		-- maps[291].npcs[7] = {script=0x32694, palette=0x7, flag=0x3bb, vramAddr=0x14, hflip=true, masterNPC=0x06, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x0, graphics=126, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+126],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc7", ...)
		}
		-- maps[291].npcs[8] = {script=0x34695, palette=0x7, flag=0x3bb, vramAddr=0x15, hflip=true, masterNPC=0x06, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x0, graphics=127, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+127],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 955,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map291_npc8", ...)
		}
		-- maps[291].npcs[9] = {script=0x05eb3, palette=0x6, flag=0x3ba, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x0c, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(12, 51, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 954,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map291_npc9", ...)
		}

		-- maps[291].touchTriggers[0] = {pos={x=12, y=14}, script={lo=6183, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map291_touch0", ...),
		})

		-- maps[291].touchTriggers[1] = {pos={x=12, y=12}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map291_touch1", ...),
		})

		-- maps[291].doors[0] = {pos={x=18, y=9}, mapIndex=354, destFacingDir=0, unknown_3_6=0, dest={x=12, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 354,
				pos = {12, 44},
				dir = 0,
			},
		})

		-- maps[291].doors[1] = {pos={x=18, y=16}, mapIndex=355, destFacingDir=2, unknown_3_6=0, dest={x=47, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {47, 9},
				dir = 2,
			},
		})

		-- maps[291].doors[2] = {pos={x=6, y=9}, mapIndex=355, destFacingDir=0, unknown_3_6=0, dest={x=64, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {64, 19},
				dir = 0,
			},
		})

		-- maps[291].doors[3] = {pos={x=6, y=16}, mapIndex=355, destFacingDir=2, unknown_3_6=0, dest={x=31, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {31, 9},
				dir = 2,
			},
		})

		-- maps[291].doors[4] = {pos={x=12, y=17}, mapIndex=355, destFacingDir=2, unknown_3_6=0, dest={x=39, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 46, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {39, 5},
				dir = 2,
			},
		})

		-- maps[291].doors[5] = {pos={x=12, y=4}, mapIndex=287, destFacingDir=0, unknown_3_6=0, dest={x=40, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 287,
				pos = {40, 32},
				dir = 0,
			},
		})
	end,
}
