-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 190 - LETE RIVER
return {
	name = "generated maps #190",
	originalName = "LETE RIVER",
	originalIndex = 190,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x380 >> 8),
	paletteOffset = 0x380 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[190].npcs[0] = {script=0x05eb3, palette=0x4, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x31, y=0x29, speed=0x3, graphics=103, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(49, 22, -1),
			anim = anims[1+103],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map190_npc0", ...)
		}
	end,
}
