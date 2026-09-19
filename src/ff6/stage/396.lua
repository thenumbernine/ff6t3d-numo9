-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 396
return {
	name = "generated maps #396",
	originalName = nil,
	originalIndex = 396,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb00 >> 8),
	paletteOffset = 0xb00 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[396].doors[0] = {pos={x=8, y=6}, mapIndex=397, destFacingDir=0, unknown_3_6=0, dest={x=100, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 9, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 397,
				pos = {100, 45},
				dir = 0,
			},
		})

		-- maps[396].bigdoors[0] = {pos={x=4, y=14}, length=0x0b, mapIndex=0x18e, destFacingDir=0x2, unknown_3_6=0x0, dest={x=4, y=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(4, 1, 1),
			size = vec3(12, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 398,
				pos = {4, 2},
				dir = 2,
			},
		})

		-- maps[396].bigdoors[1] = {pos={x=16, y=1}, length=0x0e, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=0, y=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(16, 0, 1),
			size = vec3(1, 15, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {0, 0},
				dir = 1,
			},
		})

		-- maps[396].bigdoors[2] = {pos={x=0, y=1}, length=0x0e, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=0, y=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 1),
			size = vec3(1, 15, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {0, 0},
				dir = 3,
			},
		})

		-- maps[396].bigdoors[3] = {pos={x=0, y=1}, length=0x03, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=0, y=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 14, 1),
			size = vec3(4, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {0, 0},
				dir = 0,
			},
		})

		-- maps[396].bigdoors[4] = {pos={x=7, y=0}, length=0x02, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=0, y=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 15, 1),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {0, 0},
				dir = 0,
			},
		})

		-- maps[396].bigdoors[5] = {pos={x=12, y=1}, length=0x03, mapIndex=0x1ff, destFacingDir=0x0, unknown_3_6=0x0, dest={x=0, y=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 14, 1),
			size = vec3(4, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {0, 0},
				dir = 0,
			},
		})
	end,
}
