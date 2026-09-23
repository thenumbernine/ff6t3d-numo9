-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 36
return {
	name = "generated maps #36",
	originalName = nil,
	originalIndex = 36,
	size = {128, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
	allowWarp = true,
	randomBattleIndex = 190,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[36].doors[0] = {pos={x=57, y=11}, mapIndex=36, destFacingDir=3, unknown_3_6=0, dest={x=112, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 52, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {112, 45},
				dir = 3,
			},
		})

		-- maps[36].doors[1] = {pos={x=57, y=21}, mapIndex=36, destFacingDir=0, unknown_3_6=0, dest={x=25, y=58}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(57, 42, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {25, 58},
				dir = 0,
			},
		})

		-- maps[36].doors[2] = {pos={x=25, y=59}, mapIndex=36, destFacingDir=2, unknown_3_6=0, dest={x=57, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(25, 4, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {57, 23},
				dir = 2,
			},
		})

		-- maps[36].doors[3] = {pos={x=18, y=51}, mapIndex=33, destFacingDir=3, unknown_3_6=0, dest={x=36, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(18, 12, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 33,
				pos = {36, 25},
				dir = 3,
			},
		})

		-- maps[36].doors[4] = {pos={x=107, y=12}, mapIndex=33, destFacingDir=3, unknown_3_6=0, dest={x=23, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(107, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 33,
				pos = {23, 10},
				dir = 3,
			},
		})

		-- maps[36].doors[5] = {pos={x=117, y=12}, mapIndex=33, destFacingDir=1, unknown_3_6=0, dest={x=32, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(117, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 33,
				pos = {32, 10},
				dir = 1,
			},
		})

		-- maps[36].doors[6] = {pos={x=7, y=34}, mapIndex=32, destFacingDir=2, unknown_3_6=0, dest={x=15, y=57}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 29, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 32,
				pos = {15, 57},
				dir = 2,
			},
		})

		-- maps[36].doors[7] = {pos={x=21, y=9}, mapIndex=32, destFacingDir=1, unknown_3_6=0, dest={x=23, y=44}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(21, 54, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 32,
				pos = {23, 44},
				dir = 1,
			},
		})

		-- maps[36].doors[8] = {pos={x=113, y=45}, mapIndex=36, destFacingDir=1, unknown_3_6=0, dest={x=58, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(113, 18, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {58, 11},
				dir = 1,
			},
		})

		-- maps[36].doors[9] = {pos={x=108, y=60}, mapIndex=33, destFacingDir=2, unknown_3_6=0, dest={x=31, y=22}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(108, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 33,
				pos = {31, 22},
				dir = 2,
			},
		})

		-- maps[36].doors[10] = {pos={x=73, y=61}, mapIndex=36, destFacingDir=2, unknown_3_6=0, dest={x=112, y=30}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(73, 2, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {112, 30},
				dir = 2,
			},
		})

		-- maps[36].bigdoors[0] = {pos={x=111, y=29}, length=0x02, mapIndex=0x024, destFacingDir=0x0, unknown_3_6=0x0, dest={x=73, y=60}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(111, 34, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {73, 60},
				dir = 0,
			},
		})
	end,
}
