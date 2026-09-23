-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 107 - ENVIRONMENTAL SCIENCE
return {
	name = "generated maps #107",
	originalName = "ENVIRONMENTAL SCIENCE",
	originalIndex = 107,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1280 >> 8),
	paletteOffset = 0x1280 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[107].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x390, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3c, y=0x20, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(60, 31, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map107_npc0", ...)
		}
		-- maps[107].npcs[1] = {script=0x233e1, palette=0x1, flag=0x390, vramAddr=0x61, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x3b, y=0x20, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(59, 31, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map107_npc1", ...)
		}
		-- maps[107].npcs[2] = {script=0x233e8, palette=0x1, flag=0x390, vramAddr=0x68, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x3c, y=0x1d, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(60, 34, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map107_npc2", ...)
		}
		-- maps[107].npcs[3] = {script=0x233ec, palette=0x1, flag=0x390, vramAddr=0x6c, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x38, y=0x1d, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(56, 34, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map107_npc3", ...)
		}
		-- maps[107].npcs[4] = {script=0x233f0, palette=0x1, flag=0x390, vramAddr=0x70, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x35, y=0x1c, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(53, 35, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map107_npc4", ...)
		}
		-- maps[107].npcs[5] = {script=0x233f4, palette=0x1, flag=0x390, vramAddr=0x74, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x3a, y=0x1d, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(58, 34, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map107_npc5", ...)
		}
		-- maps[107].npcs[6] = {script=0x233fb, palette=0x1, flag=0x390, vramAddr=0x7b, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x37, y=0x1f, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(55, 32, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(1),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map107_npc6", ...)
		}
		-- maps[107].npcs[7] = {script=0x233ff, palette=0x1, flag=0x390, vramAddr=0x7f, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x37, y=0x20, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(55, 31, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map107_npc7", ...)
		}
		-- maps[107].npcs[8] = {script=0x2d2ee, palette=0x1, flag=0x390, vramAddr=0x6e, hflip=true, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x36, y=0x20, speed=0x1, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(54, 31, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 912,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map107_npc8", ...)
		}

		-- maps[107].treasures[0] = {pos={x=54, y=28}, flag=138, monsterBattle="#25:Lobo"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(54, 35, -1),
			treasureFlagIndex = 138,
			eventBattleOptionsIndex = 0,
		})

		-- maps[107].treasures[1] = {pos={x=61, y=28}, flag=141, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(61, 35, -1),
			treasureFlagIndex = 141,
			items = {items['Tincture']},
		})

		-- maps[107].touchTriggers[0] = {pos={x=60, y=32}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(60, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map107_touch0", ...),
		})

		-- maps[107].doors[0] = {pos={x=57, y=36}, mapIndex=104, destFacingDir=2, unknown_3_6=0, dest={x=108, y=47}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 104,
				pos = {108, 47},
				dir = 2,
			},
		})
	end,
}
