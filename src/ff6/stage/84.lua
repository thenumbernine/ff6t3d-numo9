-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 84
return {
	name = "generated maps #84",
	originalName = nil,
	originalIndex = 84,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x500 >> 8),
	paletteOffset = 0x500 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures
		-- maps[84].npcs[0] = {script=0x05eb3, palette=0x6, flag=0x332, vramAddr=0x33, hflip=true, masterNPC=0x1e, masterOffset=0x2, x=0x35, y=0x39, speed=0x2, graphics=111, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x2}
		npcs[1] = Entity{
			stage = stage,
			standPos = vec3(53, 6, -1),
			anim = anims[1+111],
			palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
			paletteOffset = (6 & 0xf) << 4,
			npcFlag = 818,
			dirIndex = getDirFromFF6(3),
			walkSpeed = getWalkSpeedFromFF6(2),
			onAct = |...| npcAct("map84_npc0", ...)
		}

		-- maps[84].treasures[0] = {pos={x=7, y=52}, flag=26, GP=500}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(7, 11, -1),
			treasureFlagIndex = 26,
			gold = 500,
		})

		-- maps[84].treasures[1] = {pos={x=21, y=56}, flag=27, GP=1500}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(21, 7, -1),
			treasureFlagIndex = 27,
			gold = 1500,
		})

		-- maps[84].treasures[2] = {pos={x=12, y=55}, flag=28, GP=1000}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(12, 8, -1),
			treasureFlagIndex = 28,
			gold = 1000,
		})

		-- maps[84].treasures[3] = {pos={x=22, y=55}, flag=29, empty=true}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(22, 8, -1),
			treasureFlagIndex = 29,
			treasureEmpty = true,
		})

		-- maps[84].touchTriggers[0] = {pos={x=18, y=49}, script={lo=30995, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 14, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map84_touch0", ...),
		})

		-- maps[84].touchTriggers[1] = {pos={x=12, y=54}, script={lo=31038, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map84_touch1", ...),
		})

		-- maps[84].touchTriggers[2] = {pos={x=53, y=57}, script={lo=39659, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(53, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map84_touch2", ...),
		})

		-- maps[84].doors[0] = {pos={x=15, y=51}, mapIndex=87, destFacingDir=0, unknown_3_6=0, dest={x=20, y=33}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 87,
				pos = {20, 33},
				dir = 0,
			},
		})

		-- maps[84].doors[1] = {pos={x=8, y=58}, mapIndex=83, destFacingDir=2, unknown_3_6=0, dest={x=45, y=14}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 83,
				pos = {45, 14},
				dir = 2,
			},
		})

		-- maps[84].doors[2] = {pos={x=57, y=54}, mapIndex=86, destFacingDir=1, unknown_3_6=0, dest={x=58, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 9, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 86,
				pos = {58, 56},
				dir = 1,
			},
		})
	end,
}
