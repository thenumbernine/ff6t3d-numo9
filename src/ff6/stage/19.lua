return |stageArgs|do
local vec3 = require 'vec.vec3'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local Stage = require 'stage'
local anims = require 'anims'
local items = require 'items'
local Treasure = require 'treasure'
local Entity = require 'entity'

-- map 19 - NARSHE
stageArgs:insert{
	name = "generated maps #19",
	voxelmap = "generated maps #19",
	sheet = sheetBlobIndexForName!["generated maps #19"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x600 >> 8),
	paletteOffset = 0x600 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[19].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map19_npc0?()
			end,
		}
		-- maps[19].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map19_npc1?()
			end,
		}
		-- maps[19].npcs[2] = {script=0x05eb3, palette=0x4, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map19_npc2?()
			end,
		}
		-- maps[19].npcs[3] = {script=0x05eb3, palette=0x4, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map19_npc3?()
			end,
		}
		-- maps[19].npcs[4] = {script=0x05eb3, palette=0x0, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x3, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map19_npc4?()
			end,
		}

		-- maps[19].touchTriggers[0] = {pos={x=38, y=50}, script={lo=39709, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 13, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map19_touch0", ...)
			end,
		}

		-- maps[19].touchTriggers[1] = {pos={x=38, y=38}, script={lo=39793, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 25, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map19_touch1", ...)
			end,
		}

		-- maps[19].touchTriggers[2] = {pos={x=41, y=39}, script={lo=39859, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(41, 24, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map19_touch2", ...)
			end,
		}

		-- maps[19].touchTriggers[3] = {pos={x=41, y=40}, script={lo=39859, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(41, 23, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map19_touch3", ...)
			end,
		}

		-- maps[19].touchTriggers[4] = {pos={x=38, y=26}, script={lo=39944, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 37, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map19_touch4", ...)
			end,
		}

		-- maps[19].touchTriggers[5] = {pos={x=38, y=17}, script={lo=40084, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 46, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map19_touch5", ...)
			end,
		}

		-- maps[19].bigdoors[0] = {pos={x=35, y=1}, length=0x05, mapIndex=0x027, destFacingDir=0x0, unknown_3_6=0x0, dest={x=26, y=52}}
		Entrance{
			stage = stage,
			standPos = vec3(35, 62, 0),
			size = {6, 1, 2},
			destStageIndex = 39,
			destPos = vec3(26, -52, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

	end,
}

end
