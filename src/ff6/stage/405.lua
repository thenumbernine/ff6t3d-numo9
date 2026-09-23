-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 405
return {
	name = "generated maps #405",
	originalName = nil,
	originalIndex = 405,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	randomBattleIndex = 194,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[405].npcs[0] = {script=0x170c7, palette=0x5, flag=0x25d, vramAddr=0x47, hflip=true, masterNPC=0x10, masterOffset=0x3, masterOffsetAxis=true, x=0x17, y=0x11, speed=0x2, graphics=101, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(23, 14, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 605,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map405_npc0", ...)
		}
		-- maps[405].npcs[1] = {script=0x05eb3, palette=0x7, flag=0x2f7, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x12, speed=0x0, graphics=84, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x1}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(23, 13, -1),
			anim = anims[1+84],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 759,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map405_npc1", ...)
		}
		-- maps[405].npcs[2] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x07, y=0x05, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(7, 26, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map405_npc2", ...)
		}
		-- maps[405].npcs[3] = {script=0x171d2, palette=0x0, flag=0x25e, vramAddr=0x52, hflip=true, masterNPC=0x11, masterOffset=0x3, masterOffsetAxis=true, x=0x17, y=0x05, speed=0x1, graphics=61, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(23, 26, -1),
			anim = anims[1+61],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 606,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(1),
			onAct = |...| npcAct("map405_npc3", ...)
		}
		-- maps[405].npcs[4] = {script=0x05eb3, palette=0x3, flag=0x25f, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x17, y=0x06, speed=0x0, graphics=7, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x3, animation=0x0}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(23, 25, -1),
			anim = anims[1+7],
			palette = paletteBlobIndexForName!['Characters #1'] + (3 >> 4),
			paletteOffset = (3 & 0xf) << 4,
			npcFlag = 607,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map405_npc4", ...)
		}

		-- maps[405].touchTriggers[0] = {pos={x=23, y=19}, script={lo=28871, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map405_touch0", ...),
		})

		-- maps[405].touchTriggers[1] = {pos={x=8, y=9}, script={lo=28347, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 22, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map405_touch1", ...),
		})

		-- maps[405].touchTriggers[2] = {pos={x=7, y=15}, script={lo=28358, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 16, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map405_touch2", ...),
		})

		-- maps[405].touchTriggers[3] = {pos={x=23, y=22}, script={lo=28375, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map405_touch3", ...),
		})

		-- maps[405].touchTriggers[4] = {pos={x=7, y=5}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map405_touch4", ...),
		})

		-- maps[405].touchTriggers[5] = {pos={x=23, y=7}, script={lo=29116, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 24, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map405_touch5", ...),
		})

		-- maps[405].touchTriggers[6] = {pos={x=7, y=24}, script={lo=28235, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map405_touch6", ...),
		})
	end,
}
