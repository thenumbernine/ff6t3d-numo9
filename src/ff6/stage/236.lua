-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 236
return {
	name = "generated maps #236",
	originalName = nil,
	originalIndex = 236,
	size = {16, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x0 >> 8),
	paletteOffset = 0x0 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[236].npcs[0] = {script=0x0bf27, palette=0x3, flag=0x0ff, vramAddr=0x27, masterNPC=0x1f, masterOffset=0x5, x=0x0c, y=0x13, speed=0x3, graphics=88, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(12, 12, -1),
			anim = anims[1+88],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map236_npc0", ...)
		}
		-- maps[236].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x08, y=0x00, speed=0x3, graphics=106, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x3, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(8, 31, -1),
			anim = anims[1+106],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map236_npc1", ...)
		}
		-- maps[236].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x0ff, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x0d, y=0x0f, speed=0x2, graphics=34, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(13, 16, -1),
			anim = anims[1+34],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 255,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map236_npc2", ...)
		}
		-- maps[236].npcs[3] = {script=0x0bd35, palette=0x4, flag=0x000, vramAddr=0x35, masterNPC=0x1d, masterOffset=0x5, x=0x0c, y=0x0e, speed=0x1, graphics=28, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(12, 17, -1),
			anim = anims[1+28],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map236_npc3", ...)
		}

		-- maps[236].touchTriggers[0] = {pos={x=8, y=9}, script={lo=48749, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map236_touch0", ...),
		})
	end,
}
