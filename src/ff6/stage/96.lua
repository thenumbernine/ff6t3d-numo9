-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 96
return {
	name = "generated maps #96",
	originalName = nil,
	originalIndex = 96,
	voxelmap = "generated maps #96",
	sheet = sheetBlobIndexForName!["generated maps #96"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 61,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[96].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map96_npc0", ...)
		}

		-- maps[96].treasures[0] = {pos={x=27, y=14}, flag=37, item="Tent"}
		Treasure{
			stage = stage,
			standPos = vec3(27, 49, 0),
			treasureFlagIndex = 37,
			items = {items['Tent']},
		}

		-- maps[96].treasures[1] = {pos={x=28, y=27}, flag=38, item="🔪Guardian"}
		Treasure{
			stage = stage,
			standPos = vec3(28, 36, 0),
			treasureFlagIndex = 38,
			items = {items['🔪Guardian']},
		}

		-- maps[96].touchTriggers[0] = {pos={x=16, y=22}, script={lo=33295, hi=0}}
		TouchTrigger{
			stage = stage,
			pos = vec3(16, 41, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map96_touch0", ...),
		}

		-- maps[96].touchTriggers[1] = {pos={x=14, y=12}, script={lo=33362, hi=0}}
		TouchTrigger{
			stage = stage,
			pos = vec3(14, 51, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map96_touch1", ...),
		}

		-- maps[96].doors[0] = {pos={x=15, y=21}, mapIndex=100, destFacingDir=0, unknown_3_6=0, dest={x=19, y=16}}
		TouchTrigger{
			stage = stage,
			pos = vec3(15, 42, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {19, 16},
				dir = 0,
			},
		}

		-- maps[96].doors[1] = {pos={x=16, y=21}, mapIndex=100, destFacingDir=0, unknown_3_6=0, dest={x=19, y=16}}
		TouchTrigger{
			stage = stage,
			pos = vec3(16, 42, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {19, 16},
				dir = 0,
			},
		}

		-- maps[96].doors[2] = {pos={x=22, y=21}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=44, y=24}}
		TouchTrigger{
			stage = stage,
			pos = vec3(22, 42, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {44, 24},
				dir = 1,
			},
		}

		-- maps[96].doors[3] = {pos={x=29, y=25}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=51, y=33}}
		TouchTrigger{
			stage = stage,
			pos = vec3(29, 38, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {51, 33},
				dir = 1,
			},
		}

		-- maps[96].doors[4] = {pos={x=15, y=12}, mapIndex=100, destFacingDir=1, unknown_3_6=0, dest={x=35, y=7}}
		TouchTrigger{
			stage = stage,
			pos = vec3(15, 51, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {35, 7},
				dir = 1,
			},
		}

		-- maps[96].doors[5] = {pos={x=25, y=15}, mapIndex=100, destFacingDir=0, unknown_3_6=0, dest={x=9, y=36}}
		TouchTrigger{
			stage = stage,
			pos = vec3(25, 48, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 100,
				pos = {9, 36},
				dir = 0,
			},
		}

		-- maps[96].bigdoors[0] = {pos={x=12, y=8}, length=0x01, vertical=true, mapIndex=0x066, destFacingDir=0x1, unknown_3_6=0x0, dest={x=51, y=46}}
		TouchTrigger{
			stage = stage,
			pos = vec3(12, 54, 1),
			size = vec3(1, 2, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 102,
				pos = {51, 46},
				dir = 1,
			},
		}
	end,
}
