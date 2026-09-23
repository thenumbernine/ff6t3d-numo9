-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 283
return {
	name = "generated maps #283",
	originalName = nil,
	originalIndex = 283,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 168,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[283].npcs[0] = {script=0x2d6eb, palette=0x4, flag=0x359, vramAddr=0x6b, hflip=true, masterNPC=0x16, masterOffset=0x6, isSlave=true, x=0x39, y=0x0f, speed=0x2, graphics=71, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(57, 48, -1),
			anim = anims[1+71],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 857,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map283_npc0", ...)
		}
		-- maps[283].npcs[1] = {script=0x2d793, palette=0x5, flag=0x35b, vramAddr=0x13, hflip=true, masterNPC=0x17, masterOffset=0x6, isSlave=true, x=0x3b, y=0x0d, speed=0x2, graphics=13, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(59, 50, -1),
			anim = anims[1+13],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 859,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map283_npc1", ...)
		}
		-- maps[283].npcs[2] = {script=0x05eb3, palette=0x2, flag=0x35a, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x39, y=0x0f, speed=0x1, graphics=91, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(57, 48, -1),
			anim = anims[1+91],
			palette = paletteBlobIndexForName!['Characters #1'] + (2 >> 4),
			paletteOffset = (2 & 0xf) << 4,
			npcFlag = 858,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map283_npc2", ...)
		}

		-- maps[283].touchTriggers[0] = {pos={x=57, y=7}, script={lo=14393, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 56, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map283_touch0", ...),
		})
	end,
}
