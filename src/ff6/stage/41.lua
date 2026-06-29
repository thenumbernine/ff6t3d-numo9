-- generated with ff6t3d/scripts/build-stages.lua
return |stageArgs, mapTouch, npcAct|do
local vec3 = require 'vec.vec3'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local Stage = require 'stage'
local anims = require 'anims'
local items = require 'items'
local Treasure = require 'treasure'
local Entity = require 'entity'

-- map 41
stageArgs:insert{
	name = "generated maps #41",
	voxelmap = "generated maps #41",
	sheet = sheetBlobIndexForName!["generated maps #41"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	randomBattleIndex=57,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		local entranceSetMap = require 'ff6.gamestate'.entranceSetMap
		stage.npcs = npcs
		-- maps[41].npcs[0] = {script=0x05eb3, palette=0x0, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2a, y=0x04, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(42, 59, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |...| npcAct("map41_npc0", ...)
		}
		-- maps[41].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x21, y=0x16, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(33, 41, 0),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 2,
			onAct = |...| npcAct("map41_npc1", ...)
		}

		-- maps[41].touchTriggers[0] = {pos={x=42, y=9}, script={lo=40483, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(42, 54, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map41_touch0", ...),
		}

		-- maps[41].touchTriggers[1] = {pos={x=38, y=34}, script={lo=40746, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 29, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map41_touch1", ...),
		}

		-- maps[41].touchTriggers[2] = {pos={x=42, y=5}, script={lo=40759, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(42, 58, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map41_touch2", ...),
		}

		-- maps[41].touchTriggers[3] = {pos={x=33, y=22}, script={lo=39659, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(33, 41, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map41_touch3", ...),
		}

		-- maps[41].doors[0] = {pos={x=57, y=11}, mapIndex=43, destFacingDir=3, unknown_3_6=0, dest={x=112, y=45}}
		TouchTrigger{
			stage = stage,
			pos = vec3(57, 52, 1),
				size = vec3(1, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 43,
				pos = {112, 45},
				dir = 3,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[41].doors[1] = {pos={x=57, y=21}, mapIndex=41, destFacingDir=0, unknown_3_6=0, dest={x=25, y=58}}
		TouchTrigger{
			stage = stage,
			pos = vec3(57, 42, 1),
				size = vec3(1, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 41,
				pos = {25, 58},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[41].doors[2] = {pos={x=25, y=59}, mapIndex=41, destFacingDir=2, unknown_3_6=0, dest={x=57, y=23}}
		TouchTrigger{
			stage = stage,
			pos = vec3(25, 4, 1),
				size = vec3(1, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 41,
				pos = {57, 23},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[41].doors[3] = {pos={x=18, y=51}, mapIndex=21, destFacingDir=3, unknown_3_6=0, dest={x=36, y=25}}
		TouchTrigger{
			stage = stage,
			pos = vec3(18, 12, 1),
				size = vec3(1, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 21,
				pos = {36, 25},
				dir = 3,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[41].doors[4] = {pos={x=107, y=12}, mapIndex=21, destFacingDir=3, unknown_3_6=0, dest={x=23, y=10}}
		TouchTrigger{
			stage = stage,
			pos = vec3(107, 51, 1),
				size = vec3(1, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 21,
				pos = {23, 10},
				dir = 3,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[41].doors[5] = {pos={x=117, y=12}, mapIndex=21, destFacingDir=1, unknown_3_6=0, dest={x=32, y=10}}
		TouchTrigger{
			stage = stage,
			pos = vec3(117, 51, 1),
				size = vec3(1, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 21,
				pos = {32, 10},
				dir = 1,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[41].doors[6] = {pos={x=7, y=34}, mapIndex=20, destFacingDir=2, unknown_3_6=0, dest={x=15, y=57}}
		TouchTrigger{
			stage = stage,
			pos = vec3(7, 29, 1),
				size = vec3(1, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 20,
				pos = {15, 57},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[41].doors[7] = {pos={x=21, y=9}, mapIndex=20, destFacingDir=1, unknown_3_6=0, dest={x=23, y=44}}
		TouchTrigger{
			stage = stage,
			pos = vec3(21, 54, 1),
				size = vec3(1, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 20,
				pos = {23, 44},
				dir = 1,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[41].bigdoors[0] = {pos={x=41, y=4}, length=0x02, mapIndex=0x02a, destFacingDir=0x0, unknown_3_6=0x0, dest={x=86, y=28}}
		TouchTrigger{
			stage = stage,
			pos = vec3(41, 59, 1),
			size = vec3(3, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 42,
				pos = {86, 28},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}
	end,
}

end
