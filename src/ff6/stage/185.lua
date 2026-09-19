-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 185
return {
	name = "generated maps #185",
	originalName = nil,
	originalIndex = 185,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x80 >> 8),
	paletteOffset = 0x80 & 0xff,
	wavyLayer3 = true,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[185].doors[0] = {pos={x=7, y=6}, mapIndex=186, destFacingDir=0, unknown_3_6=0, dest={x=119, y=37}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 9, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 186,
				pos = {119, 37},
				dir = 0,
			},
		})

		-- maps[185].bigdoors[0] = {pos={x=1, y=15}, length=0x0e, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=33, y=10}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 0, 1),
			size = vec3(15, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {33, 10},
				dir = 2,
			},
		})

		-- maps[185].bigdoors[1] = {pos={x=15, y=8}, length=0x07, vertical=true, mapIndex=0x1ff, destFacingDir=0x1, unknown_3_6=0x0, dest={x=34, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 0, 1),
			size = vec3(1, 8, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {34, 9},
				dir = 1,
			},
		})

		-- maps[185].bigdoors[2] = {pos={x=0, y=8}, length=0x07, vertical=true, mapIndex=0x1ff, destFacingDir=0x3, unknown_3_6=0x0, dest={x=33, y=9}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 0, 1),
			size = vec3(1, 8, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {33, 9},
				dir = 3,
			},
		})
	end,
}
