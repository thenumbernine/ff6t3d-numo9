-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 70
return {
	name = "generated maps #70",
	originalName = nil,
	originalIndex = 70,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
	wavyLayer3 = true,
	randomBattleIndex = 122,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[70].npcs[0] = {script=0x05eb3, palette=0x7, flag=0x000, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x2d, y=0x1b, speed=0x0, graphics=109, movement=0x0, spritePriority=0x2, vehicle_or_speed=0x1, direction_or_type=0x2, size_or_talkDoesntTurn=true, layerPriority=0x2, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(45, 36, -1),
			anim = anims[1+109],
			palette = paletteBlobIndexForName!['Characters #1'] + (7 >> 4),
			paletteOffset = (7 & 0xf) << 4,
			npcFlag = 0,
			dirIndex = getDirFromFF6(2),
			walkSpeed = getWalkSpeedFromFF6(0),
			onAct = |...| npcAct("map70_npc0", ...)
		}

		-- maps[70].treasures[0] = {pos={x=52, y=14}, flag=19, item="🪄Thunder Rod"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(52, 49, -1),
			treasureFlagIndex = 19,
			items = {items['🪄Thunder Rod']},
		})

		-- maps[70].touchTriggers[0] = {pos={x=47, y=38}, script={lo=35247, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 25, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map70_touch0", ...),
		})

		-- maps[70].touchTriggers[1] = {pos={x=50, y=31}, script={lo=30364, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(50, 32, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map70_touch1", ...),
		})

		-- maps[70].touchTriggers[2] = {pos={x=47, y=29}, script={lo=41956, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 34, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map70_touch2", ...),
		})

		-- maps[70].doors[0] = {pos={x=41, y=14}, mapIndex=69, destFacingDir=2, unknown_3_6=0, dest={x=4, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(41, 49, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 69,
				pos = {4, 5},
				dir = 2,
			},
		})

		-- maps[70].doors[1] = {pos={x=55, y=32}, mapIndex=69, destFacingDir=2, unknown_3_6=0, dest={x=10, y=3}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 31, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 69,
				pos = {10, 3},
				dir = 2,
			},
		})

		-- maps[70].doors[2] = {pos={x=47, y=40}, mapIndex=71, destFacingDir=2, unknown_3_6=0, dest={x=11, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(47, 23, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 71,
				pos = {11, 49},
				dir = 2,
			},
		})
	end,
}
