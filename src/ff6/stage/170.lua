-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 170
return {
	name = "generated maps #170",
	originalName = nil,
	originalIndex = 170,
	size = {16, 16},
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
		-- maps[170].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x0c, speed=0x2, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(7, 3, -1),
			anim = anims[1+35],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map170_npc0", ...)
		}
		-- maps[170].npcs[1] = {script=0x05eb3, palette=0x1, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x06, y=0x08, speed=0x2, graphics=30, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(6, 7, -1),
			anim = anims[1+30],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map170_npc1", ...)
		}
	end,
}
