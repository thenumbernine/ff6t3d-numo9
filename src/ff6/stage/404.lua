-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 404
return {
	name = "generated maps #404",
	originalName = nil,
	originalIndex = 404,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	randomBattleIndex = 193,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[404].npcs[0] = {script=0x17446, palette=0x5, flag=0x200, vramAddr=0x46, masterNPC=0x14, masterOffset=0x3, masterOffsetAxis=true, x=0x0f, y=0x0f, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(15, 16, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map404_npc0", ...)
		}
		-- maps[404].npcs[1] = {script=0x17459, palette=0x5, flag=0x200, vramAddr=0x59, masterNPC=0x14, masterOffset=0x3, masterOffsetAxis=true, x=0x05, y=0x1b, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(5, 4, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map404_npc1", ...)
		}
		-- maps[404].npcs[2] = {script=0x1746c, palette=0x5, flag=0x200, vramAddr=0x6c, masterNPC=0x14, masterOffset=0x3, masterOffsetAxis=true, x=0x16, y=0x1c, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[3] = Entity{
			stage = stage,
			standPos = vec3(22, 3, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map404_npc2", ...)
		}
		-- maps[404].npcs[3] = {script=0x1747f, palette=0x5, flag=0x200, vramAddr=0x7f, masterNPC=0x14, masterOffset=0x3, masterOffsetAxis=true, x=0x1a, y=0x06, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[4] = Entity{
			stage = stage,
			standPos = vec3(26, 25, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map404_npc3", ...)
		}
		-- maps[404].npcs[4] = {script=0x17492, palette=0x5, flag=0x200, vramAddr=0x12, hflip=true, masterNPC=0x14, masterOffset=0x3, masterOffsetAxis=true, x=0x05, y=0x07, speed=0x2, graphics=101, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[5] = Entity{
			stage = stage,
			standPos = vec3(5, 24, -1),
			anim = anims[1+101],
			palette = paletteBlobIndexForName!['Characters #1'] + (5 >> 4),
			paletteOffset = (5 & 0xf) << 4,
			npcFlag = 512,
			dirIndex = getDirFromFF6(0),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map404_npc4", ...)
		}

		-- maps[404].touchTriggers[0] = {pos={x=3, y=6}, script={lo=28248, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch0", ...),
		})

		-- maps[404].touchTriggers[1] = {pos={x=15, y=4}, script={lo=28259, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch1", ...),
		})

		-- maps[404].touchTriggers[2] = {pos={x=25, y=5}, script={lo=28270, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 26, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch2", ...),
		})

		-- maps[404].touchTriggers[3] = {pos={x=3, y=16}, script={lo=28281, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch3", ...),
		})

		-- maps[404].touchTriggers[4] = {pos={x=18, y=16}, script={lo=28292, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 15, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch4", ...),
		})

		-- maps[404].touchTriggers[5] = {pos={x=26, y=17}, script={lo=28303, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(26, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch5", ...),
		})

		-- maps[404].touchTriggers[6] = {pos={x=4, y=27}, script={lo=28314, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch6", ...),
		})

		-- maps[404].touchTriggers[7] = {pos={x=14, y=28}, script={lo=28325, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch7", ...),
		})

		-- maps[404].touchTriggers[8] = {pos={x=28, y=27}, script={lo=28336, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(28, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map404_touch8", ...),
		})
	end,
}
