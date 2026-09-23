-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 336
return {
	name = "generated maps #336",
	originalName = nil,
	originalIndex = 336,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[336].npcs[0] = {script=0x05eb3, palette=0x3, flag=0x09a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0f, y=0x0d, speed=0x0, graphics=21, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 18, -1),
			anim = anims[1+21],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 154,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map336_npc0", ...)
		}
		-- maps[336].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0e, y=0x0c, speed=0x0, graphics=107, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(14, 19, -1),
			anim = anims[1+107],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map336_npc1", ...)
		}
		-- maps[336].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x10, y=0x0c, speed=0x0, graphics=107, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(16, 19, -1),
			anim = anims[1+107],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map336_npc2", ...)
		}
		-- maps[336].npcs[3] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x0b, speed=0x0, graphics=107, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(13, 20, -1),
			anim = anims[1+107],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map336_npc3", ...)
		}
		-- maps[336].npcs[4] = {script=0x05eb3, palette=0x6, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x11, y=0x0b, speed=0x0, graphics=107, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(17, 20, -1),
			anim = anims[1+107],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map336_npc4", ...)
		}
	end,
}
