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

-- map 5
stageArgs:insert{
	name = "generated maps #5",
	voxelmap = "generated maps #5",
	sheet = sheetBlobIndexForName!["generated maps #5"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		local entranceSetMap = require 'ff6.gamestate'.entranceSetMap
		stage.npcs = npcs
		-- maps[5].npcs[0] = {script=0x05eb3, palette=0x5, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(0, 15, 0),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |...| npcAct("map5_npc0", ...)
		}
	end,
}

end
