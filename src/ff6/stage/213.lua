-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 213 - MT. CRESCENT
return {
	name = "generated maps #213",
	originalName = "MT. CRESCENT",
	originalIndex = 213,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[213].npcs[0] = {script=0x00000, palette=0x7, flag=0x0a0, vramAddr=0x00, masterNPC=0x00, masterOffset=0x0, x=0x15, showRider_or_specialGraphics=true, y=0x10, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(21, 15, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map213_npc0", ...)
		}
		-- maps[213].npcs[1] = {script=0x00002, palette=0x7, flag=0x0a0, vramAddr=0x02, masterNPC=0x00, masterOffset=0x0, x=0x17, showRider_or_specialGraphics=true, y=0x10, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(23, 15, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map213_npc1", ...)
		}
		-- maps[213].npcs[2] = {script=0x00020, palette=0x7, flag=0x0a0, vramAddr=0x20, masterNPC=0x00, masterOffset=0x0, x=0x15, showRider_or_specialGraphics=true, y=0x12, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(21, 13, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map213_npc2", ...)
		}
		-- maps[213].npcs[3] = {script=0x00022, palette=0x7, flag=0x0a0, vramAddr=0x22, masterNPC=0x00, masterOffset=0x0, x=0x17, showRider_or_specialGraphics=true, y=0x12, speed=0x0, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(23, 13, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 160,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map213_npc3", ...)
		}
	end,
}
