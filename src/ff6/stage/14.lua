-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 14 - CHOCOBO STABLE
return {
	name = "generated maps #14",
	originalName = "CHOCOBO STABLE",
	originalIndex = 14,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1300 >> 8),
	paletteOffset = 0x1300 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[14].bigdoors[0] = {pos={x=7, y=7}, length=0x02, mapIndex=0x00f, destFacingDir=0x0, unknown_3_6=0x0, dest={x=88, y=46}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 8, 1),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 15,
				pos = {88, 46},
				dir = 0,
			},
		})

		-- maps[14].bigdoors[1] = {pos={x=0, y=14}, length=0x0f, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=0, y=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(0, 1, 1),
			size = vec3(16, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {0, 0},
				dir = 2,
			},
		})
	end,
}
