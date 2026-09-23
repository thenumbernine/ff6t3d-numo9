-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 330
return {
	name = "generated maps #330",
	originalName = nil,
	originalIndex = 330,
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
		-- maps[330].npcs[0] = {script=0x260ae, palette=0x1, flag=0x35e, vramAddr=0x2e, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x25, y=0x19, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(37, 38, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc0", ...)
		}
		-- maps[330].npcs[1] = {script=0x2607a, palette=0x1, flag=0x35e, vramAddr=0x7a, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x0e, y=0x14, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(14, 43, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 862,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc1", ...)
		}
		-- maps[330].npcs[2] = {script=0x2608e, palette=0x1, flag=0x361, vramAddr=0x0e, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x08, y=0x0a, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(8, 53, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc2", ...)
		}
		-- maps[330].npcs[3] = {script=0x2608e, palette=0x1, flag=0x361, vramAddr=0x0e, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x0a, y=0x0a, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(10, 53, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc3", ...)
		}
		-- maps[330].npcs[4] = {script=0x2608e, palette=0x1, flag=0x361, vramAddr=0x0e, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x0b, y=0x0a, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(11, 53, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc4", ...)
		}
		-- maps[330].npcs[5] = {script=0x2608e, palette=0x1, flag=0x361, vramAddr=0x0e, hflip=true, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x0d, y=0x0a, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(13, 53, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc5", ...)
		}
		-- maps[330].npcs[6] = {script=0x26033, palette=0x1, flag=0x361, vramAddr=0x33, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x13, y=0x0b, speed=0x1, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(19, 52, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc6", ...)
		}
		-- maps[330].npcs[7] = {script=0x26076, palette=0x1, flag=0x361, vramAddr=0x76, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x0c, y=0x12, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(12, 45, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc7", ...)
		}
		-- maps[330].npcs[8] = {script=0x26065, palette=0x2, flag=0x361, vramAddr=0x65, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x0f, y=0x0a, speed=0x1, graphics=33, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(15, 53, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(3),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc8", ...)
		}
		-- maps[330].npcs[9] = {script=0x26069, palette=0x2, flag=0x361, vramAddr=0x69, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x0a, y=0x0b, speed=0x1, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(10, 52, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc9", ...)
		}
		-- maps[330].npcs[10] = {script=0x2606d, palette=0x2, flag=0x361, vramAddr=0x6d, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x0a, y=0x0c, speed=0x1, graphics=33, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(10, 51, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc10", ...)
		}
		-- maps[330].npcs[11] = {script=0x26071, palette=0x2, flag=0x361, vramAddr=0x71, masterNPC=0x00, masterOffset=0x3, isSlave=true, x=0x12, y=0x0c, speed=0x1, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x2, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(18, 51, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map330_npc11", ...)
		}
		-- maps[330].npcs[12] = {script=0x05eb3, palette=0x2, flag=0x361, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0a, y=0x07, speed=0x2, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(10, 56, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map330_npc12", ...)
		}
		-- maps[330].npcs[13] = {script=0x05eb3, palette=0x2, flag=0x361, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x07, speed=0x2, graphics=33, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(11, 56, -1),
			anim = anims[1+33],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 865,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map330_npc13", ...)
		}

		-- maps[330].treasures[0] = {pos={x=35, y=7}, flag=103, item="Elixir"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(35, 56, -1),
			treasureFlagIndex = 103,
			items = {items['Elixir']},
		})

		-- maps[330].touchTriggers[0] = {pos={x=31, y=22}, script={lo=24469, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 41, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map330_touch0", ...),
		})

		-- maps[330].touchTriggers[1] = {pos={x=37, y=30}, script={lo=24469, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map330_touch1", ...),
		})

		-- maps[330].touchTriggers[2] = {pos={x=31, y=21}, script={lo=24482, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map330_touch2", ...),
		})

		-- maps[330].touchTriggers[3] = {pos={x=8, y=27}, script={lo=24866, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 36, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map330_touch3", ...),
		})

		-- maps[330].touchTriggers[4] = {pos={x=37, y=31}, script={lo=24886, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map330_touch4", ...),
		})
	end,
}
