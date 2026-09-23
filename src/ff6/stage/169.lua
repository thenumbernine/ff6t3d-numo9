-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 169 - NIKEAH
return {
	name = "generated maps #169",
	originalName = "NIKEAH",
	originalIndex = 169,
	size = {32, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x180 >> 8),
	paletteOffset = 0x180 & 0xff,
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
		-- maps[169].npcs[0] = {script=0x08f4a, palette=0x1, flag=0x000, vramAddr=0x4a, masterNPC=0x0f, masterOffset=0x4, x=0x18, y=0x27, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(24, 24, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map169_npc0", ...)
		}
		-- maps[169].npcs[1] = {script=0x08f23, palette=0x1, flag=0x000, vramAddr=0x23, masterNPC=0x0f, masterOffset=0x4, x=0x11, y=0x2a, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(17, 21, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map169_npc1", ...)
		}
		-- maps[169].npcs[2] = {script=0x08f2f, palette=0x0, flag=0x000, vramAddr=0x2f, masterNPC=0x0f, masterOffset=0x4, x=0x17, y=0x34, speed=0x1, graphics=38, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(23, 11, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map169_npc2", ...)
		}
		-- maps[169].npcs[3] = {script=0x08f3e, palette=0x1, flag=0x000, vramAddr=0x3e, masterNPC=0x0f, masterOffset=0x4, x=0x1a, y=0x2f, speed=0x1, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(26, 16, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map169_npc3", ...)
		}
		-- maps[169].npcs[4] = {script=0x08f56, palette=0x1, flag=0x000, vramAddr=0x56, masterNPC=0x0f, masterOffset=0x4, x=0x13, y=0x2b, speed=0x1, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(19, 20, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map169_npc4", ...)
		}
		-- maps[169].npcs[5] = {script=0x08f64, palette=0x1, flag=0x000, vramAddr=0x64, masterNPC=0x0f, masterOffset=0x4, x=0x16, y=0x39, speed=0x0, graphics=24, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(22, 6, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map169_npc5", ...)
		}
		-- maps[169].npcs[6] = {script=0x08f72, palette=0x1, flag=0x000, vramAddr=0x72, masterNPC=0x0f, masterOffset=0x4, x=0x09, y=0x2f, speed=0x0, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(9, 16, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map169_npc6", ...)
		}
		-- maps[169].npcs[7] = {script=0x08f80, palette=0x3, flag=0x000, vramAddr=0x00, hflip=true, masterNPC=0x0f, masterOffset=0x4, x=0x0f, y=0x2e, speed=0x1, graphics=37, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(15, 17, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map169_npc7", ...)
		}
		-- maps[169].npcs[8] = {script=0x08f8e, palette=0x2, flag=0x000, vramAddr=0x0e, hflip=true, masterNPC=0x0f, masterOffset=0x4, x=0x15, y=0x33, speed=0x3, graphics=38, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(21, 12, -1),
			anim = anims[1+38],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map169_npc8", ...)
		}
		-- maps[169].npcs[9] = {script=0x08f9c, palette=0x3, flag=0x000, vramAddr=0x1c, hflip=true, masterNPC=0x0f, masterOffset=0x4, x=0x0f, y=0x22, speed=0x0, graphics=36, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(15, 29, -1),
			anim = anims[1+36],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map169_npc9", ...)
		}
		-- maps[169].npcs[10] = {script=0x091da, palette=0x1, flag=0x076, vramAddr=0x5a, hflip=true, masterNPC=0x11, masterOffset=0x4, x=0x14, y=0x2e, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(20, 17, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 118,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map169_npc10", ...)
		}
		-- maps[169].npcs[11] = {script=0x05eb3, palette=0x3, flag=0x075, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x3a, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(15, 5, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 117,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map169_npc11", ...)
		}
		-- maps[169].npcs[12] = {script=0x05eb3, palette=0x3, flag=0x075, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x37, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(0, 8, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 117,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map169_npc12", ...)
		}
		-- maps[169].npcs[13] = {script=0x05eb3, palette=0x3, flag=0x075, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x37, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(0, 8, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 117,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map169_npc13", ...)
		}
		-- maps[169].npcs[14] = {script=0x05eb3, palette=0x3, flag=0x075, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x37, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(0, 8, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 117,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map169_npc14", ...)
		}

		-- maps[169].doors[0] = {pos={x=19, y=31}, mapIndex=171, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 171,
				pos = {44, 52},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[169].doors[1] = {pos={x=16, y=54}, mapIndex=172, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=26, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 172,
				pos = {26, 37},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[169].bigdoors[0] = {pos={x=0, y=0}, length=0x3f, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=116, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 0),
			size = vec3(1, 64, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {116, 61},
				dir = 3,
			},
		})

		-- maps[169].bigdoors[1] = {pos={x=31, y=0}, length=0x2f, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=119, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 16, 0),
			size = vec3(1, 48, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {119, 61},
				dir = 1,
			},
		})

		-- maps[169].bigdoors[2] = {pos={x=13, y=63}, length=0x02, mapIndex=0x0bb, destFacingDir=0x2, unknown_3_6=0x0, dest={x=17, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 0, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 187,
				pos = {17, 2},
				dir = 2,
			},
		})

		-- maps[169].bigdoors[3] = {pos={x=23, y=20}, length=0x02, mapIndex=0x0ad, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=88, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 43, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 173,
				pos = {88, 46},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
