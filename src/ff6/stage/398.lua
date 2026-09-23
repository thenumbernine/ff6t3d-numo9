-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 398
return {
	name = "generated maps #398",
	originalName = nil,
	originalIndex = 398,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf00 >> 8),
	paletteOffset = 0xf00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[398].npcs[0] = {script=0x0536b, palette=0x4, flag=0x071, vramAddr=0x6b, masterNPC=0x13, masterOffset=0x2, x=0x08, y=0x08, speed=0x1, graphics=40, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 7, -1),
			anim = anims[1+40],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 113,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map398_npc0", ...)
		}
		-- maps[398].npcs[1] = {script=0x05762, palette=0x4, flag=0x069, vramAddr=0x62, masterNPC=0x17, masterOffset=0x2, x=0x0c, y=0x0b, speed=0x2, graphics=58, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(12, 4, -1),
			anim = anims[1+58],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 105,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map398_npc1", ...)
		}
		-- maps[398].npcs[2] = {script=0x05769, palette=0x4, flag=0x06a, vramAddr=0x69, masterNPC=0x17, masterOffset=0x2, x=0x0a, y=0x0d, speed=0x1, graphics=58, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(10, 2, -1),
			anim = anims[1+58],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 106,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map398_npc2", ...)
		}
		-- maps[398].npcs[3] = {script=0x05770, palette=0x4, flag=0x06b, vramAddr=0x70, masterNPC=0x17, masterOffset=0x2, x=0x0d, y=0x0d, speed=0x1, graphics=58, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(13, 2, -1),
			anim = anims[1+58],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 107,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map398_npc3", ...)
		}
		-- maps[398].npcs[4] = {script=0x05777, palette=0x4, flag=0x06c, vramAddr=0x77, masterNPC=0x17, masterOffset=0x2, x=0x0e, y=0x0b, speed=0x0, graphics=58, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(14, 4, -1),
			anim = anims[1+58],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 108,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map398_npc4", ...)
		}
		-- maps[398].npcs[5] = {script=0x055e9, palette=0x2, flag=0x09b, vramAddr=0x69, hflip=true, masterNPC=0x15, masterOffset=0x2, x=0x0d, y=0x06, speed=0x0, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(13, 9, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 155,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map398_npc5", ...)
		}

		-- maps[398].bigdoors[0] = {pos={x=0, y=1}, length=0x07, mapIndex=0x18c, destFacingDir=0x0, unknown_3_6=0x0, dest={x=8, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 14, 0),
			size = vec3(8, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 396,
				pos = {8, 12},
				dir = 0,
			},
		})
	end,
}
