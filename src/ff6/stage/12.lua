-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 12
return {
	name = "generated maps #12",
	originalName = nil,
	originalIndex = 12,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xd00 >> 8),
	paletteOffset = 0xd00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[12].npcs[0] = {script=0x03f13, palette=0x2, flag=0x088, vramAddr=0x13, masterNPC=0x1f, masterOffset=0x1, x=0x15, y=0x31, speed=0x1, graphics=0, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(21, 14, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 136,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc0", ...)
		}
		-- maps[12].npcs[1] = {script=0x03f1b, palette=0x1, flag=0x089, vramAddr=0x1b, masterNPC=0x1f, masterOffset=0x1, x=0x0f, y=0x37, speed=0x1, graphics=1, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 8, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 137,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc1", ...)
		}
		-- maps[12].npcs[2] = {script=0x03f23, palette=0x4, flag=0x08b, vramAddr=0x23, masterNPC=0x1f, masterOffset=0x1, x=0x35, y=0x23, speed=0x1, graphics=2, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(53, 28, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 139,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc2", ...)
		}
		-- maps[12].npcs[3] = {script=0x03f2b, palette=0x4, flag=0x08a, vramAddr=0x2b, masterNPC=0x1f, masterOffset=0x1, x=0x1b, y=0x36, speed=0x1, graphics=3, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(27, 9, -1),
			anim = anims[1+3],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 138,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc3", ...)
		}
		-- maps[12].npcs[4] = {script=0x03f33, palette=0x0, flag=0x08c, vramAddr=0x33, masterNPC=0x1f, masterOffset=0x1, x=0x17, y=0x38, speed=0x1, graphics=4, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(23, 7, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 140,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc4", ...)
		}
		-- maps[12].npcs[5] = {script=0x03f3b, palette=0x0, flag=0x08d, vramAddr=0x3b, masterNPC=0x1f, masterOffset=0x1, x=0x15, y=0x36, speed=0x1, graphics=5, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(21, 9, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 141,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc5", ...)
		}
		-- maps[12].npcs[6] = {script=0x03f43, palette=0x0, flag=0x08e, vramAddr=0x43, masterNPC=0x1f, masterOffset=0x1, x=0x12, y=0x35, speed=0x1, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(18, 10, -1),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 142,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc6", ...)
		}
		-- maps[12].npcs[7] = {script=0x03f4b, palette=0x3, flag=0x08f, vramAddr=0x4b, masterNPC=0x1f, masterOffset=0x1, x=0x0b, y=0x34, speed=0x0, graphics=7, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(11, 11, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 143,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map12_npc7", ...)
		}
		-- maps[12].npcs[8] = {script=0x03f53, palette=0x3, flag=0x090, vramAddr=0x53, masterNPC=0x1f, masterOffset=0x1, x=0x0a, y=0x31, speed=0x1, graphics=8, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(10, 14, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 144,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc8", ...)
		}
		-- maps[12].npcs[9] = {script=0x03f5b, palette=0x4, flag=0x091, vramAddr=0x5b, masterNPC=0x1f, masterOffset=0x1, x=0x24, y=0x21, speed=0x1, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(36, 30, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 145,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc9", ...)
		}
		-- maps[12].npcs[10] = {script=0x03f63, palette=0x5, flag=0x092, vramAddr=0x63, masterNPC=0x1f, masterOffset=0x1, x=0x0d, y=0x31, speed=0x2, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(13, 14, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 146,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map12_npc10", ...)
		}
		-- maps[12].npcs[11] = {script=0x03f6b, palette=0x3, flag=0x093, vramAddr=0x6b, masterNPC=0x1f, masterOffset=0x1, x=0x38, y=0x21, speed=0x2, graphics=11, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(56, 30, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 147,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map12_npc11", ...)
		}
		-- maps[12].npcs[12] = {script=0x03f73, palette=0x3, flag=0x094, vramAddr=0x73, masterNPC=0x1f, masterOffset=0x1, x=0x06, y=0x34, speed=0x1, graphics=12, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(6, 11, -1),
			anim = anims[1+12],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 148,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc12", ...)
		}
		-- maps[12].npcs[13] = {script=0x03f7b, palette=0x5, flag=0x095, vramAddr=0x7b, masterNPC=0x1f, masterOffset=0x1, x=0x06, y=0x33, speed=0x1, graphics=13, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(6, 12, -1),
			anim = anims[1+13],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 149,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc13", ...)
		}
		-- maps[12].npcs[14] = {script=0x23510, palette=0x0, flag=0x000, vramAddr=0x10, masterNPC=0x15, masterOffset=0x1, isSlave=true, x=0x14, y=0x2d, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(20, 18, -1),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map12_npc14", ...)
		}

		-- maps[12].doors[0] = {pos={x=17, y=43}, mapIndex=11, destFacingDir=3, unknown_3_6=0, dest={x=23, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 11,
				pos = {23, 8},
				dir = 3,
			},
		})

		-- maps[12].doors[1] = {pos={x=23, y=44}, mapIndex=12, destFacingDir=0, unknown_3_6=0, dest={x=36, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 12,
				pos = {36, 37},
				dir = 0,
			},
		})

		-- maps[12].doors[2] = {pos={x=36, y=38}, mapIndex=12, destFacingDir=2, unknown_3_6=0, dest={x=23, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 12,
				pos = {23, 45},
				dir = 2,
			},
		})

		-- maps[12].doors[3] = {pos={x=8, y=53}, mapIndex=12, destFacingDir=0, unknown_3_6=0, dest={x=50, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 12,
				pos = {50, 27},
				dir = 0,
			},
		})

		-- maps[12].doors[4] = {pos={x=50, y=26}, mapIndex=12, destFacingDir=0, unknown_3_6=0, dest={x=8, y=52}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 37, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 12,
				pos = {8, 52},
				dir = 0,
			},
		})
	end,
}
