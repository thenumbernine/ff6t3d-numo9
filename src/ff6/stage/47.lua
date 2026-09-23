-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 47 - SOUTH FIGARO
return {
	name = "generated maps #47",
	originalName = "SOUTH FIGARO",
	originalIndex = 47,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x180 >> 8),
	paletteOffset = 0x180 & 0xff,
	wavyLayer3 = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[47].npcs[0] = {script=0x077d7, palette=0x1, flag=0x000, vramAddr=0x57, hflip=true, masterNPC=0x17, masterOffset=0x3, x=0x34, y=0x2a, speed=0x2, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(52, 21, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map47_npc0", ...)
		}
		-- maps[47].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x34, y=0x29, speed=0x2, graphics=84, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(52, 22, -1),
			anim = anims[1+84],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map47_npc1", ...)
		}
	end,
}
