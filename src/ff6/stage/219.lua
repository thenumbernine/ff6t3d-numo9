-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 219
return {
	name = "generated maps #219",
	originalName = nil,
	originalIndex = 219,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x900 >> 8),
	paletteOffset = 0x900 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[219].npcs[0] = {script=0x09f26, palette=0x1, flag=0x039, vramAddr=0x26, masterNPC=0x1f, masterOffset=0x4, x=0x2e, y=0x2a, speed=0x0, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(46, 21, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 57,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map219_npc0", ...)
		}
		-- maps[219].npcs[1] = {script=0x09fa2, palette=0x1, flag=0x05b, vramAddr=0x22, hflip=true, masterNPC=0x1f, masterOffset=0x4, x=0x2f, y=0x2a, speed=0x3, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(47, 21, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 91,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map219_npc1", ...)
		}
		-- maps[219].npcs[2] = {script=0x09d68, palette=0x2, flag=0x03a, vramAddr=0x68, masterNPC=0x1d, masterOffset=0x4, x=0x2f, y=0x2d, speed=0x2, graphics=55, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(47, 18, -1),
			anim = anims[1+55],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 58,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map219_npc2", ...)
		}
		-- maps[219].npcs[3] = {script=0x09dcf, palette=0x4, flag=0x03b, vramAddr=0x4f, hflip=true, masterNPC=0x1d, masterOffset=0x4, x=0x28, y=0x32, speed=0x1, graphics=44, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(40, 13, -1),
			anim = anims[1+44],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 59,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map219_npc3", ...)
		}
		-- maps[219].npcs[4] = {script=0x09e46, palette=0x2, flag=0x03c, vramAddr=0x46, masterNPC=0x1e, masterOffset=0x4, x=0x26, y=0x32, speed=0x1, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(38, 13, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 60,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map219_npc4", ...)
		}
		-- maps[219].npcs[5] = {script=0x05eb3, palette=0x2, flag=0x05a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2e, y=0x2a, speed=0x3, graphics=93, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(46, 21, -1),
			anim = anims[1+93],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 90,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map219_npc5", ...)
		}
		-- maps[219].npcs[6] = {script=0x09e68, palette=0x2, flag=0x03c, vramAddr=0x68, masterNPC=0x1e, masterOffset=0x4, x=0x0b, y=0x32, speed=0x1, graphics=55, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(11, 13, -1),
			anim = anims[1+55],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 60,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map219_npc6", ...)
		}
		-- maps[219].npcs[7] = {script=0x09e76, palette=0x2, flag=0x03c, vramAddr=0x76, masterNPC=0x1e, masterOffset=0x4, x=0x08, y=0x2f, speed=0x1, graphics=56, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(8, 16, -1),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 60,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map219_npc7", ...)
		}
		-- maps[219].npcs[8] = {script=0x09e84, palette=0x2, flag=0x03c, vramAddr=0x04, hflip=true, masterNPC=0x1e, masterOffset=0x4, x=0x05, y=0x0a, speed=0x1, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(5, 53, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 60,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map219_npc8", ...)
		}

		-- maps[219].doors[0] = {pos={x=36, y=15}, mapIndex=217, destFacingDir=2, unknown_3_6=0, dest={x=23, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 217,
				pos = {23, 21},
				dir = 2,
			},
		})

		-- maps[219].doors[1] = {pos={x=41, y=56}, mapIndex=217, destFacingDir=2, unknown_3_6=0, dest={x=55, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 217,
				pos = {55, 25},
				dir = 2,
			},
		})

		-- maps[219].doors[2] = {pos={x=18, y=33}, mapIndex=217, destFacingDir=2, unknown_3_6=0, dest={x=38, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 217,
				pos = {38, 47},
				dir = 2,
			},
		})

		-- maps[219].doors[3] = {pos={x=6, y=55}, mapIndex=217, destFacingDir=2, unknown_3_6=0, dest={x=46, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 217,
				pos = {46, 30},
				dir = 2,
			},
		})

		-- maps[219].doors[4] = {pos={x=5, y=16}, mapIndex=217, destFacingDir=2, unknown_3_6=0, dest={x=26, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 217,
				pos = {26, 42},
				dir = 2,
			},
		})
	end,
}
