-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 10
return {
	name = "generated maps #10",
	originalName = nil,
	originalIndex = 10,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xc80 >> 8),
	paletteOffset = 0xc80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[10].npcs[0] = {script=0x00000, palette=0x4, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x3, graphics=137, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+137],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc0", ...)
		}
		-- maps[10].npcs[1] = {script=0x00000, palette=0x4, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x3, graphics=137, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+137],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc1", ...)
		}
		-- maps[10].npcs[2] = {script=0x00000, palette=0x4, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x3, graphics=137, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+137],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc2", ...)
		}
		-- maps[10].npcs[3] = {script=0x00000, palette=0x4, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x3, graphics=137, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+137],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc3", ...)
		}
		-- maps[10].npcs[4] = {script=0x00000, palette=0x4, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x3, graphics=137, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+137],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc4", ...)
		}
		-- maps[10].npcs[5] = {script=0x00000, palette=0x4, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x00, showRider_or_specialGraphics=true, y=0x04, speed=0x1, graphics=137, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(0, 27, -1),
			anim = anims[1+137],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map10_npc5", ...)
		}
		-- maps[10].npcs[6] = {script=0x00000, palette=0x4, flag=0x000, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x00, showRider_or_specialGraphics=true, y=0x03, speed=0x1, graphics=137, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(0, 28, -1),
			anim = anims[1+137],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map10_npc6", ...)
		}
		-- maps[10].npcs[7] = {script=0x05eb3, palette=0x5, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x03, speed=0x2, graphics=61, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x3, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(0, 28, -1),
			anim = anims[1+61],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map10_npc7", ...)
		}
		-- maps[10].npcs[8] = {script=0x05eb3, palette=0x5, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=31, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+31],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map10_npc8", ...)
		}
		-- maps[10].npcs[9] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc9", ...)
		}
		-- maps[10].npcs[10] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc10", ...)
		}
		-- maps[10].npcs[11] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc11", ...)
		}
		-- maps[10].npcs[12] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=113, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x2, animation=0x2}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+113],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map10_npc12", ...)
		}
		-- maps[10].npcs[13] = {script=0x00010, palette=0x7, flag=0x000, vramAddr=0x10, masterNPC=0x00, masterOffset=0x0, x=0x1f, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=149, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(31, 16, -1),
			anim = anims[1+149],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map10_npc13", ...)
		}
		-- maps[10].npcs[14] = {script=0x00001, palette=0x7, flag=0x000, vramAddr=0x01, masterNPC=0x00, masterOffset=0x0, x=0x1f, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=150, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(31, 16, -1),
			anim = anims[1+150],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map10_npc14", ...)
		}
		-- maps[10].npcs[15] = {script=0x00002, palette=0x7, flag=0x000, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x1f, showRider_or_specialGraphics=true, y=0x0f, speed=0x0, graphics=151, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(31, 16, -1),
			anim = anims[1+151],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map10_npc15", ...)
		}

		-- maps[10].touchTriggers[0] = {pos={x=22, y=5}, script={lo=23062, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map10_touch0", ...),
		})

		-- maps[10].touchTriggers[1] = {pos={x=22, y=6}, script={lo=23062, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map10_touch1", ...),
		})

		-- maps[10].touchTriggers[2] = {pos={x=22, y=7}, script={lo=23062, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map10_touch2", ...),
		})
	end,
}
