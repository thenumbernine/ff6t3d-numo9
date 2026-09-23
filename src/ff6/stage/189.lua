-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 189 - KOHLINGEN
return {
	name = "generated maps #189",
	originalName = "KOHLINGEN",
	originalIndex = 189,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb00 >> 8),
	paletteOffset = 0xb00 & 0xff,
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
		-- maps[189].npcs[0] = {script=0x23b11, palette=0x3, flag=0x37e, vramAddr=0x11, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x16, y=0x15, speed=0x1, graphics=36, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(22, 10, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 894,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map189_npc0", ...)
		}
		-- maps[189].npcs[1] = {script=0x23ba2, palette=0x1, flag=0x37e, vramAddr=0x22, hflip=true, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x12, y=0x19, speed=0x1, graphics=52, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(18, 6, -1),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 894,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map189_npc1", ...)
		}
		-- maps[189].npcs[2] = {script=0x23bc4, palette=0x1, flag=0x37e, vramAddr=0x44, hflip=true, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x0e, y=0x07, speed=0x0, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(14, 24, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 894,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map189_npc2", ...)
		}
		-- maps[189].npcs[3] = {script=0x23bc8, palette=0x0, flag=0x37e, vramAddr=0x48, hflip=true, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x0d, y=0x06, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(13, 25, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 894,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map189_npc3", ...)
		}
		-- maps[189].npcs[4] = {script=0x23bcc, palette=0x3, flag=0x37e, vramAddr=0x4c, hflip=true, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x06, y=0x17, speed=0x0, graphics=36, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(6, 8, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 894,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map189_npc4", ...)
		}
		-- maps[189].npcs[5] = {script=0x23bda, palette=0x0, flag=0x37e, vramAddr=0x5a, hflip=true, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x0c, y=0x10, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(12, 15, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 894,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map189_npc5", ...)
		}
		-- maps[189].npcs[6] = {script=0x23bde, palette=0x0, flag=0x37e, vramAddr=0x5e, hflip=true, masterNPC=0x1b, masterOffset=0x1, isSlave=true, x=0x0a, y=0x11, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(10, 14, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 894,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map189_npc6", ...)
		}
		-- maps[189].npcs[7] = {script=0x0bf3e, palette=0x0, flag=0x09d, vramAddr=0x3e, masterNPC=0x1f, masterOffset=0x5, x=0x0e, y=0x06, speed=0x3, graphics=90, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(14, 25, -1),
			anim = anims[1+90],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 157,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map189_npc7", ...)
		}
		-- maps[189].npcs[8] = {script=0x23510, palette=0x0, flag=0x3b6, vramAddr=0x10, masterNPC=0x15, masterOffset=0x1, isSlave=true, x=0x09, y=0x11, speed=0x2, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(9, 14, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 950,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map189_npc8", ...)
		}

		-- maps[189].touchTriggers[0] = {pos={x=14, y=6}, script={lo=15330, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map189_touch0", ...),
		})

		-- maps[189].doors[0] = {pos={x=4, y=7}, mapIndex=197, destFacingDir=0, unknown_3_6=0, dest={x=39, y=18}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 197,
				pos = {39, 18},
				dir = 0,
			},
		})

		-- maps[189].doors[1] = {pos={x=11, y=11}, mapIndex=194, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=12, y=39}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 194,
				pos = {12, 39},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[189].doors[2] = {pos={x=14, y=13}, mapIndex=194, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=21, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 194,
				pos = {21, 43},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[189].doors[3] = {pos={x=16, y=22}, mapIndex=191, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=17, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 191,
				pos = {17, 20},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[189].doors[4] = {pos={x=26, y=7}, mapIndex=195, destFacingDir=0, unknown_3_6=0, dest={x=38, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 195,
				pos = {38, 61},
				dir = 0,
			},
		})

		-- maps[189].doors[5] = {pos={x=26, y=4}, mapIndex=195, destFacingDir=2, unknown_3_6=0, dest={x=38, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 195,
				pos = {38, 53},
				dir = 2,
			},
		})

		-- maps[189].bigdoors[0] = {pos={x=1, y=31}, length=0x1e, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=38, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 0, 0),
			size = vec3(31, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {38, 46},
				dir = 2,
			},
		})

		-- maps[189].bigdoors[1] = {pos={x=0, y=8}, length=0x17, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=37, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(1, 24, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {37, 45},
				dir = 3,
			},
		})
	end,
}
