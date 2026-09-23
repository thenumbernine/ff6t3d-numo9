-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 182 - THAMASA
return {
	name = "generated maps #182",
	originalName = "THAMASA",
	originalIndex = 182,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x80 >> 8),
	paletteOffset = 0x80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[182].npcs[0] = {script=0x00000, palette=0x7, flag=0x0a0, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x21, showRider_or_specialGraphics=true, y=0x17, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(33, 40, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map182_npc0", ...)
		}
		-- maps[182].npcs[1] = {script=0x00002, palette=0x7, flag=0x0a0, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x23, showRider_or_specialGraphics=true, y=0x17, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(35, 40, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map182_npc1", ...)
		}
		-- maps[182].npcs[2] = {script=0x00020, palette=0x7, flag=0x0a0, vramAddr=0x20, masterNPC=0x00, masterOffset=0x0, x=0x21, showRider_or_specialGraphics=true, y=0x19, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(33, 38, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map182_npc2", ...)
		}
		-- maps[182].npcs[3] = {script=0x00022, palette=0x7, flag=0x0a0, vramAddr=0x22, masterNPC=0x00, masterOffset=0x0, x=0x23, showRider_or_specialGraphics=true, y=0x19, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(35, 38, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map182_npc3", ...)
		}
		-- maps[182].npcs[4] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x18, y=0x22, speed=0x1, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(24, 29, -1),
			anim = anims[1+35],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map182_npc4", ...)
		}
		-- maps[182].npcs[5] = {script=0x05eb3, palette=0x2, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x1a, speed=0x2, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(15, 37, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map182_npc5", ...)
		}
		-- maps[182].npcs[6] = {script=0x05eb3, palette=0x4, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x1c, y=0x12, speed=0x3, graphics=25, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(28, 45, -1),
			anim = anims[1+25],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map182_npc6", ...)
		}
	end,
}
