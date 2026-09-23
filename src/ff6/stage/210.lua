-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 210 - DOMA CASTLE
return {
	name = "generated maps #210",
	originalName = "DOMA CASTLE",
	originalIndex = 210,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x100 >> 8),
	paletteOffset = 0x100 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[210].npcs[0] = {script=0x00000, palette=0x7, flag=0x0a0, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x0d, showRider_or_specialGraphics=true, y=0x27, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(13, 24, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map210_npc0", ...)
		}
		-- maps[210].npcs[1] = {script=0x00002, palette=0x7, flag=0x0a0, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x0f, showRider_or_specialGraphics=true, y=0x27, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(15, 24, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map210_npc1", ...)
		}
		-- maps[210].npcs[2] = {script=0x00020, palette=0x7, flag=0x0a0, vramAddr=0x20, masterNPC=0x00, masterOffset=0x0, x=0x0d, showRider_or_specialGraphics=true, y=0x29, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(13, 22, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map210_npc2", ...)
		}
		-- maps[210].npcs[3] = {script=0x00022, palette=0x7, flag=0x0a0, vramAddr=0x22, masterNPC=0x00, masterOffset=0x0, x=0x0f, showRider_or_specialGraphics=true, y=0x29, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(15, 22, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map210_npc3", ...)
		}
	end,
}
