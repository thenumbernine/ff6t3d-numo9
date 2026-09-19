-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 297
return {
	name = "generated maps #297",
	originalName = nil,
	originalIndex = 297,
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

		-- maps[297].touchTriggers[0] = {pos={x=8, y=10}, script={lo=16259, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map297_touch0", ...),
		})

		-- maps[297].bigdoors[0] = {pos={x=7, y=8}, length=0x02, mapIndex=0x12a, showDestName=true, destFacingDir=0x2, unknown_3_6=0x0, dest={x=13, y=12}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(7, 7, 1),
			size = vec3(3, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 298,
				pos = {13, 12},
				dir = 2,
				showDestName = true,
			},
		})

		-- maps[297].bigdoors[1] = {pos={x=1, y=14}, length=0x0d, mapIndex=0x1ff, destFacingDir=0x2, unknown_3_6=0x0, dest={x=25, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(1, 1, 1),
			size = vec3(14, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 511,
				pos = {25, 53},
				dir = 2,
			},
		})
	end,
}
