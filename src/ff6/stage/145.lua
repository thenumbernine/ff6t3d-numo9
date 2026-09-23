-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 145
return {
	name = "generated maps #145",
	originalName = nil,
	originalIndex = 145,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
	randomBattleIndex = 70,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[145].npcs[0] = {script=0x1b265, palette=0x0, flag=0x209, vramAddr=0x65, masterNPC=0x12, masterOffset=0x5, masterOffsetAxis=true, x=0x03, y=0x06, speed=0x0, graphics=20, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(3, 9, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc0", ...)
		}
		-- maps[145].npcs[1] = {script=0x1b3b8, palette=0x0, flag=0x209, vramAddr=0x38, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x08, y=0x07, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(8, 8, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc1", ...)
		}
		-- maps[145].npcs[2] = {script=0x1b3c0, palette=0x0, flag=0x209, vramAddr=0x40, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x0e, y=0x09, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(14, 6, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc2", ...)
		}
		-- maps[145].npcs[3] = {script=0x1b3c7, palette=0x0, flag=0x209, vramAddr=0x47, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x14, y=0x06, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(20, 9, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc3", ...)
		}
		-- maps[145].npcs[4] = {script=0x1b3ce, palette=0x0, flag=0x209, vramAddr=0x4e, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x11, y=0x08, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(17, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc4", ...)
		}
		-- maps[145].npcs[5] = {script=0x1b3d5, palette=0x0, flag=0x209, vramAddr=0x55, hflip=true, masterNPC=0x13, masterOffset=0x5, masterOffsetAxis=true, x=0x0c, y=0x08, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(12, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 521,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc5", ...)
		}
		-- maps[145].npcs[6] = {script=0x1aadd, palette=0x0, flag=0x207, vramAddr=0x5d, hflip=true, masterNPC=0x0a, masterOffset=0x5, masterOffsetAxis=true, x=0x06, y=0x08, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(6, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc6", ...)
		}
		-- maps[145].npcs[7] = {script=0x1aae8, palette=0x0, flag=0x207, vramAddr=0x68, hflip=true, masterNPC=0x0a, masterOffset=0x5, masterOffsetAxis=true, x=0x17, y=0x06, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(23, 9, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc7", ...)
		}
		-- maps[145].npcs[8] = {script=0x1aaf3, palette=0x0, flag=0x206, vramAddr=0x73, hflip=true, masterNPC=0x0a, masterOffset=0x5, masterOffsetAxis=true, x=0x08, y=0x09, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(8, 6, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc8", ...)
		}
		-- maps[145].npcs[9] = {script=0x1acfe, palette=0x0, flag=0x206, vramAddr=0x7e, hflip=true, masterNPC=0x0c, masterOffset=0x5, masterOffsetAxis=true, x=0x0e, y=0x0a, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(14, 5, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc9", ...)
		}
		-- maps[145].npcs[10] = {script=0x1ad05, palette=0x0, flag=0x206, vramAddr=0x05, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x0c, y=0x08, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(12, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc10", ...)
		}
		-- maps[145].npcs[11] = {script=0x1ad13, palette=0x0, flag=0x207, vramAddr=0x13, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x0c, y=0x08, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(12, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 519,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc11", ...)
		}
		-- maps[145].npcs[12] = {script=0x1ad0c, palette=0x0, flag=0x206, vramAddr=0x0c, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x17, y=0x07, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(23, 8, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 518,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc12", ...)
		}
		-- maps[145].npcs[13] = {script=0x1ad44, palette=0x0, flag=0x267, vramAddr=0x44, masterNPC=0x0d, masterOffset=0x5, masterOffsetAxis=true, x=0x10, y=0x08, speed=0x0, graphics=20, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(16, 7, -1),
			anim = anims[1+20],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 615,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map145_npc13", ...)
		}

		-- maps[145].touchTriggers[0] = {pos={x=26, y=10}, script={lo=43558, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch0", ...),
		})

		-- maps[145].touchTriggers[1] = {pos={x=26, y=11}, script={lo=42844, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch1", ...),
		})

		-- maps[145].touchTriggers[2] = {pos={x=1, y=7}, script={lo=43716, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch2", ...),
		})

		-- maps[145].touchTriggers[3] = {pos={x=30, y=7}, script={lo=43695, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch3", ...),
		})

		-- maps[145].touchTriggers[4] = {pos={x=1, y=8}, script={lo=43716, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch4", ...),
		})

		-- maps[145].touchTriggers[5] = {pos={x=30, y=8}, script={lo=43695, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch5", ...),
		})

		-- maps[145].touchTriggers[6] = {pos={x=25, y=9}, script={lo=45977, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch6", ...),
		})

		-- maps[145].touchTriggers[7] = {pos={x=26, y=8}, script={lo=45977, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch7", ...),
		})

		-- maps[145].touchTriggers[8] = {pos={x=27, y=9}, script={lo=45977, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(27, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map145_touch8", ...),
		})
	end,
}
