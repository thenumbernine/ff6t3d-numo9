-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 179 - MT. ZOZO
return {
	name = "generated maps #179",
	originalName = "MT. ZOZO",
	originalIndex = 179,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	allowWarp = true,
	randomBattleIndex = 160,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[179].npcs[0] = {script=0x243cd, palette=0x0, flag=0x386, vramAddr=0x4d, hflip=true, masterNPC=0x03, masterOffset=0x2, isSlave=true, x=0x2f, y=0x06, speed=0x3, graphics=57, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(47, 57, -1),
			anim = anims[1+57],
			palette = paletteBlobIndexForName!['Characters #1'] + (0 >> 4),
			paletteOffset = (0 & 0xf) << 4,
			npcFlag = 902,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(3),
			onAct = |...| npcAct("map179_npc0", ...)
		}
		-- maps[179].npcs[1] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x28, y=0x0f, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
		npcs[2] = Entity{
			stage = stage,
			standPos = vec3(40, 48, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map179_npc1", ...)
		}

		-- maps[179].treasures[0] = {pos={x=19, y=30}, flag=162, item="🪖Red Cap"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(19, 33, -1),
			treasureFlagIndex = 162,
			items = {items['🪖Red Cap']},
		})

		-- maps[179].treasures[1] = {pos={x=11, y=21}, flag=163, item="🛡️Ice Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(11, 42, -1),
			treasureFlagIndex = 163,
			items = {items['🛡️Ice Shld']},
		})

		-- maps[179].treasures[2] = {pos={x=13, y=16}, flag=164, item="🛡️Aegis Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(13, 47, -1),
			treasureFlagIndex = 164,
			items = {items['🛡️Aegis Shld']},
		})

		-- maps[179].treasures[3] = {pos={x=3, y=51}, flag=165, item="🛡️Thunder Shld"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(3, 12, -1),
			treasureFlagIndex = 165,
			items = {items['🛡️Thunder Shld']},
		})

		-- maps[179].touchTriggers[0] = {pos={x=48, y=11}, script={lo=17250, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map179_touch0", ...),
		})

		-- maps[179].touchTriggers[1] = {pos={x=40, y=15}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map179_touch1", ...),
		})

		-- maps[179].doors[0] = {pos={x=25, y=30}, mapIndex=221, destFacingDir=2, unknown_3_6=0, dest={x=49, y=32}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 33, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 221,
				pos = {49, 32},
				dir = 2,
			},
		})

		-- maps[179].doors[1] = {pos={x=11, y=10}, mapIndex=177, destFacingDir=3, unknown_3_6=0, dest={x=7, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 177,
				pos = {7, 5},
				dir = 3,
			},
		})

		-- maps[179].doors[2] = {pos={x=18, y=5}, mapIndex=176, destFacingDir=3, unknown_3_6=0, dest={x=35, y=15}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 58, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 176,
				pos = {35, 15},
				dir = 3,
			},
		})

		-- maps[179].doors[3] = {pos={x=56, y=16}, mapIndex=176, destFacingDir=1, unknown_3_6=0, dest={x=9, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(56, 47, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 176,
				pos = {9, 12},
				dir = 1,
			},
		})

		-- maps[179].doors[4] = {pos={x=51, y=40}, mapIndex=178, destFacingDir=1, unknown_3_6=0, dest={x=10, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(51, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 178,
				pos = {10, 11},
				dir = 1,
			},
		})
	end,
}
