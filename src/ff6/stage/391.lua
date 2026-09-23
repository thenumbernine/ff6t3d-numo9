-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 391 - SEALED GATE
return {
	name = "generated maps #391",
	originalName = "SEALED GATE",
	originalIndex = 391,
	size = {16, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1080 >> 8),
	paletteOffset = 0x1080 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[391].npcs[0] = {script=0x1c000, palette=0x7, flag=0x168, vramAddr=0x00, masterNPC=0x00, masterOffset=0x6, masterOffsetAxis=true, x=0x07, showRider_or_specialGraphics=true, y=0x05, speed=0x1, graphics=134, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(7, 26, -1),
			anim = anims[1+134],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 360,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map391_npc0", ...)
		}
		-- maps[391].npcs[1] = {script=0x1c182, palette=0x7, flag=0x168, vramAddr=0x02, hflip=true, masterNPC=0x01, masterOffset=0x6, masterOffsetAxis=true, x=0x08, showRider_or_specialGraphics=true, y=0x05, speed=0x1, graphics=134, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(8, 26, -1),
			anim = anims[1+134],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 360,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map391_npc1", ...)
		}
		-- maps[391].npcs[2] = {script=0x1c204, palette=0x7, flag=0x168, vramAddr=0x04, masterNPC=0x02, masterOffset=0x6, masterOffsetAxis=true, x=0x07, showRider_or_specialGraphics=true, y=0x07, speed=0x1, graphics=135, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(7, 24, -1),
			anim = anims[1+135],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 360,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map391_npc2", ...)
		}
		-- maps[391].npcs[3] = {script=0x1c305, palette=0x7, flag=0x168, vramAddr=0x05, masterNPC=0x03, masterOffset=0x6, masterOffsetAxis=true, x=0x08, showRider_or_specialGraphics=true, y=0x07, speed=0x1, graphics=136, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(8, 24, -1),
			anim = anims[1+136],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 360,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map391_npc3", ...)
		}
		-- maps[391].npcs[4] = {script=0x1c486, palette=0x7, flag=0x168, vramAddr=0x06, hflip=true, masterNPC=0x04, masterOffset=0x6, masterOffsetAxis=true, x=0x09, showRider_or_specialGraphics=true, y=0x07, speed=0x1, graphics=135, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(9, 24, -1),
			anim = anims[1+135],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 360,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map391_npc4", ...)
		}
		-- maps[391].npcs[5] = {script=0x1c587, palette=0x7, flag=0x168, vramAddr=0x07, hflip=true, masterNPC=0x05, masterOffset=0x6, masterOffsetAxis=true, x=0x08, showRider_or_specialGraphics=true, y=0x07, speed=0x1, graphics=136, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(8, 24, -1),
			anim = anims[1+136],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 360,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map391_npc5", ...)
		}
		-- maps[391].npcs[6] = {script=0x139ca, palette=0x3, flag=0x16e, vramAddr=0x4a, hflip=true, masterNPC=0x19, masterOffset=0x1, masterOffsetAxis=true, x=0x08, y=0x13, speed=0x1, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(8, 12, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 366,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map391_npc6", ...)
		}
		-- maps[391].npcs[7] = {script=0x139ca, palette=0x1, flag=0x16f, vramAddr=0x4a, hflip=true, masterNPC=0x19, masterOffset=0x1, masterOffsetAxis=true, x=0x07, y=0x12, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(7, 13, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 367,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc7", ...)
		}
		-- maps[391].npcs[8] = {script=0x139ca, palette=0x1, flag=0x170, vramAddr=0x4a, hflip=true, masterNPC=0x19, masterOffset=0x1, masterOffsetAxis=true, x=0x09, y=0x12, speed=0x2, graphics=14, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(9, 13, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 368,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc8", ...)
		}
		-- maps[391].npcs[9] = {script=0x05eb3, palette=0x3, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x10, speed=0x2, graphics=22, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(8, 15, -1),
			anim = anims[1+22],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc9", ...)
		}
		-- maps[391].npcs[10] = {script=0x00a20, palette=0x6, flag=0x1fe, vramAddr=0x20, masterNPC=0x0a, masterOffset=0x0, x=0x04, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(4, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc10", ...)
		}
		-- maps[391].npcs[11] = {script=0x04b21, palette=0x6, flag=0x1fe, vramAddr=0x21, masterNPC=0x0b, masterOffset=0x2, x=0x05, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(5, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc11", ...)
		}
		-- maps[391].npcs[12] = {script=0x06c22, palette=0x6, flag=0x1fe, vramAddr=0x22, masterNPC=0x0c, masterOffset=0x3, x=0x06, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(6, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc12", ...)
		}
		-- maps[391].npcs[13] = {script=0x00d23, palette=0x6, flag=0x1fe, vramAddr=0x23, masterNPC=0x0d, masterOffset=0x0, x=0x07, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(7, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc13", ...)
		}
		-- maps[391].npcs[14] = {script=0x18e24, palette=0x6, flag=0x1fe, vramAddr=0x24, masterNPC=0x0e, masterOffset=0x4, masterOffsetAxis=true, x=0x09, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[15] = Entity{
			stage = stage,
			standPos = vec3(9, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc14", ...)
		}
		-- maps[391].npcs[15] = {script=0x18f25, palette=0x6, flag=0x1fe, vramAddr=0x25, masterNPC=0x0f, masterOffset=0x4, masterOffsetAxis=true, x=0x0a, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[16] = Entity{
			stage = stage,
			standPos = vec3(10, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc15", ...)
		}
		-- maps[391].npcs[16] = {script=0x11026, palette=0x6, flag=0x1fe, vramAddr=0x26, masterNPC=0x10, masterOffset=0x0, masterOffsetAxis=true, x=0x0b, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[17] = Entity{
			stage = stage,
			standPos = vec3(11, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc16", ...)
		}
		-- maps[391].npcs[17] = {script=0x09127, palette=0x6, flag=0x1fe, vramAddr=0x27, masterNPC=0x11, masterOffset=0x4, x=0x0c, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[18] = Entity{
			stage = stage,
			standPos = vec3(12, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc17", ...)
		}
		-- maps[391].npcs[18] = {script=0x19230, palette=0x6, flag=0x1fe, vramAddr=0x30, masterNPC=0x12, masterOffset=0x4, masterOffsetAxis=true, x=0x02, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[19] = Entity{
			stage = stage,
			standPos = vec3(2, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc18", ...)
		}
		-- maps[391].npcs[19] = {script=0x07331, palette=0x6, flag=0x1fe, vramAddr=0x31, masterNPC=0x13, masterOffset=0x3, x=0x03, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[20] = Entity{
			stage = stage,
			standPos = vec3(3, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc19", ...)
		}
		-- maps[391].npcs[20] = {script=0x19432, palette=0x6, flag=0x1fe, vramAddr=0x32, masterNPC=0x14, masterOffset=0x4, masterOffsetAxis=true, x=0x0d, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[21] = Entity{
			stage = stage,
			standPos = vec3(13, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc20", ...)
		}
		-- maps[391].npcs[21] = {script=0x0d533, palette=0x6, flag=0x1fe, vramAddr=0x33, masterNPC=0x15, masterOffset=0x6, x=0x0e, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[22] = Entity{
			stage = stage,
			standPos = vec3(14, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc21", ...)
		}
		-- maps[391].npcs[22] = {script=0x1b634, palette=0x6, flag=0x1fe, vramAddr=0x34, masterNPC=0x16, masterOffset=0x5, masterOffsetAxis=true, x=0x00, showRider_or_specialGraphics=true, y=0x00, speed=0x2, graphics=118, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x2, animation=0x0}
		npcs[23] = Entity{
			stage = stage,
			standPos = vec3(0, 31, -1),
			anim = anims[1+118],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 510,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map391_npc22", ...)
		}
		-- maps[391].npcs[23] = {script=0x05eb3, palette=0x6, flag=0x1fb, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x09, speed=0x1, graphics=107, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[24] = Entity{
			stage = stage,
			standPos = vec3(8, 22, -1),
			anim = anims[1+107],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 507,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map391_npc23", ...)
		}

		-- maps[391].touchTriggers[0] = {pos={x=8, y=21}, script={lo=14794, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map391_touch0", ...),
		})

		-- maps[391].doors[0] = {pos={x=8, y=22}, mapIndex=384, showDestName=true, destFacingDir=2, unknown_3_6=0, dest={x=10, y=27}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 384,
				pos = {10, 27},
				dir = 2,
				showDestName = true,
			},
		})
	end,
}
