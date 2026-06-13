return |stageArgs, mapTouch|do
local vec3 = require 'vec.vec3'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local Stage = require 'stage'
local anims = require 'anims'
local items = require 'items'
local Treasure = require 'treasure'
local Entity = require 'entity'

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
		npcs[1] = Entity{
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
		npcs[2] = Entity{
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
		npcs[3] = Entity{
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
		npcs[4] = Entity{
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
		npcs[5] = Entity{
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
		npcs[6] = Entity{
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
		npcs[7] = Entity{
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
		npcs[8] = Entity{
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
		npcs[9] = Entity{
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
		npcs[10] = Entity{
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
		npcs[11] = Entity{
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
		npcs[12] = Entity{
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
		npcs[13] = Entity{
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
		npcs[14] = Entity{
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
		npcs[15] = Entity{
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
		npcs[16] = Entity{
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
		npcs[17] = Entity{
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
		npcs[18] = Entity{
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
		npcs[19] = Entity{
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
		npcs[20] = Entity{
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
		npcs[21] = Entity{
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
		npcs[22] = Entity{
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
		npcs[23] = Entity{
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
		npcs[24] = Entity{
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
		npcs[25] = Entity{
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
		npcs[26] = Entity{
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
			destStage = "generated maps #250",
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
			destStage = "generated maps #250",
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
			destStage = "generated maps #250",
			destPos = vec3(112, -61, 0),
			turnDirIndex = 3 & (1 - 0),
			zLevel = 0,
			setParentMap = 0,
			showDestName = 0,
		}
	end,
}

end
