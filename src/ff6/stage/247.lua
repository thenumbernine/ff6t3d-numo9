-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 247 - CAFE
return {
	name = "generated maps #247",
	originalName = "CAFE",
	originalIndex = 247,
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
		-- maps[247].npcs[0] = {script=0x295f3, palette=0x1, flag=0x32b, vramAddr=0x73, hflip=true, masterNPC=0x15, masterOffset=0x4, isSlave=true, x=0x33, y=0x0d, speed=0x1, graphics=54, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(51, 50, -1),
			anim = anims[1+54],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map247_npc0", ...)
		}
		-- maps[247].npcs[1] = {script=0x295ff, palette=0x0, flag=0x32b, vramAddr=0x7f, hflip=true, masterNPC=0x15, masterOffset=0x4, isSlave=true, x=0x2b, y=0x0e, speed=0x2, graphics=24, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(43, 49, -1),
			anim = anims[1+24],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map247_npc1", ...)
		}
		-- maps[247].npcs[2] = {script=0x295f7, palette=0x1, flag=0x32b, vramAddr=0x77, hflip=true, masterNPC=0x15, masterOffset=0x4, isSlave=true, x=0x2d, y=0x0b, speed=0x1, graphics=14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(45, 52, -1),
			anim = anims[1+14],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map247_npc2", ...)
		}
		-- maps[247].npcs[3] = {script=0x295fb, palette=0x1, flag=0x32b, vramAddr=0x7b, hflip=true, masterNPC=0x15, masterOffset=0x4, isSlave=true, x=0x30, y=0x0a, speed=0x1, graphics=27, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(48, 53, -1),
			anim = anims[1+27],
			palette = paletteBlobIndexForName!['Characters #1'] + (1 >> 4),
			paletteOffset = (1 & 0xf) << 4,
			npcFlag = 811,
			dirIndex = getDirFromFF6(2),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map247_npc3", ...)
		}
		-- maps[247].npcs[4] = {script=0x2929f, palette=0x3, flag=0x337, vramAddr=0x1f, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x29, y=0x0d, speed=0x1, graphics=11, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(41, 50, -1),
			anim = anims[1+11],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 823,
			dirIndex = getDirFromFF6(1),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map247_npc4", ...)
		}
		-- maps[247].npcs[5] = {script=0x292a8, palette=0x5, flag=0x338, vramAddr=0x28, hflip=true, masterNPC=0x12, masterOffset=0x4, isSlave=true, x=0x2d, y=0x0d, speed=0x1, graphics=10, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
		npcs[6] = Entity{
			stage = stage,
			standPos = vec3(45, 50, -1),
			anim = anims[1+10],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 824,
			dirIndex = getDirFromFF6(0),
			wanderIdle = true,
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map247_npc5", ...)
		}

		-- maps[247].touchTriggers[0] = {pos={x=47, y=20}, script={lo=37701, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map247_touch0", ...),
		})
	end,
}
