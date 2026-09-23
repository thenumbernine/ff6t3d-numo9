-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 78 - CAFE
return {
	name = "generated maps #78",
	originalName = "CAFE",
	originalIndex = 78,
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
		-- maps[78].npcs[0] = {script=0x07c3a, palette=0x4, flag=0x005, vramAddr=0x3a, masterNPC=0x1c, masterOffset=0x3, x=0x24, y=0x28, speed=0x2, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(36, 23, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 5,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map78_npc0", ...)
		}
		-- maps[78].npcs[1] = {script=0x07d01, palette=0x4, flag=0x005, vramAddr=0x01, masterNPC=0x1d, masterOffset=0x3, x=0x24, y=0x29, speed=0x0, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(36, 22, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 5,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map78_npc1", ...)
		}
		-- maps[78].npcs[2] = {script=0x07d1d, palette=0x1, flag=0x079, vramAddr=0x1d, masterNPC=0x1d, masterOffset=0x3, x=0x1a, y=0x2a, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(26, 21, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 121,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map78_npc2", ...)
		}
		-- maps[78].npcs[3] = {script=0x07d2b, palette=0x0, flag=0x003, vramAddr=0x2b, masterNPC=0x1d, masterOffset=0x3, x=0x18, y=0x29, speed=0x1, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(24, 22, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map78_npc3", ...)
		}
		-- maps[78].npcs[4] = {script=0x07d4d, palette=0x3, flag=0x003, vramAddr=0x4d, masterNPC=0x1d, masterOffset=0x3, x=0x1e, y=0x2c, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(30, 19, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map78_npc4", ...)
		}
		-- maps[78].npcs[5] = {script=0x07d65, palette=0x0, flag=0x003, vramAddr=0x65, masterNPC=0x1d, masterOffset=0x3, x=0x1c, y=0x2a, speed=0x1, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(28, 21, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map78_npc5", ...)
		}
		-- maps[78].npcs[6] = {script=0x07d7d, palette=0x1, flag=0x007, vramAddr=0x7d, masterNPC=0x1d, masterOffset=0x3, x=0x4b, y=0x27, speed=0x2, graphics=19, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(75, 24, -1),
			anim = anims[1+19],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 7,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map78_npc6", ...)
		}
		-- maps[78].npcs[7] = {script=0x07d13, palette=0x0, flag=0x000, vramAddr=0x13, masterNPC=0x1d, masterOffset=0x3, x=0x26, y=0x28, speed=0x1, graphics=23, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(38, 23, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map78_npc7", ...)
		}
		-- maps[78].npcs[8] = {script=0x07e28, palette=0x1, flag=0x003, vramAddr=0x28, masterNPC=0x1e, masterOffset=0x3, x=0x51, y=0x11, speed=0x2, graphics=39, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(81, 46, -1),
			anim = anims[1+39],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 3,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map78_npc8", ...)
		}
		-- maps[78].npcs[9] = {script=0x07ed1, palette=0x1, flag=0x00c, vramAddr=0x51, hflip=true, masterNPC=0x1e, masterOffset=0x3, x=0x1e, y=0x2a, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(30, 21, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map78_npc9", ...)
		}
		-- maps[78].npcs[10] = {script=0x07edb, palette=0x1, flag=0x00c, vramAddr=0x5b, hflip=true, masterNPC=0x1e, masterOffset=0x3, x=0x1e, y=0x2c, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(30, 19, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map78_npc10", ...)
		}
		-- maps[78].npcs[11] = {script=0x07ee5, palette=0x1, flag=0x00c, vramAddr=0x65, hflip=true, masterNPC=0x1e, masterOffset=0x3, x=0x24, y=0x28, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(36, 23, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 12,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map78_npc11", ...)
		}
		-- maps[78].npcs[12] = {script=0x08085, palette=0x3, flag=0x07a, vramAddr=0x05, hflip=true, masterNPC=0x00, masterOffset=0x4, x=0x1c, y=0x27, speed=0x0, graphics=49, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(28, 24, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 122,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map78_npc12", ...)
		}
		-- maps[78].npcs[13] = {script=0x08089, palette=0x3, flag=0x07a, vramAddr=0x09, hflip=true, masterNPC=0x00, masterOffset=0x4, x=0x22, y=0x2a, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(34, 21, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 122,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map78_npc13", ...)
		}

		-- maps[78].touchTriggers[0] = {pos={x=26, y=53}, script={lo=32632, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map78_touch0", ...),
		})

		-- maps[78].doors[0] = {pos={x=28, y=36}, mapIndex=76, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=87, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 76,
				pos = {87, 20},
				dir = 0,
				showDestName = true,
			},
		})

		-- maps[78].doors[1] = {pos={x=33, y=46}, mapIndex=78, destFacingDir=3, unknown_3_6=0, dest={x=74, y=43}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 78,
				pos = {74, 43},
				dir = 3,
			},
		})

		-- maps[78].doors[2] = {pos={x=75, y=42}, mapIndex=78, destFacingDir=1, unknown_3_6=0, dest={x=34, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 78,
				pos = {34, 45},
				dir = 1,
			},
		})

		-- maps[78].doors[3] = {pos={x=26, y=53}, mapIndex=75, destFacingDir=2, unknown_3_6=0, dest={x=22, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 75,
				pos = {22, 44},
				dir = 2,
			},
		})
	end,
}
