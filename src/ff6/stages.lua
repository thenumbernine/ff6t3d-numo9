return |stageArgs|do

local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local Stage = require 'stage'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local sleep = require 'util'.sleep
local anims = require 'anims'
local items = require 'items'
local Treasure = require 'treasure'

-- this defines lots of entity globals...
local Entity = require 'entity'

-- TODO its own file, or Entity, or something?
local NPC = Entity:subclass()

-- binding layer
local mapTouch = |callbackKey, triggerEnt, playerEnt|do
	if inScript then return end	-- if we're mid-cutscene then return

	local f = _G[callbackKey]
	if not f then return end

	local th = fork(||do
		inScript = true
		scriptStartUserControl()	-- disables client, disables further touches ...
		f()
		scriptStopUserControl()
		inScript = false
	end)
end

-- dummy stage for hiding objects
stageArgs:insert{
	name = "generated dummy",
	voxelmap = "generated maps #3",	-- is this a good empty map?
	sheet = sheetBlobIndexForName!["generated maps #0"] + 3,
	palette = paletteBlobIndexForName!["generated maps #0"] + 3,
	voxelmapCullSideFlags = 0,
	useSunlight = false,
	drawBackground = Stage.drawBackground_black,
	onload = ||do end,
}

-- used in intro scene:

