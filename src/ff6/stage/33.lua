-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 33
return {
	name = "generated maps #33",
	originalName = nil,
	originalIndex = 33,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x600 >> 8),
	paletteOffset = 0x600 & 0xff,
	allowWarp = true,
	randomBattleIndex = 189,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[33].doors[0] = {pos={x=37, y=25}, mapIndex=36, destFacingDir=1, unknown_3_6=0, dest={x=19, y=51}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 38, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {19, 51},
				dir = 1,
			},
		})

		-- maps[33].doors[1] = {pos={x=24, y=10}, mapIndex=36, destFacingDir=1, unknown_3_6=0, dest={x=108, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(24, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {108, 12},
				dir = 1,
			},
		})

		-- maps[33].doors[2] = {pos={x=31, y=10}, mapIndex=36, destFacingDir=3, unknown_3_6=0, dest={x=116, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 53, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {116, 12},
				dir = 3,
			},
		})

		-- maps[33].bigdoors[0] = {pos={x=23, y=52}, length=0x06, mapIndex=0x020, destFacingDir=0x2, unknown_3_6=0x0, dest={x=38, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(23, 11, 0),
			size = vec3(7, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 32,
				pos = {38, 2},
				dir = 2,
			},
		})

		-- maps[33].bigdoors[1] = {pos={x=30, y=20}, length=0x02, mapIndex=0x024, destFacingDir=0x0, unknown_3_6=0x0, dest={x=108, y=59}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 43, 0),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 36,
				pos = {108, 59},
				dir = 0,
			},
		})

		-- maps[33].bigdoors[2] = {pos={x=33, y=1}, length=0x05, mapIndex=0x022, destFacingDir=0x0, unknown_3_6=0x0, dest={x=19, y=39}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 62, 0),
			size = vec3(6, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 34,
				pos = {19, 39},
				dir = 0,
			},
		})
	end,
}
