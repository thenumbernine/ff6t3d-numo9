-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 69
return {
	name = "generated maps #69",
	originalName = nil,
	originalIndex = 69,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x280 >> 8),
	paletteOffset = 0x280 & 0xff,
	allowWarp = true,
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

		-- maps[69].treasures[0] = {pos={x=3, y=18}, flag=18, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(3, 45, -1),
			treasureFlagIndex = 18,
			items = {items['X-Potion']},
		})

		-- maps[69].treasures[1] = {pos={x=33, y=23}, flag=97, item="Tincture"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(33, 40, -1),
			treasureFlagIndex = 97,
			items = {items['Tincture']},
		})

		-- maps[69].touchTriggers[0] = {pos={x=61, y=55}, script={lo=30324, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(61, 8, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map69_touch0", ...),
		})

		-- maps[69].touchTriggers[1] = {pos={x=22, y=11}, script={lo=30344, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(22, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map69_touch1", ...),
		})

		-- maps[69].doors[0] = {pos={x=55, y=57}, mapIndex=69, destFacingDir=2, unknown_3_6=0, dest={x=14, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 69,
				pos = {14, 34},
				dir = 2,
			},
		})

		-- maps[69].doors[1] = {pos={x=61, y=57}, mapIndex=69, destFacingDir=2, unknown_3_6=0, dest={x=17, y=21}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(61, 6, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 69,
				pos = {17, 21},
				dir = 2,
			},
		})

		-- maps[69].doors[2] = {pos={x=10, y=2}, mapIndex=70, destFacingDir=0, unknown_3_6=0, dest={x=55, y=31}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 70,
				pos = {55, 31},
				dir = 0,
			},
		})

		-- maps[69].doors[3] = {pos={x=4, y=4}, mapIndex=70, destFacingDir=0, unknown_3_6=0, dest={x=41, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 70,
				pos = {41, 13},
				dir = 0,
			},
		})

		-- maps[69].doors[4] = {pos={x=17, y=20}, mapIndex=69, destFacingDir=0, unknown_3_6=0, dest={x=61, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(17, 43, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 69,
				pos = {61, 56},
				dir = 0,
			},
		})

		-- maps[69].doors[5] = {pos={x=14, y=33}, mapIndex=69, destFacingDir=0, unknown_3_6=0, dest={x=55, y=56}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(14, 30, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 69,
				pos = {55, 56},
				dir = 0,
			},
		})

		-- maps[69].doors[6] = {pos={x=16, y=43}, mapIndex=0, destFacingDir=2, unknown_3_6=0, dest={x=75, y=103}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 20, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {75, 103},
				dir = 2,
			},
		})
	end,
}
