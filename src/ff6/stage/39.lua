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

-- map 39
stageArgs:insert{
	name = "generated maps #39",
	voxelmap = "generated maps #39",
	sheet = sheetBlobIndexForName!["generated maps #39"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x600 >> 8),
	paletteOffset = 0x600 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		local entranceSetMap = require 'ff6.gamestate'.entranceSetMap
		stage.npcs = npcs
		-- maps[39].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |...| npcAct("map39_npc0", ...)
		}
		-- maps[39].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |...| npcAct("map39_npc1", ...)
		}
		-- maps[39].npcs[2] = {script=0x05eb3, palette=0x4, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |...| npcAct("map39_npc2", ...)
		}
		-- maps[39].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=51, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+51],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |...| npcAct("map39_npc3", ...)
		}

		-- maps[39].touchTriggers[0] = {pos={x=31, y=22}, script={lo=40370, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(31, 41, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map39_touch0", ...),
		}

		-- maps[39].touchTriggers[1] = {pos={x=32, y=22}, script={lo=40343, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(32, 41, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map39_touch1", ...),
		}

		-- maps[39].touchTriggers[2] = {pos={x=30, y=22}, script={lo=40359, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(30, 41, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map39_touch2", ...),
		}

		-- maps[39].touchTriggers[3] = {pos={x=30, y=37}, script={lo=40205, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(30, 26, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map39_touch3", ...),
		}

		-- maps[39].bigdoors[0] = {pos={x=30, y=20}, length=0x02, mapIndex=0x029, destFacingDir=0x0, unknown_3_6=0x0, dest={x=38, y=33}}
		TouchTrigger{
			stage = stage,
			pos = vec3(30, 43, 1),
			size = vec3(3, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 41,
				pos = {38, 33},
				dir = 0,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}

		-- maps[39].bigdoors[1] = {pos={x=23, y=53}, length=0x06, mapIndex=0x013, destFacingDir=0x2, unknown_3_6=0x0, dest={x=38, y=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(23, 10, 1),
			size = vec3(7, 1, 1),
			onPlayerTouch=|...| entranceSetMap(||{
				mapIndex = 19,
				pos = {38, 2},
				dir = 2,
				zLevel = 0,
				setParentMap = 0,
				showDestName = 0,
			}, ...),
		}
	end,
}

end
