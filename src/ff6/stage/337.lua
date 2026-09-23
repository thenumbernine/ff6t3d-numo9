-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 337
return {
	name = "generated maps #337",
	originalName = nil,
	originalIndex = 337,
	size = {16, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe80 >> 8),
	paletteOffset = 0xe80 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[337].npcs[0] = {script=0x14007, palette=0x4, flag=0x3a4, vramAddr=0x07, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x04, showRider_or_specialGraphics=true, y=0x0c, speed=0x2, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(4, 19, -1),
			anim = anims[1+117],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map337_npc0", ...)
		}
		-- maps[337].npcs[1] = {script=0x14007, palette=0x4, flag=0x3a4, vramAddr=0x07, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x0c, showRider_or_specialGraphics=true, y=0x0c, speed=0x2, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(12, 19, -1),
			anim = anims[1+117],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map337_npc1", ...)
		}
		-- maps[337].npcs[2] = {script=0x214f4, palette=0x4, flag=0x3a5, vramAddr=0x74, hflip=true, masterNPC=0x14, masterOffset=0x0, isSlave=true, x=0x04, y=0x07, speed=0x2, graphics=97, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(4, 24, -1),
			anim = anims[1+97],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 933,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map337_npc2", ...)
		}
		-- maps[337].npcs[3] = {script=0x21548, palette=0x4, flag=0x3a7, vramAddr=0x48, masterNPC=0x15, masterOffset=0x0, isSlave=true, x=0x0c, y=0x07, speed=0x2, graphics=97, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(12, 24, -1),
			anim = anims[1+97],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 935,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map337_npc3", ...)
		}
		-- maps[337].npcs[4] = {script=0x05eb3, palette=0x4, flag=0x3aa, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x04, y=0x0c, speed=0x2, graphics=97, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(4, 19, -1),
			anim = anims[1+97],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 938,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map337_npc4", ...)
		}
		-- maps[337].npcs[5] = {script=0x05eb3, palette=0x4, flag=0x3ab, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x0c, speed=0x2, graphics=97, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(12, 19, -1),
			anim = anims[1+97],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 939,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map337_npc5", ...)
		}
		-- maps[337].npcs[6] = {script=0x214f0, palette=0x5, flag=0x3a6, vramAddr=0x70, hflip=true, masterNPC=0x14, masterOffset=0x0, isSlave=true, x=0x08, y=0x0b, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(8, 20, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 934,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map337_npc6", ...)
		}
		-- maps[337].npcs[7] = {script=0x14007, palette=0x4, flag=0x3a4, vramAddr=0x07, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, x=0x08, showRider_or_specialGraphics=true, y=0x06, speed=0x2, graphics=117, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(8, 25, -1),
			anim = anims[1+117],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 932,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map337_npc7", ...)
		}

		-- maps[337].touchTriggers[0] = {pos={x=4, y=12}, script={lo=5295, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map337_touch0", ...),
		})

		-- maps[337].touchTriggers[1] = {pos={x=12, y=12}, script={lo=5310, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map337_touch1", ...),
		})

		-- maps[337].touchTriggers[2] = {pos={x=8, y=6}, script={lo=5804, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map337_touch2", ...),
		})

		-- maps[337].doors[0] = {pos={x=8, y=31}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=29, y=38}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 0, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {29, 38},
				dir = 2,
			},
		})

		-- maps[337].doors[1] = {pos={x=8, y=4}, mapIndex=355, destFacingDir=0, unknown_3_6=0, dest={x=39, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {39, 19},
				dir = 0,
			},
		})

		-- maps[337].doors[2] = {pos={x=8, y=11}, mapIndex=355, destFacingDir=0, unknown_3_6=0, dest={x=39, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {39, 19},
				dir = 0,
			},
		})

		-- maps[337].doors[3] = {pos={x=2, y=5}, mapIndex=355, destFacingDir=0, unknown_3_6=0, dest={x=31, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(2, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {31, 17},
				dir = 0,
			},
		})

		-- maps[337].doors[4] = {pos={x=4, y=5}, mapIndex=355, destFacingDir=0, unknown_3_6=0, dest={x=35, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {35, 17},
				dir = 0,
			},
		})

		-- maps[337].doors[5] = {pos={x=14, y=5}, mapIndex=355, destFacingDir=0, unknown_3_6=0, dest={x=47, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {47, 17},
				dir = 0,
			},
		})

		-- maps[337].doors[6] = {pos={x=12, y=5}, mapIndex=355, destFacingDir=0, unknown_3_6=0, dest={x=43, y=17}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 355,
				pos = {43, 17},
				dir = 0,
			},
		})

		-- maps[337].doors[7] = {pos={x=5, y=26}, mapIndex=354, destFacingDir=0, unknown_3_6=0, dest={x=55, y=40}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 354,
				pos = {55, 40},
				dir = 0,
			},
		})

		-- maps[337].doors[8] = {pos={x=11, y=26}, mapIndex=354, destFacingDir=0, unknown_3_6=0, dest={x=63, y=40}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 354,
				pos = {63, 40},
				dir = 0,
			},
		})
	end,
}
