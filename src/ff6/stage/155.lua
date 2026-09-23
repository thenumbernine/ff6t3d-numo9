-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 155
return {
	name = "generated maps #155",
	originalName = nil,
	originalIndex = 155,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x480 >> 8),
	paletteOffset = 0x480 & 0xff,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[155].touchTriggers[0] = {pos={x=10, y=5}, script={lo=27183, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 10, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map155_touch0", ...),
		})

		-- maps[155].touchTriggers[1] = {pos={x=10, y=4}, script={lo=49684, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map155_touch1", ...),
		})

		-- maps[155].doors[0] = {pos={x=11, y=12}, mapIndex=166, destFacingDir=2, unknown_3_6=0, dest={x=8, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 3, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 166,
				pos = {8, 5},
				dir = 2,
			},
		})

		-- maps[155].doors[1] = {pos={x=10, y=4}, mapIndex=156, showDestName=true, destFacingDir=0, unknown_3_6=0, dest={x=15, y=20}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(10, 11, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 156,
				pos = {15, 20},
				dir = 0,
				showDestName = true,
			},
		})
	end,
}
