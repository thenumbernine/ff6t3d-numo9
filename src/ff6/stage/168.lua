-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 168
return {
	name = "generated maps #168",
	originalName = nil,
	originalIndex = 168,
	size = {32, 32},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x380 >> 8),
	paletteOffset = 0x380 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[168].touchTriggers[0] = {pos={x=8, y=11}, script={lo=51277, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 20, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map168_touch0", ...),
		})

		-- maps[168].touchTriggers[1] = {pos={x=9, y=11}, script={lo=51277, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 20, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map168_touch1", ...),
		})

		-- maps[168].touchTriggers[2] = {pos={x=8, y=8}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 23, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map168_touch2", ...),
		})

		-- maps[168].touchTriggers[3] = {pos={x=9, y=8}, script={lo=49699, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(9, 23, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map168_touch3", ...),
		})

		-- maps[168].bigdoors[0] = {pos={x=8, y=8}, length=0x01, mapIndex=0x0a7, destFacingDir=0x0, unknown_3_6=0x0, dest={x=25, y=25}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(8, 23, 1),
			size = vec3(2, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 167,
				pos = {25, 25},
				dir = 0,
			},
		})
	end,
}
