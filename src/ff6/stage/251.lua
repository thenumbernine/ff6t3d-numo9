-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 251
return {
	name = "generated maps #251",
	originalName = nil,
	originalIndex = 251,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xf80 >> 8),
	paletteOffset = 0xf80 & 0xff,
	showTimer = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[251].npcs[0] = {script=0x28a3f, palette=0x3, flag=0x32c, vramAddr=0x3f, masterNPC=0x0a, masterOffset=0x4, isSlave=true, x=0x50, y=0x10, speed=0x2, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x1, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(80, 47, -1),
			anim = anims[1+22],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc0", ...)
		}
		-- maps[251].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x335, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x47, y=0x10, speed=0x2, graphics=16, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(71, 47, -1),
			anim = anims[1+16],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 821,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc1", ...)
		}
		-- maps[251].npcs[2] = {script=0x28a47, palette=0x2, flag=0x32c, vramAddr=0x47, masterNPC=0x0a, masterOffset=0x4, isSlave=true, x=0x4c, y=0x10, speed=0x2, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(76, 47, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc2", ...)
		}
		-- maps[251].npcs[3] = {script=0x28a47, palette=0x2, flag=0x32c, vramAddr=0x47, masterNPC=0x0a, masterOffset=0x4, isSlave=true, x=0x4e, y=0x10, speed=0x2, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(78, 47, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc3", ...)
		}
		-- maps[251].npcs[4] = {script=0x28a47, palette=0x2, flag=0x32c, vramAddr=0x47, masterNPC=0x0a, masterOffset=0x4, isSlave=true, x=0x52, y=0x10, speed=0x2, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(82, 47, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc4", ...)
		}
		-- maps[251].npcs[5] = {script=0x28a47, palette=0x2, flag=0x32c, vramAddr=0x47, masterNPC=0x0a, masterOffset=0x4, isSlave=true, x=0x54, y=0x10, speed=0x2, graphics=62, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x1, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(84, 47, -1),
			anim = anims[1+62],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc5", ...)
		}
		-- maps[251].npcs[6] = {script=0x28a43, palette=0x3, flag=0x32c, vramAddr=0x43, masterNPC=0x0a, masterOffset=0x4, isSlave=true, x=0x47, y=0x14, speed=0x2, graphics=47, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(71, 43, -1),
			anim = anims[1+47],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc6", ...)
		}
		-- maps[251].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x48, y=0x16, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(72, 41, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc7", ...)
		}
		-- maps[251].npcs[8] = {script=0x05eb3, palette=0x5, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x50, y=0x1b, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(80, 36, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc8", ...)
		}
		-- maps[251].npcs[9] = {script=0x05eb3, palette=0x5, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x51, y=0x1b, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(81, 36, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc9", ...)
		}
		-- maps[251].npcs[10] = {script=0x05eb3, palette=0x5, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x4f, y=0x1b, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(79, 36, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 812,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map251_npc10", ...)
		}

		-- maps[251].touchTriggers[0] = {pos={x=80, y=20}, script={lo=36451, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(80, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map251_touch0", ...),
		})

		-- maps[251].bigdoors[0] = {pos={x=79, y=27}, length=0x02, mapIndex=0x0fa, destFacingDir=0x2, unknown_3_6=0x0, dest={x=53, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 36, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 250,
				pos = {53, 11},
				dir = 2,
			},
		})
	end,
}
