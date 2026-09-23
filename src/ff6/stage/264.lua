-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 264
return {
	name = "generated maps #264",
	originalName = nil,
	originalIndex = 264,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc00 >> 8),
	paletteOffset = 0xc00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 104,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[264].npcs[0] = {script=0x00002, palette=0x6, flag=0x344, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x06, showRider_or_specialGraphics=true, y=0x01, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(6, 62, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map264_npc0", ...)
		}
		-- maps[264].npcs[1] = {script=0x32002, palette=0x6, flag=0x344, vramAddr=0x02, masterNPC=0x00, masterOffset=0x1, masterOffsetAxis=true, isSlave=true, x=0x06, showRider_or_specialGraphics=true, y=0x02, speed=0x1, graphics=119, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 61, -1),
			anim = anims[1+119],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map264_npc1", ...)
		}
		-- maps[264].npcs[2] = {script=0x34003, palette=0x6, flag=0x344, vramAddr=0x03, masterNPC=0x00, masterOffset=0x2, masterOffsetAxis=true, isSlave=true, x=0x06, showRider_or_specialGraphics=true, y=0x03, speed=0x1, graphics=128, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(6, 60, -1),
			anim = anims[1+128],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map264_npc2", ...)
		}
		-- maps[264].npcs[3] = {script=0x36012, palette=0x6, flag=0x344, vramAddr=0x12, masterNPC=0x00, masterOffset=0x3, masterOffsetAxis=true, isSlave=true, x=0x06, showRider_or_specialGraphics=true, y=0x04, speed=0x1, graphics=132, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(6, 59, -1),
			anim = anims[1+132],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map264_npc3", ...)
		}
		-- maps[264].npcs[4] = {script=0x27937, palette=0x3, flag=0x346, vramAddr=0x37, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x03, y=0x08, speed=0x1, graphics=72, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(3, 55, -1),
			anim = anims[1+72],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 838,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map264_npc4", ...)
		}
		-- maps[264].npcs[5] = {script=0x27992, palette=0x0, flag=0x346, vramAddr=0x12, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x09, y=0x06, speed=0x1, graphics=74, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x1}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(9, 57, -1),
			anim = anims[1+74],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 838,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map264_npc5", ...)
		}
		-- maps[264].npcs[6] = {script=0x279cd, palette=0x2, flag=0x347, vramAddr=0x4d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x03, y=0x08, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(3, 55, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 839,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map264_npc6", ...)
		}
		-- maps[264].npcs[7] = {script=0x279dd, palette=0x2, flag=0x348, vramAddr=0x5d, hflip=true, masterNPC=0x19, masterOffset=0x3, isSlave=true, x=0x09, y=0x06, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(9, 57, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 840,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map264_npc7", ...)
		}

		-- maps[264].touchTriggers[0] = {pos={x=6, y=6}, script={lo=30198, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 57, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map264_touch0", ...),
		})

		-- maps[264].doors[0] = {pos={x=3, y=5}, mapIndex=270, destFacingDir=0, unknown_3_6=0, dest={x=25, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 270,
				pos = {25, 14},
				dir = 0,
			},
		})

		-- maps[264].doors[1] = {pos={x=9, y=5}, mapIndex=269, destFacingDir=0, unknown_3_6=0, dest={x=44, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 269,
				pos = {44, 53},
				dir = 0,
			},
		})
	end,
}
