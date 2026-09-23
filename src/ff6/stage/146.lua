-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 146
return {
	name = "generated maps #146",
	originalName = nil,
	originalIndex = 146,
	size = {32, 16},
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
		-- maps[146].npcs[0] = {script=0x1aee3, palette=0x4, flag=0x201, vramAddr=0x63, hflip=true, masterNPC=0x0e, masterOffset=0x5, masterOffsetAxis=true, x=0x15, y=0x09, speed=0x0, graphics=53, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(21, 6, -1),
			anim = anims[1+53],
			palette = paletteBlobIndexForName!['Characters #1'] + (4 >> 4),
			paletteOffset = (4 & 0xf) << 4,
			npcFlag = 513,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map146_npc0", ...)
		}
		-- maps[146].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x14, y=0x0a, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(20, 5, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map146_npc1", ...)
		}

		-- maps[146].treasures[0] = {pos={x=20, y=7}, flag=67, item="Tent"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(20, 8, -1),
			treasureFlagIndex = 67,
			items = {items['Tent']},
		})

		-- maps[146].touchTriggers[0] = {pos={x=22, y=8}, script={lo=44789, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 7, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch0", ...),
		})

		-- maps[146].touchTriggers[1] = {pos={x=25, y=7}, script={lo=44818, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch1", ...),
		})

		-- maps[146].touchTriggers[2] = {pos={x=8, y=13}, script={lo=43016, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch2", ...),
		})

		-- maps[146].touchTriggers[3] = {pos={x=7, y=7}, script={lo=47434, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch3", ...),
		})

		-- maps[146].touchTriggers[4] = {pos={x=8, y=7}, script={lo=47474, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch4", ...),
		})

		-- maps[146].touchTriggers[5] = {pos={x=9, y=7}, script={lo=47514, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch5", ...),
		})

		-- maps[146].touchTriggers[6] = {pos={x=5, y=7}, script={lo=47554, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch6", ...),
		})

		-- maps[146].touchTriggers[7] = {pos={x=5, y=11}, script={lo=47554, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch7", ...),
		})

		-- maps[146].touchTriggers[8] = {pos={x=5, y=12}, script={lo=47554, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch8", ...),
		})

		-- maps[146].touchTriggers[9] = {pos={x=23, y=13}, script={lo=41990, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch9", ...),
		})

		-- maps[146].touchTriggers[10] = {pos={x=20, y=10}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(20, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map146_touch10", ...),
		})

		-- maps[146].doors[0] = {pos={x=23, y=13}, mapIndex=152, destFacingDir=2, unknown_3_6=0, dest={x=8, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 152,
				pos = {8, 8},
				dir = 2,
			},
		})
	end,
}
