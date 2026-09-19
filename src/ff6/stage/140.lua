-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 140
return {
	name = "generated maps #140",
	originalName = nil,
	originalIndex = 140,
	size = {128, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x700 >> 8),
	paletteOffset = 0x700 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[140].touchTriggers[0] = {pos={x=79, y=13}, script={lo=43090, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 2, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map140_touch0", ...),
		})

		-- maps[140].touchTriggers[1] = {pos={x=79, y=11}, script={lo=43108, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 4, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map140_touch1", ...),
		})

		-- maps[140].touchTriggers[2] = {pos={x=72, y=10}, script={lo=43249, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(72, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map140_touch2", ...),
		})

		-- maps[140].touchTriggers[3] = {pos={x=72, y=11}, script={lo=43239, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(72, 4, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map140_touch3", ...),
		})

		-- maps[140].doors[0] = {pos={x=79, y=15}, mapIndex=135, destFacingDir=2, unknown_3_6=0, dest={x=23, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(79, 0, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 135,
				pos = {23, 8},
				dir = 2,
			},
		})
	end,
}