-- map 18
stageArgs:insert{
	name = "generated maps #18",
	voxelmap = "generated maps #18",
	sheet = sheetBlobIndexForName!["generated maps #18"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x680 >> 8),
	paletteOffset = 0x680 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs

	end,
}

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
		npcs[1] = NPC{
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
		npcs[2] = NPC{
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
		npcs[3] = NPC{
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
		npcs[4] = NPC{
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
		npcs[5] = NPC{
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

-- map 20 - NARSHE
stageArgs:insert{
	name = "generated maps #20",
	voxelmap = "generated maps #20",
	sheet = sheetBlobIndexForName!["generated maps #20"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x600 >> 8),
	paletteOffset = 0x600 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[20].npcs[0] = {script=0x2d1ef, palette=0x0, flag=0x300, vramAddr=0x6f, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x17, y=0x1e, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = NPC{
			stage = stage,
			standPos = vec3(23, 33, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc0?()
			end,
		}
		-- maps[20].npcs[1] = {script=0x2d1f3, palette=0x1, flag=0x300, vramAddr=0x73, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x2b, y=0x22, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = NPC{
			stage = stage,
			standPos = vec3(43, 29, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc1?()
			end,
		}
		-- maps[20].npcs[2] = {script=0x2d1f7, palette=0x1, flag=0x300, vramAddr=0x77, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x25, y=0x0f, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[3] = NPC{
			stage = stage,
			standPos = vec3(37, 48, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc2?()
			end,
		}
		-- maps[20].npcs[3] = {script=0x2d1fb, palette=0x0, flag=0x300, vramAddr=0x7b, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x25, y=0x25, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = NPC{
			stage = stage,
			standPos = vec3(37, 26, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc3?()
			end,
		}
		-- maps[20].npcs[4] = {script=0x2d1ff, palette=0x0, flag=0x300, vramAddr=0x7f, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x2a, y=0x19, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = NPC{
			stage = stage,
			standPos = vec3(42, 38, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 1),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc4?()
			end,
		}
		-- maps[20].npcs[5] = {script=0x2d203, palette=0x0, flag=0x300, vramAddr=0x03, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x2b, y=0x19, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = NPC{
			stage = stage,
			standPos = vec3(43, 38, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc5?()
			end,
		}
		-- maps[20].npcs[6] = {script=0x2d1ef, palette=0x1, flag=0x301, vramAddr=0x6f, hflip=true, masterNPC=0x11, masterOffset=0x6, isSlave=true, x=0x27, y=0x20, speed=0x2, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[7] = NPC{
			stage = stage,
			standPos = vec3(39, 31, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc6?()
			end,
		}
		-- maps[20].npcs[7] = {script=0x05eb3, palette=0x5, flag=0x308, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x35, y=0x09, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[8] = NPC{
			stage = stage,
			standPos = vec3(53, 54, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc7?()
			end,
		}
		-- maps[20].npcs[8] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[9] = NPC{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc8?()
			end,
		}
		-- maps[20].npcs[9] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = NPC{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc9?()
			end,
		}
		-- maps[20].npcs[10] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[11] = NPC{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc10?()
			end,
		}
		-- maps[20].npcs[11] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[12] = NPC{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 1),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc11?()
			end,
		}
		-- maps[20].npcs[12] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[13] = NPC{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc12?()
			end,
		}
		-- maps[20].npcs[13] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x26, y=0x10, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[14] = NPC{
			stage = stage,
			standPos = vec3(38, 47, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map20_npc13?()
			end,
		}
		-- maps[20].npcs[14] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x26, y=0x11, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[15] = NPC{
			stage = stage,
			standPos = vec3(38, 46, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map20_npc14?()
			end,
		}
		-- maps[20].npcs[15] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x26, y=0x01, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[16] = NPC{
			stage = stage,
			standPos = vec3(38, 62, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map20_npc15?()
			end,
		}
		-- maps[20].npcs[16] = {script=0x05eb3, palette=0x1, flag=0x304, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x26, y=0x00, speed=0x3, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[17] = NPC{
			stage = stage,
			standPos = vec3(38, 63, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map20_npc16?()
			end,
		}
		-- maps[20].npcs[17] = {script=0x05eb3, palette=0x5, flag=0x329, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[18] = NPC{
			stage = stage,
			standPos = vec3(0, 63, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc17?()
			end,
		}
		-- maps[20].npcs[18] = {script=0x2d207, palette=0x1, flag=0x300, vramAddr=0x07, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x2d, y=0x16, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[19] = NPC{
			stage = stage,
			standPos = vec3(45, 41, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map20_npc18?()
			end,
		}
		-- maps[20].npcs[19] = {script=0x2d215, palette=0x3, flag=0x300, vramAddr=0x15, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x22, y=0x18, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[20] = NPC{
			stage = stage,
			standPos = vec3(34, 39, 0),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map20_npc19?()
			end,
		}
		-- maps[20].npcs[20] = {script=0x2d223, palette=0x0, flag=0x300, vramAddr=0x23, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x2e, y=0x24, speed=0x1, graphics=23, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[21] = NPC{
			stage = stage,
			standPos = vec3(46, 27, 0),
			anim = anims[1+23],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map20_npc20?()
			end,
		}
		-- maps[20].npcs[21] = {script=0x2d231, palette=0x1, flag=0x300, vramAddr=0x31, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x24, y=0x2a, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[22] = NPC{
			stage = stage,
			standPos = vec3(36, 21, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map20_npc21?()
			end,
		}
		-- maps[20].npcs[22] = {script=0x2d23f, palette=0x1, flag=0x300, vramAddr=0x3f, masterNPC=0x12, masterOffset=0x6, isSlave=true, x=0x21, y=0x1a, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[23] = NPC{
			stage = stage,
			standPos = vec3(33, 37, 0),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map20_npc22?()
			end,
		}
		-- maps[20].npcs[23] = {script=0x05eb3, palette=0x1, flag=0x32a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x25, y=0x2f, speed=0x1, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[24] = NPC{
			stage = stage,
			standPos = vec3(37, 16, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map20_npc23?()
			end,
		}
		-- maps[20].npcs[24] = {script=0x05eb3, palette=0x1, flag=0x32a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x27, y=0x2f, speed=0x1, graphics=52, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[25] = NPC{
			stage = stage,
			standPos = vec3(39, 16, 0),
			anim = anims[1+52],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map20_npc24?()
			end,
		}
		-- maps[20].npcs[25] = {script=0x05eb3, palette=0x4, flag=0x33f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x20, speed=0x3, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[26] = NPC{
			stage = stage,
			standPos = vec3(49, 31, 0),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map20_npc25?()
			end,
		}
		-- maps[20].npcs[26] = {script=0x233b8, palette=0x1, flag=0x3a2, vramAddr=0x38, hflip=true, masterNPC=0x13, masterOffset=0x1, isSlave=true, x=0x21, y=0x38, speed=0x2, graphics=27, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[27] = NPC{
			stage = stage,
			standPos = vec3(33, 7, 0),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map20_npc26?()
			end,
		}

		-- maps[20].treasures[0] = {pos={x=55, y=8}, flag=1, item="💍Sprint Shoes"}
		Treasure{
			stage = stage,
			standPos = vec3(55, 55, 0),
			gameStateKey = 'treasureFlag1',
			items = {items['💍Sprint Shoes']},
		}

		-- maps[20].touchTriggers[0] = {pos={x=37, y=49}, script={lo=45140, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 14, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch0", ...)
			end,
		}

		-- maps[20].touchTriggers[1] = {pos={x=38, y=49}, script={lo=45179, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 14, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch1", ...)
			end,
		}

		-- maps[20].touchTriggers[2] = {pos={x=39, y=49}, script={lo=45162, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 14, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch2", ...)
			end,
		}

		-- maps[20].touchTriggers[3] = {pos={x=38, y=8}, script={lo=41593, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 55, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch3", ...)
			end,
		}

		-- maps[20].touchTriggers[4] = {pos={x=15, y=57}, script={lo=45363, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(15, 6, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch4", ...)
			end,
		}

		-- maps[20].touchTriggers[5] = {pos={x=37, y=50}, script={lo=45573, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 13, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch5", ...)
			end,
		}

		-- maps[20].touchTriggers[6] = {pos={x=38, y=50}, script={lo=45616, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 13, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch6", ...)
			end,
		}

		-- maps[20].touchTriggers[7] = {pos={x=39, y=50}, script={lo=45597, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 13, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch7", ...)
			end,
		}

		-- maps[20].touchTriggers[8] = {pos={x=37, y=51}, script={lo=28803, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 12, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch8", ...)
			end,
		}

		-- maps[20].touchTriggers[9] = {pos={x=38, y=51}, script={lo=28843, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 12, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch9", ...)
			end,
		}

		-- maps[20].touchTriggers[10] = {pos={x=39, y=51}, script={lo=28823, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 12, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch10", ...)
			end,
		}

		-- maps[20].touchTriggers[11] = {pos={x=37, y=48}, script={lo=54065, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 15, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch11", ...)
			end,
		}

		-- maps[20].touchTriggers[12] = {pos={x=38, y=48}, script={lo=54108, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 15, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch12", ...)
			end,
		}

		-- maps[20].touchTriggers[13] = {pos={x=39, y=48}, script={lo=54090, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 15, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch13", ...)
			end,
		}

		-- maps[20].touchTriggers[14] = {pos={x=15, y=58}, script={lo=54108, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(15, 5, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch14", ...)
			end,
		}

		-- maps[20].touchTriggers[15] = {pos={x=49, y=37}, script={lo=54308, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(49, 26, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch15", ...)
			end,
		}

		-- maps[20].touchTriggers[16] = {pos={x=37, y=20}, script={lo=54358, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(37, 43, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch16", ...)
			end,
		}

		-- maps[20].touchTriggers[17] = {pos={x=38, y=20}, script={lo=54358, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(38, 43, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch17", ...)
			end,
		}

		-- maps[20].touchTriggers[18] = {pos={x=39, y=20}, script={lo=54358, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(39, 43, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map20_touch18", ...)
			end,
		}

		-- maps[20].doors[0] = {pos={x=41, y=36}, mapIndex=28, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=8, y=45}}
		Entrance{
			stage = stage,
			standPos = vec3(41, 27, 0),
			destStageIndex = 28,
			destPos = vec3(8, -45, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 1,
		}

		-- maps[20].doors[1] = {pos={x=52, y=37}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=79, y=17}}
		Entrance{
			stage = stage,
			standPos = vec3(52, 26, 0),
			destStageIndex = 30,
			destPos = vec3(79, -17, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].doors[2] = {pos={x=32, y=30}, mapIndex=24, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=25, y=13}}
		Entrance{
			stage = stage,
			standPos = vec3(32, 33, 0),
			destStageIndex = 24,
			destPos = vec3(25, -13, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 1,
		}

		-- maps[20].doors[3] = {pos={x=29, y=25}, mapIndex=27, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=64, y=13}}
		Entrance{
			stage = stage,
			standPos = vec3(29, 38, 0),
			destStageIndex = 27,
			destPos = vec3(64, -13, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 1,
		}

		-- maps[20].doors[4] = {pos={x=18, y=22}, mapIndex=30, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=110, y=25}}
		Entrance{
			stage = stage,
			standPos = vec3(18, 41, 0),
			destStageIndex = 30,
			destPos = vec3(110, -25, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 1,
		}

		-- maps[20].doors[5] = {pos={x=32, y=16}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=80, y=35}}
		Entrance{
			stage = stage,
			standPos = vec3(32, 47, 0),
			destStageIndex = 30,
			destPos = vec3(80, -35, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].doors[6] = {pos={x=41, y=22}, mapIndex=26, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=44, y=13}}
		Entrance{
			stage = stage,
			standPos = vec3(41, 41, 0),
			destStageIndex = 26,
			destPos = vec3(44, -13, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 1,
		}

		-- maps[20].doors[7] = {pos={x=43, y=11}, mapIndex=25, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=6, y=14}}
		Entrance{
			stage = stage,
			standPos = vec3(43, 52, 0),
			destStageIndex = 25,
			destPos = vec3(6, -14, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 1,
		}

		-- maps[20].doors[8] = {pos={x=46, y=10}, mapIndex=25, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=11, y=11}}
		Entrance{
			stage = stage,
			standPos = vec3(46, 53, 0),
			destStageIndex = 25,
			destPos = vec3(11, -11, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 1,
		}

		-- maps[20].doors[9] = {pos={x=49, y=12}, mapIndex=30, destFacingDir=0, unknown_3_6=0, dest={x=55, y=34}}
		Entrance{
			stage = stage,
			standPos = vec3(49, 51, 0),
			destStageIndex = 30,
			destPos = vec3(55, -34, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].doors[10] = {pos={x=53, y=9}, mapIndex=30, destFacingDir=2, unknown_3_6=0, dest={x=67, y=28}}
		Entrance{
			stage = stage,
			standPos = vec3(53, 54, 0),
			destStageIndex = 30,
			destPos = vec3(67, -28, 0),
			turnDirIndex = 3 & (1 - 2),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].doors[11] = {pos={x=15, y=56}, mapIndex=41, destFacingDir=0, unknown_3_6=0, dest={x=7, y=33}}
		Entrance{
			stage = stage,
			standPos = vec3(15, 7, 0),
			destStageIndex = 41,
			destPos = vec3(7, -33, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].doors[12] = {pos={x=22, y=44}, mapIndex=41, destFacingDir=3, unknown_3_6=0, dest={x=20, y=9}}
		Entrance{
			stage = stage,
			standPos = vec3(22, 19, 0),
			destStageIndex = 41,
			destPos = vec3(20, -9, 0),
			turnDirIndex = 3 & (1 - 3),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].doors[13] = {pos={x=10, y=36}, mapIndex=48, destFacingDir=0, unknown_3_6=0, dest={x=87, y=31}}
		Entrance{
			stage = stage,
			standPos = vec3(10, 27, 0),
			destStageIndex = 48,
			destPos = vec3(87, -31, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].doors[14] = {pos={x=26, y=8}, mapIndex=50, destFacingDir=3, unknown_3_6=0, dest={x=78, y=58}}
		Entrance{
			stage = stage,
			standPos = vec3(26, 55, 0),
			destStageIndex = 50,
			destPos = vec3(78, -58, 0),
			turnDirIndex = 3 & (1 - 3),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].doors[15] = {pos={x=33, y=54}, mapIndex=104, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=108, y=52}}
		Entrance{
			stage = stage,
			standPos = vec3(33, 9, 0),
			destStageIndex = 104,
			destPos = vec3(108, -52, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 1,
		}

		-- maps[20].bigdoors[0] = {pos={x=0, y=62}, length=0x2b, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=83, y=36}}
		Entrance{
			stage = stage,
			standPos = vec3(0, 1, 0),
			size = {44, 1, 2},
			destStageIndex = 511,
			destPos = vec3(83, -36, 0),
			turnDirIndex = 3 & (1 - 2),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[20].bigdoors[1] = {pos={x=34, y=1}, length=0x06, mapIndex=0x015, destFacingDir=0x0, unknown_3_6=0x0, dest={x=26, y=50}}
		Entrance{
			stage = stage,
			standPos = vec3(34, 62, 0),
			size = {7, 1, 2},
			destStageIndex = 21,
			destPos = vec3(26, -50, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

	end,
}

-- map 23
stageArgs:insert{
	name = "generated maps #23",
	voxelmap = "generated maps #23",
	sheet = sheetBlobIndexForName!["generated maps #23"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x680 >> 8),
	paletteOffset = 0x680 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[23].npcs[0] = {script=0x08000, palette=0x2, flag=0x313, vramAddr=0x00, masterNPC=0x00, masterOffset=0x4, x=0x08, showRider_or_specialGraphics=true, y=0x0b, speed=0x2, graphics=153, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = NPC{
			stage = stage,
			standPos = vec3(8, 20, 0),
			anim = anims[1+153],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map23_npc0?()
			end,
		}
		-- maps[23].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x09, y=0x0e, speed=0x2, graphics=18, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[2] = NPC{
			stage = stage,
			standPos = vec3(9, 17, 0),
			anim = anims[1+18],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map23_npc1?()
			end,
		}
		-- maps[23].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x07, speed=0x1, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[3] = NPC{
			stage = stage,
			standPos = vec3(11, 24, 0),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map23_npc2?()
			end,
		}
		-- maps[23].npcs[3] = {script=0x05eb3, palette=0x3, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x1b, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[4] = NPC{
			stage = stage,
			standPos = vec3(25, 4, 0),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map23_npc3?()
			end,
		}
		-- maps[23].npcs[4] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[5] = NPC{
			stage = stage,
			standPos = vec3(17, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map23_npc4?()
			end,
		}
		-- maps[23].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[6] = NPC{
			stage = stage,
			standPos = vec3(18, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map23_npc5?()
			end,
		}
		-- maps[23].npcs[6] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x13, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[7] = NPC{
			stage = stage,
			standPos = vec3(19, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map23_npc6?()
			end,
		}
		-- maps[23].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[8] = NPC{
			stage = stage,
			standPos = vec3(20, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map23_npc7?()
			end,
		}
		-- maps[23].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[9] = NPC{
			stage = stage,
			standPos = vec3(21, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map23_npc8?()
			end,
		}
		-- maps[23].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x314, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x14, speed=0x3, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[10] = NPC{
			stage = stage,
			standPos = vec3(22, 11, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map23_npc9?()
			end,
		}
		-- maps[23].npcs[10] = {script=0x05eb3, palette=0x4, flag=0x33f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x14, speed=0x3, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[11] = NPC{
			stage = stage,
			standPos = vec3(14, 11, 0),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			walkSpeed = 6 * 3,
			onAct = |ent, clientEnt, client|do
				map23_npc10?()
			end,
		}
		-- maps[23].npcs[11] = {script=0x2d594, palette=0x4, flag=0x340, vramAddr=0x14, hflip=true, masterNPC=0x15, masterOffset=0x6, isSlave=true, x=0x09, y=0x0f, speed=0x2, graphics=56, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[12] = NPC{
			stage = stage,
			standPos = vec3(9, 16, 0),
			anim = anims[1+56],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map23_npc11?()
			end,
		}
		-- maps[23].npcs[12] = {script=0x2d5df, palette=0x5, flag=0x340, vramAddr=0x5f, hflip=true, masterNPC=0x15, masterOffset=0x6, isSlave=true, x=0x09, y=0x10, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[13] = NPC{
			stage = stage,
			standPos = vec3(9, 15, 0),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map23_npc12?()
			end,
		}
		-- maps[23].npcs[13] = {script=0x05eb3, palette=0x4, flag=0x341, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x14, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[14] = NPC{
			stage = stage,
			standPos = vec3(14, 11, 0),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map23_npc13?()
			end,
		}

		-- maps[23].touchTriggers[0] = {pos={x=22, y=20}, script={lo=54440, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(22, 11, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map23_touch0", ...)
			end,
		}

		-- maps[23].touchTriggers[1] = {pos={x=8, y=18}, script={lo=54493, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(8, 13, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map23_touch1", ...)
			end,
		}

		-- maps[23].touchTriggers[2] = {pos={x=9, y=18}, script={lo=54526, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(9, 13, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map23_touch2", ...)
			end,
		}

		-- maps[23].touchTriggers[3] = {pos={x=10, y=18}, script={lo=54513, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(10, 13, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map23_touch3", ...)
			end,
		}

		-- maps[23].touchTriggers[4] = {pos={x=8, y=19}, script={lo=54563, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(8, 12, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map23_touch4", ...)
			end,
		}

		-- maps[23].touchTriggers[5] = {pos={x=10, y=19}, script={lo=54563, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(10, 12, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map23_touch5", ...)
			end,
		}

		-- maps[23].touchTriggers[6] = {pos={x=9, y=20}, script={lo=54563, hi=2}}
		TouchTrigger{
			stage = stage,
			pos = vec3(9, 11, 1),
			size = vec3(1, 1, 2),
			onPlayerTouch = |...| do
				mapTouch("map23_touch6", ...)
			end,
		}

		-- maps[23].bigdoors[0] = {pos={x=23, y=32}, length=0x04, mapIndex=0x016, destFacingDir=0x2, unknown_3_6=0x0, dest={x=20, y=2}}
		Entrance{
			stage = stage,
			standPos = vec3(23, -1, 0),
			size = {5, 1, 2},
			destStageIndex = 22,
			destPos = vec3(20, -2, 0),
			turnDirIndex = 3 & (1 - 2),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

	end,
}

-- map 244
stageArgs:insert{
	name = "generated maps #244",
	voxelmap = "generated maps #244",
	sheet = sheetBlobIndexForName!["generated maps #244"],
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe80 >> 8),
	paletteOffset = 0xe80 & 0xff,
	showTimer=true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = {}
		stage.npcs = npcs
		-- maps[244].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x32a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x0d, speed=0x2, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[1] = NPC{
			stage = stage,
			standPos = vec3(18, 50, 0),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc0?()
			end,
		}
		-- maps[244].npcs[1] = {script=0x05eb3, palette=0x3, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x12, y=0x11, speed=0x2, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[2] = NPC{
			stage = stage,
			standPos = vec3(18, 46, 0),
			anim = anims[1+22],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc1?()
			end,
		}
		-- maps[244].npcs[2] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0e, speed=0x2, graphics=16, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = NPC{
			stage = stage,
			standPos = vec3(17, 49, 0),
			anim = anims[1+16],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc2?()
			end,
		}
		-- maps[244].npcs[3] = {script=0x05eb3, palette=0x0, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x13, y=0x0e, speed=0x2, graphics=6, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = NPC{
			stage = stage,
			standPos = vec3(19, 49, 0),
			anim = anims[1+6],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc3?()
			end,
		}
		-- maps[244].npcs[4] = {script=0x05eb3, palette=0x2, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x0d, speed=0x2, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[5] = NPC{
			stage = stage,
			standPos = vec3(20, 50, 0),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc4?()
			end,
		}
		-- maps[244].npcs[5] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x0e, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[6] = NPC{
			stage = stage,
			standPos = vec3(21, 49, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc5?()
			end,
		}
		-- maps[244].npcs[6] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x13, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[7] = NPC{
			stage = stage,
			standPos = vec3(19, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc6?()
			end,
		}
		-- maps[244].npcs[7] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[8] = NPC{
			stage = stage,
			standPos = vec3(20, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc7?()
			end,
		}
		-- maps[244].npcs[8] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x15, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[9] = NPC{
			stage = stage,
			standPos = vec3(21, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc8?()
			end,
		}
		-- maps[244].npcs[9] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x16, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[10] = NPC{
			stage = stage,
			standPos = vec3(22, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc9?()
			end,
		}
		-- maps[244].npcs[10] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[11] = NPC{
			stage = stage,
			standPos = vec3(23, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc10?()
			end,
		}
		-- maps[244].npcs[11] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[12] = NPC{
			stage = stage,
			standPos = vec3(24, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc11?()
			end,
		}
		-- maps[244].npcs[12] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x19, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[13] = NPC{
			stage = stage,
			standPos = vec3(25, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc12?()
			end,
		}
		-- maps[244].npcs[13] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0b, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[14] = NPC{
			stage = stage,
			standPos = vec3(11, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc13?()
			end,
		}
		-- maps[244].npcs[14] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0c, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[15] = NPC{
			stage = stage,
			standPos = vec3(12, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc14?()
			end,
		}
		-- maps[244].npcs[15] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[16] = NPC{
			stage = stage,
			standPos = vec3(13, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc15?()
			end,
		}
		-- maps[244].npcs[16] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[17] = NPC{
			stage = stage,
			standPos = vec3(14, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc16?()
			end,
		}
		-- maps[244].npcs[17] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[18] = NPC{
			stage = stage,
			standPos = vec3(15, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc17?()
			end,
		}
		-- maps[244].npcs[18] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[19] = NPC{
			stage = stage,
			standPos = vec3(16, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc18?()
			end,
		}
		-- maps[244].npcs[19] = {script=0x05eb3, palette=0x1, flag=0x32c, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[20] = NPC{
			stage = stage,
			standPos = vec3(17, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 0),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc19?()
			end,
		}
		-- maps[244].npcs[20] = {script=0x286eb, palette=0x1, flag=0x32f, vramAddr=0x6b, hflip=true, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x0b, showRider_or_specialGraphics=true, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[21] = NPC{
			stage = stage,
			standPos = vec3(11, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc20?()
			end,
		}
		-- maps[244].npcs[21] = {script=0x286ff, palette=0x1, flag=0x32f, vramAddr=0x7f, hflip=true, masterNPC=0x06, masterOffset=0x4, isSlave=true, x=0x19, showRider_or_specialGraphics=true, y=0x17, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[22] = NPC{
			stage = stage,
			standPos = vec3(25, 40, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc21?()
			end,
		}
		-- maps[244].npcs[22] = {script=0x28713, palette=0x1, flag=0x32f, vramAddr=0x13, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x10, showRider_or_specialGraphics=true, y=0x0e, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[23] = NPC{
			stage = stage,
			standPos = vec3(16, 49, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc22?()
			end,
		}
		-- maps[244].npcs[23] = {script=0x28727, palette=0x1, flag=0x32f, vramAddr=0x27, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x14, showRider_or_specialGraphics=true, y=0x0e, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x2, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[24] = NPC{
			stage = stage,
			standPos = vec3(20, 49, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 2,
			onAct = |ent, clientEnt, client|do
				map244_npc23?()
			end,
		}
		-- maps[244].npcs[24] = {script=0x287a6, palette=0x1, flag=0x334, vramAddr=0x26, hflip=true, masterNPC=0x07, masterOffset=0x4, isSlave=true, x=0x0a, y=0x11, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[25] = NPC{
			stage = stage,
			standPos = vec3(10, 46, 0),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			dirIndex = 3 & (1 - 3),
			wanderIdle = true,
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map244_npc24?()
			end,
		}
		-- maps[244].npcs[25] = {script=0x292b1, palette=0x3, flag=0x336, vramAddr=0x31, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x12, y=0x18, speed=0x1, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[26] = NPC{
			stage = stage,
			standPos = vec3(18, 39, 0),
			anim = anims[1+22],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			dirIndex = 3 & (1 - 2),
			walkSpeed = 6 * 1,
			onAct = |ent, clientEnt, client|do
				map244_npc25?()
			end,
		}

		-- maps[244].doors[0] = {pos={x=13, y=19}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=9, y=51}}
		Entrance{
			stage = stage,
			standPos = vec3(13, 44, 0),
			destStageIndex = 250,
			destPos = vec3(9, -51, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[244].doors[1] = {pos={x=23, y=19}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=65, y=52}}
		Entrance{
			stage = stage,
			standPos = vec3(23, 44, 0),
			destStageIndex = 250,
			destPos = vec3(65, -52, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

		-- maps[244].doors[2] = {pos={x=18, y=11}, mapIndex=250, destFacingDir=0, unknown_3_6=0, dest={x=112, y=61}}
		Entrance{
			stage = stage,
			standPos = vec3(18, 52, 0),
			destStageIndex = 250,
			destPos = vec3(112, -61, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}

	end,
}


end
