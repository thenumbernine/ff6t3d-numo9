-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 245 - INN
return {
	name = "generated maps #245",
	originalName = "INN",
	originalIndex = 245,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	allowWarp = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[245].npcs[0] = {script=0x29455, palette=0x1, flag=0x32b, vramAddr=0x55, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x10, y=0x32, speed=0x1, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(16, 13, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map245_npc0", ...)
		}
		-- maps[245].npcs[1] = {script=0x29459, palette=0x0, flag=0x32b, vramAddr=0x59, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x11, y=0x32, speed=0x1, graphics=37, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(17, 13, -1),
			anim = anims[1+37],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map245_npc1", ...)
		}
		-- maps[245].npcs[2] = {script=0x2945d, palette=0x3, flag=0x32b, vramAddr=0x5d, masterNPC=0x14, masterOffset=0x4, isSlave=true, x=0x07, y=0x35, speed=0x1, graphics=49, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(7, 10, -1),
			anim = anims[1+49],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map245_npc2", ...)
		}

		-- maps[245].touchTriggers[0] = {pos={x=7, y=58}, script={lo=37621, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map245_touch0", ...),
		})
	end,
}
