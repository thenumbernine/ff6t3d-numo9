-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 52
return {
	name = "generated maps #52",
	originalName = nil,
	originalIndex = 52,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[52].npcs[0] = {script=0x2d6e7, palette=0x5, flag=0x343, vramAddr=0x67, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x79, y=0x2e, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(121, 17, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 835,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map52_npc0", ...)
		}
		-- maps[52].npcs[1] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x76, y=0x30, speed=0x1, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(118, 15, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map52_npc1", ...)
		}
		-- maps[52].npcs[2] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x77, y=0x30, speed=0x2, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(119, 15, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map52_npc2", ...)
		}
		-- maps[52].npcs[3] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x78, y=0x30, speed=0x1, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(120, 15, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map52_npc3", ...)
		}
		-- maps[52].npcs[4] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x79, y=0x30, speed=0x2, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(121, 15, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map52_npc4", ...)
		}
		-- maps[52].npcs[5] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x7a, y=0x30, speed=0x1, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(122, 15, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map52_npc5", ...)
		}
		-- maps[52].npcs[6] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x7b, y=0x30, speed=0x2, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(123, 15, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map52_npc6", ...)
		}
		-- maps[52].npcs[7] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x7c, y=0x30, speed=0x2, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(124, 15, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map52_npc7", ...)
		}
		-- maps[52].npcs[8] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x73, y=0x37, speed=0x2, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(115, 8, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map52_npc8", ...)
		}
		-- maps[52].npcs[9] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x72, y=0x2f, speed=0x2, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(114, 16, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map52_npc9", ...)
		}
		-- maps[52].npcs[10] = {script=0x2d6e3, palette=0x5, flag=0x342, vramAddr=0x63, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x79, y=0x33, speed=0x1, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(121, 12, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 834,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map52_npc10", ...)
		}

		-- maps[52].treasures[0] = {pos={x=98, y=53}, flag=13, item="🗡️Rune Edge"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(98, 10, -1),
			treasureFlagIndex = 13,
			items = {items['🗡️Rune Edge']},
		})

		-- maps[52].doors[0] = {pos={x=121, y=61}, mapIndex=51, destFacingDir=2, unknown_3_6=0, dest={x=14, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(121, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 51,
				pos = {14, 8},
				dir = 2,
			},
		})

		-- maps[52].doors[1] = {pos={x=106, y=55}, mapIndex=50, destFacingDir=2, unknown_3_6=0, dest={x=49, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(106, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 50,
				pos = {49, 22},
				dir = 2,
			},
		})
	end,
}
