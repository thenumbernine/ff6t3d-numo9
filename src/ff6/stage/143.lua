-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 143
return {
	name = "generated maps #143",
	originalName = nil,
	originalIndex = 143,
	size = {128, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x700 >> 8),
	paletteOffset = 0x700 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[143].npcs[0] = {script=0x05eb3, palette=0x7, flag=0x243, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x60, y=0x05, speed=0x0, graphics=2, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(96, 10, -1),
			anim = anims[1+2],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 579,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map143_npc0", ...)
		}
		-- maps[143].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x243, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x65, y=0x05, speed=0x0, graphics=20, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(101, 10, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 579,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map143_npc1", ...)
		}
		-- maps[143].npcs[2] = {script=0x05eb3, palette=0x5, flag=0x200, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x6d, y=0x08, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(109, 7, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map143_npc2", ...)
		}
		-- maps[143].npcs[3] = {script=0x05eb3, palette=0x5, flag=0x200, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x42, y=0x08, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(66, 7, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map143_npc3", ...)
		}
		-- maps[143].npcs[4] = {script=0x05eb3, palette=0x5, flag=0x200, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2e, y=0x08, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(46, 7, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map143_npc4", ...)
		}
		-- maps[143].npcs[5] = {script=0x05eb3, palette=0x5, flag=0x200, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x32, y=0x08, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(50, 7, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map143_npc5", ...)
		}

		-- maps[143].touchTriggers[0] = {pos={x=38, y=8}, script={lo=37816, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map143_touch0", ...),
		})

		-- maps[143].touchTriggers[1] = {pos={x=88, y=8}, script={lo=37685, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(88, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map143_touch1", ...),
		})

		-- maps[143].doors[0] = {pos={x=59, y=8}, mapIndex=321, destFacingDir=1, unknown_3_6=0, dest={x=2, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(59, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 321,
				pos = {2, 8},
				dir = 1,
			},
		})

		-- maps[143].doors[1] = {pos={x=65, y=8}, mapIndex=321, destFacingDir=0, unknown_3_6=0, dest={x=26, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(65, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 321,
				pos = {26, 10},
				dir = 0,
			},
		})

		-- maps[143].doors[2] = {pos={x=75, y=8}, mapIndex=144, destFacingDir=1, unknown_3_6=0, dest={x=2, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 144,
				pos = {2, 7},
				dir = 1,
			},
		})

		-- maps[143].doors[3] = {pos={x=82, y=8}, mapIndex=144, destFacingDir=3, unknown_3_6=0, dest={x=29, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(82, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 144,
				pos = {29, 7},
				dir = 3,
			},
		})

		-- maps[143].doors[4] = {pos={x=91, y=8}, mapIndex=322, destFacingDir=1, unknown_3_6=0, dest={x=2, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(91, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 322,
				pos = {2, 7},
				dir = 1,
			},
		})

		-- maps[143].doors[5] = {pos={x=100, y=8}, mapIndex=322, destFacingDir=3, unknown_3_6=0, dest={x=29, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(100, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 322,
				pos = {29, 7},
				dir = 3,
			},
		})

		-- maps[143].doors[6] = {pos={x=48, y=8}, mapIndex=153, destFacingDir=0, unknown_3_6=0, dest={x=8, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 153,
				pos = {8, 11},
				dir = 0,
			},
		})
	end,
}
