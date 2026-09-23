-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 5
return {
	name = "generated maps #5",
	originalName = nil,
	originalIndex = 5,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x780 >> 8),
	paletteOffset = 0x780 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[5].npcs[0] = {script=0x05eb3, palette=0x5, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x00, y=0x00, speed=0x2, graphics=10, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(0, 15, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map5_npc0", ...)
		}
	end,
}
