-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 371
return {
	name = "generated maps #371",
	originalName = nil,
	originalIndex = 371,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[371].npcs[0] = {script=0x05eb3, palette=0x5, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0e, speed=0x2, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 49, -1),
			anim = anims[1+31],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 545,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map371_npc0", ...)
		}
		-- maps[371].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x221, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x13, y=0x0e, speed=0x2, graphics=8, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(19, 49, -1),
			anim = anims[1+8],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 545,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map371_npc1", ...)
		}
		-- maps[371].npcs[2] = {script=0x05eb3, palette=0x3, flag=0x201, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0f, speed=0x2, graphics=87, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(15, 48, -1),
			anim = anims[1+87],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map371_npc2", ...)
		}
		-- maps[371].npcs[3] = {script=0x1f29a, palette=0x3, flag=0x201, vramAddr=0x1a, hflip=true, masterNPC=0x12, masterOffset=0x7, masterOffsetAxis=true, x=0x10, y=0x10, speed=0x2, graphics=87, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(16, 47, -1),
			anim = anims[1+87],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map371_npc3", ...)
		}
		-- maps[371].npcs[4] = {script=0x1f296, palette=0x3, flag=0x201, vramAddr=0x16, hflip=true, masterNPC=0x12, masterOffset=0x7, masterOffsetAxis=true, x=0x0e, y=0x10, speed=0x2, graphics=87, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(14, 47, -1),
			anim = anims[1+87],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map371_npc4", ...)
		}
		-- maps[371].npcs[5] = {script=0x1f29e, palette=0x5, flag=0x201, vramAddr=0x1e, hflip=true, masterNPC=0x12, masterOffset=0x7, masterOffsetAxis=true, x=0x0f, y=0x0f, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(15, 48, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map371_npc5", ...)
		}

		-- maps[371].touchTriggers[0] = {pos={x=15, y=22}, script={lo=61349, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map371_touch0", ...),
		})

		-- maps[371].touchTriggers[1] = {pos={x=15, y=20}, script={lo=61800, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map371_touch1", ...),
		})

		-- maps[371].doors[0] = {pos={x=10, y=9}, mapIndex=375, destFacingDir=1, unknown_3_6=0, dest={x=3, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 375,
				pos = {3, 45},
				dir = 1,
			},
		})

		-- maps[371].doors[1] = {pos={x=19, y=14}, mapIndex=375, destFacingDir=0, unknown_3_6=0, dest={x=53, y=61}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(19, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 375,
				pos = {53, 61},
				dir = 0,
			},
		})
	end,
}
