-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 166
return {
	name = "generated maps #166",
	originalName = nil,
	originalIndex = 166,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xb80 >> 8),
	paletteOffset = 0xb80 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[166].bigdoors[0] = {pos={x=3, y=15}, length=0x0c, mapIndex=0x000, destFacingDir=0x2, unknown_3_6=0x0, dest={x=185, y=94}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(3, 0, 1),
			size = vec3(13, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {185, 94},
				dir = 2,
			},
		})

		-- maps[166].bigdoors[1] = {pos={x=7, y=4}, length=0x01, mapIndex=0x09b, destFacingDir=0x0, unknown_3_6=0x0, dest={x=11, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 11, 1),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 155,
				pos = {11, 11},
				dir = 0,
			},
		})
	end,
}
