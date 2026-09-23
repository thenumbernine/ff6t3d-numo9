-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 174
return {
	name = "generated maps #174",
	originalName = nil,
	originalIndex = 174,
	size = {32, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe00 >> 8),
	paletteOffset = 0xe00 & 0xff,
	randomBattleIndex = 0,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[174].npcs[0] = {script=0x05eb3, palette=0x1, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x07, speed=0x2, graphics=35, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(23, 8, -1),
			anim = anims[1+35],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map174_npc0", ...)
		}
		-- maps[174].npcs[1] = {script=0x05eb3, palette=0x0, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x07, speed=0x2, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(23, 8, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map174_npc1", ...)
		}
	end,
}
