-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 9
return {
	name = "generated maps #9",
	originalName = nil,
	originalIndex = 9,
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
		-- maps[9].npcs[0] = {script=0x084ab, palette=0x1, flag=0x029, vramAddr=0x2b, hflip=true, masterNPC=0x04, masterOffset=0x4, x=0x05, y=0x08, speed=0x2, graphics=1, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(5, 7, -1),
			anim = anims[1+1],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 41,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map9_npc0", ...)
		}
		-- maps[9].npcs[1] = {script=0x10a1c, palette=0x0, flag=0x02a, vramAddr=0x1c, masterNPC=0x0a, masterOffset=0x0, masterOffsetAxis=true, x=0x0b, y=0x08, speed=0x3, graphics=5, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(11, 7, -1),
			anim = anims[1+5],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 42,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map9_npc1", ...)
		}
		-- maps[9].npcs[2] = {script=0x1094e, palette=0x3, flag=0x02b, vramAddr=0x4e, masterNPC=0x09, masterOffset=0x0, masterOffsetAxis=true, x=0x08, y=0x0a, speed=0x2, graphics=17, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(8, 5, -1),
			anim = anims[1+17],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 43,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map9_npc2", ...)
		}
		-- maps[9].npcs[3] = {script=0x1094e, palette=0x2, flag=0x02c, vramAddr=0x4e, masterNPC=0x09, masterOffset=0x0, masterOffsetAxis=true, x=0x07, y=0x0b, speed=0x3, graphics=0, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(7, 4, -1),
			anim = anims[1+0],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 44,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map9_npc3", ...)
		}
		-- maps[9].npcs[4] = {script=0x1094e, palette=0x0, flag=0x02d, vramAddr=0x4e, masterNPC=0x09, masterOffset=0x0, masterOffsetAxis=true, x=0x09, y=0x0b, speed=0x2, graphics=4, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(9, 4, -1),
			anim = anims[1+4],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 45,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map9_npc4", ...)
		}
		-- maps[9].npcs[5] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x06, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(8, 9, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map9_npc5", ...)
		}

		-- maps[9].touchTriggers[0] = {pos={x=8, y=6}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map9_touch0", ...),
		})
	end,
}
