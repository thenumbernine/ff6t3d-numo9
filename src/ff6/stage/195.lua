-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 195
return {
	name = "generated maps #195",
	originalName = nil,
	originalIndex = 195,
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
		-- maps[195].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x25, y=0x0b, speed=0x1, graphics=41, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(37, 52, -1),
			anim = anims[1+41],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map195_npc0", ...)
		}
		-- maps[195].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x350, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x2a, speed=0x0, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(16, 21, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 848,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc1", ...)
		}
		-- maps[195].npcs[2] = {script=0x26d78, palette=0x1, flag=0x38e, vramAddr=0x78, masterNPC=0x0d, masterOffset=0x3, isSlave=true, x=0x09, y=0x37, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(9, 8, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 910,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map195_npc2", ...)
		}
		-- maps[195].npcs[3] = {script=0x26d91, palette=0x0, flag=0x38e, vramAddr=0x11, hflip=true, masterNPC=0x0d, masterOffset=0x3, isSlave=true, x=0x08, y=0x39, speed=0x0, graphics=41, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(8, 6, -1),
			anim = anims[1+41],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 910,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc3", ...)
		}
		-- maps[195].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc4", ...)
		}
		-- maps[195].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=105, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+105],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc5", ...)
		}
		-- maps[195].npcs[6] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc6", ...)
		}
		-- maps[195].npcs[7] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc7", ...)
		}
		-- maps[195].npcs[8] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=105, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+105],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc8", ...)
		}
		-- maps[195].npcs[9] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc9", ...)
		}
		-- maps[195].npcs[10] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=104, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+104],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc10", ...)
		}
		-- maps[195].npcs[11] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=105, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+105],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc11", ...)
		}
		-- maps[195].npcs[12] = {script=0x05eb3, palette=0x6, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x0, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map195_npc12", ...)
		}
		-- maps[195].npcs[13] = {script=0x05eb3, palette=0x2, flag=0x387, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 903,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map195_npc13", ...)
		}
		-- maps[195].npcs[14] = {script=0x23300, palette=0x1, flag=0x38f, vramAddr=0x00, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x0a, y=0x37, speed=0x1, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(10, 8, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 911,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map195_npc14", ...)
		}

		-- maps[195].treasures[0] = {pos={x=37, y=53}, flag=65, item="🪖Green Beret"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(37, 10, -1),
			treasureFlagIndex = 65,
			items = {items['🪖Green Beret']},
		})

		-- maps[195].touchTriggers[0] = {pos={x=38, y=62}, script={lo=26981, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map195_touch0", ...),
		})

		-- maps[195].touchTriggers[1] = {pos={x=38, y=51}, script={lo=26994, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map195_touch1", ...),
		})

		-- maps[195].touchTriggers[2] = {pos={x=13, y=56}, script={lo=27953, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(13, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map195_touch2", ...),
		})

		-- maps[195].doors[0] = {pos={x=32, y=58}, mapIndex=195, destFacingDir=3, unknown_3_6=0, dest={x=14, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 195,
				pos = {14, 56},
				dir = 3,
			},
		})

		-- maps[195].doors[1] = {pos={x=15, y=55}, mapIndex=195, destFacingDir=1, unknown_3_6=0, dest={x=33, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 195,
				pos = {33, 57},
				dir = 1,
			},
		})

		-- maps[195].doors[2] = {pos={x=38, y=62}, mapIndex=188, destFacingDir=2, unknown_3_6=0, dest={x=26, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 1, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 188,
				pos = {26, 9},
				dir = 2,
			},
		})

		-- maps[195].doors[3] = {pos={x=38, y=51}, mapIndex=188, destFacingDir=0, unknown_3_6=0, dest={x=26, y=3}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 188,
				pos = {26, 3},
				dir = 0,
			},
		})
	end,
}
