-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 240
return {
	name = "generated maps #240",
	originalName = nil,
	originalIndex = 240,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x880 >> 8),
	paletteOffset = 0x880 & 0xff,
	randomBattleIndex = 108,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[240].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x3a3, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x35, showRider_or_specialGraphics=true, y=0x0d, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(53, 50, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 931,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			eventVehicle = vehicleNames[2],
			onAct = |...| npcAct("map240_npc0", ...)
		}
		-- maps[240].npcs[1] = {script=0x18002, palette=0x6, flag=0x3a3, vramAddr=0x02, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x40, showRider_or_specialGraphics=true, y=0x0c, speed=0x1, graphics=139, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(64, 51, -1),
			anim = anims[1+139],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 931,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map240_npc1", ...)
		}
		-- maps[240].npcs[2] = {script=0x18003, palette=0x6, flag=0x3a3, vramAddr=0x03, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x40, showRider_or_specialGraphics=true, y=0x0d, speed=0x1, graphics=141, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(64, 50, -1),
			anim = anims[1+141],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 931,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map240_npc2", ...)
		}
		-- maps[240].npcs[3] = {script=0x18004, palette=0x6, flag=0x3a3, vramAddr=0x04, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x41, showRider_or_specialGraphics=true, y=0x0c, speed=0x1, graphics=140, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(65, 51, -1),
			anim = anims[1+140],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 931,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map240_npc3", ...)
		}
		-- maps[240].npcs[4] = {script=0x18005, palette=0x6, flag=0x3a3, vramAddr=0x05, masterNPC=0x00, masterOffset=0x4, masterOffsetAxis=true, x=0x41, showRider_or_specialGraphics=true, y=0x0d, speed=0x1, graphics=142, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(65, 50, -1),
			anim = anims[1+142],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 931,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map240_npc4", ...)
		}
		-- maps[240].npcs[5] = {script=0x05eb3, palette=0x5, flag=0x344, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map240_npc5", ...)
		}
		-- maps[240].npcs[6] = {script=0x05eb3, palette=0x5, flag=0x344, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map240_npc6", ...)
		}
		-- maps[240].npcs[7] = {script=0x05eb3, palette=0x5, flag=0x344, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(0, 63, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map240_npc7", ...)
		}
		-- maps[240].npcs[8] = {script=0x05eb3, palette=0x4, flag=0x344, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x32, y=0x32, speed=0x3, graphics=9, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(50, 13, -1),
			anim = anims[1+9],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map240_npc8", ...)
		}
		-- maps[240].npcs[9] = {script=0x05eb3, palette=0x6, flag=0x3ae, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3a, y=0x07, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(58, 56, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 942,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map240_npc9", ...)
		}

		-- maps[240].touchTriggers[0] = {pos={x=52, y=39}, script={lo=33111, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map240_touch0", ...),
		})

		-- maps[240].touchTriggers[1] = {pos={x=52, y=40}, script={lo=33151, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map240_touch1", ...),
		})

		-- maps[240].touchTriggers[2] = {pos={x=52, y=41}, script={lo=33131, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map240_touch2", ...),
		})

		-- maps[240].touchTriggers[3] = {pos={x=58, y=7}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(58, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map240_touch3", ...),
		})

		-- maps[240].bigdoors[0] = {pos={x=57, y=2}, length=0x02, mapIndex=0x106, showDestName=true, destFacingDir=0x0, unknown_3_6=0x0, dest={x=28, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 61, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 262,
				pos = {28, 8},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
