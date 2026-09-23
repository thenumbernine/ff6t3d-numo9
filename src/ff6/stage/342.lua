-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 342 - THAMASA
return {
	name = "generated maps #342",
	originalName = "THAMASA",
	originalIndex = 342,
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
		-- maps[342].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x174, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x14, speed=0x1, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(8, 43, -1),
			anim = anims[1+35],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 372,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map342_npc0", ...)
		}
		-- maps[342].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x175, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x0f, speed=0x0, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(8, 48, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 373,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map342_npc1", ...)
		}
	end,
}
