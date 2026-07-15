-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 50
return {
	name = "generated maps #50",
	voxelmap = "generated maps #50",
	sheet = sheetBlobIndexForName!["generated maps #50"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	randomBattleIndex=58,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[50].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3a, y=0x11, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(58, 46, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 777),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map50_npc0", ...)
		}
		-- maps[50].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x3a, y=0x12, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(58, 45, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 777),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map50_npc1", ...)
		}
		-- maps[50].npcs[2] = {script=0x05eb3, palette=0x1, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x0b, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(49, 52, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 777),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map50_npc2", ...)
		}
		-- maps[50].npcs[3] = {script=0x05eb3, palette=0x1, flag=0x309, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x0c, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x3, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(49, 51, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 777),
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map50_npc3", ...)
		}
		-- maps[50].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x42, y=0x29, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(66, 22, 0),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			hidden = not mapFlagGet(768 + 818),
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map50_npc4", ...)
		}

		-- maps[50].treasures[0] = {pos={x=65, y=28}, flag=11, item="Fenix Down"}
		Treasure{
			stage = stage,
			standPos = vec3(65, 35, 0),
			gameStateKey = 'treasureFlag11',
			items = {items['Fenix Down']},
		}

		-- maps[50].treasures[1] = {pos={x=52, y=33}, flag=12, item="Sleeping Bag"}
		Treasure{
			stage = stage,
			standPos = vec3(52, 30, 0),
			gameStateKey = 'treasureFlag12',
			items = {items['Sleeping Bag']},
		}

		-- maps[50].touchTriggers[0] = {pos={x=55, y=11}, script={lo=41701, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(55, 52, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map50_touch0", ...),
		}

		-- maps[50].touchTriggers[1] = {pos={x=66, y=41}, script={lo=39659, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(66, 22, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map50_touch1", ...),
		}

		-- maps[50].doors[0] = {pos={x=37, y=24}, mapIndex=49, destFacingDir=2, unknown_3_6=0, dest={x=111, y=12}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 39, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 49,
				pos = {111, 12},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[50].doors[1] = {pos={x=49, y=11}, mapIndex=51, destFacingDir=2, unknown_3_6=0, dest={x=20, y=37}}
		TouchTrigger{
			stage = stage,
			pos = vec3(49, 52, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 51,
				pos = {20, 37},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[50].doors[2] = {pos={x=49, y=21}, mapIndex=52, destFacingDir=2, unknown_3_6=0, dest={x=105, y=55}}
		TouchTrigger{
			stage = stage,
			pos = vec3(49, 42, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 52,
				pos = {105, 55},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}

		-- maps[50].doors[3] = {pos={x=79, y=58}, mapIndex=20, destFacingDir=1, unknown_3_6=0, dest={x=27, y=8}}
		TouchTrigger{
			stage = stage,
			pos = vec3(79, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 20,
				pos = {27, 8},
				dir = 1,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			},
		}
	end,
}
