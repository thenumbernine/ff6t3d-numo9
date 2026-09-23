-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 241
return {
	name = "generated maps #241",
	originalName = nil,
	originalIndex = 241,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe80 >> 8),
	paletteOffset = 0xe80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[241].npcs[0] = {script=0x00002, palette=0x6, flag=0x344, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x10, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=143, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(16, 58, -1),
			anim = anims[1+143],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc0", ...)
		}
		-- maps[241].npcs[1] = {script=0x10000, palette=0x6, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(16, 57, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc1", ...)
		}
		-- maps[241].npcs[2] = {script=0x10001, palette=0x6, flag=0x344, vramAddr=0x01, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x11, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=145, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(17, 57, -1),
			anim = anims[1+145],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc2", ...)
		}
		-- maps[241].npcs[3] = {script=0x10000, palette=0x6, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(16, 56, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc3", ...)
		}
		-- maps[241].npcs[4] = {script=0x00084, palette=0x6, flag=0x344, vramAddr=0x04, hflip=true, masterNPC=0x00, masterOffset=0x0, x=0x13, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=143, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(19, 58, -1),
			anim = anims[1+143],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc4", ...)
		}
		-- maps[241].npcs[5] = {script=0x10086, palette=0x6, flag=0x344, vramAddr=0x06, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x14, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(20, 57, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc5", ...)
		}
		-- maps[241].npcs[6] = {script=0x10087, palette=0x6, flag=0x344, vramAddr=0x07, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x13, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=145, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[7] = Entity{
			stage = stage,
			standPos = vec3(19, 57, -1),
			anim = anims[1+145],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc6", ...)
		}
		-- maps[241].npcs[7] = {script=0x10086, palette=0x6, flag=0x344, vramAddr=0x06, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x14, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[8] = Entity{
			stage = stage,
			standPos = vec3(20, 56, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc7", ...)
		}
		-- maps[241].npcs[8] = {script=0x10000, palette=0x6, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[9] = Entity{
			stage = stage,
			standPos = vec3(16, 58, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc8", ...)
		}
		-- maps[241].npcs[9] = {script=0x10086, palette=0x6, flag=0x344, vramAddr=0x06, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x14, showRider_or_specialGraphics=true, y=0x05, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[10] = Entity{
			stage = stage,
			standPos = vec3(20, 58, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc9", ...)
		}
		-- maps[241].npcs[10] = {script=0x10000, palette=0x6, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[11] = Entity{
			stage = stage,
			standPos = vec3(16, 57, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc10", ...)
		}
		-- maps[241].npcs[11] = {script=0x10086, palette=0x6, flag=0x344, vramAddr=0x06, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x14, showRider_or_specialGraphics=true, y=0x06, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[12] = Entity{
			stage = stage,
			standPos = vec3(20, 57, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc11", ...)
		}
		-- maps[241].npcs[12] = {script=0x10000, palette=0x6, flag=0x344, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x10, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[13] = Entity{
			stage = stage,
			standPos = vec3(16, 56, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc12", ...)
		}
		-- maps[241].npcs[13] = {script=0x10086, palette=0x6, flag=0x344, vramAddr=0x06, hflip=true, masterNPC=0x00, masterOffset=0x0, masterOffsetAxis=true, x=0x14, showRider_or_specialGraphics=true, y=0x07, speed=0x0, graphics=144, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[14] = Entity{
			stage = stage,
			standPos = vec3(20, 56, -1),
			anim = anims[1+144],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 836,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map241_npc13", ...)
		}
	end,
}
