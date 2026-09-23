-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 175
return {
	name = "generated maps #175",
	originalName = nil,
	originalIndex = 175,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xa80 >> 8),
	paletteOffset = 0xa80 & 0xff,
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

		-- maps[175].treasures[0] = {pos={x=52, y=11}, flag=63, item="X-Potion"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(52, 52, -1),
			treasureFlagIndex = 63,
			items = {items['X-Potion']},
		})

		-- maps[175].treasures[1] = {pos={x=8, y=13}, flag=64, item="🪖Green Beret"}
		treasures:insert(Treasure{
			stage = stage,
			standPos = vec3(8, 50, -1),
			treasureFlagIndex = 64,
			items = {items['🪖Green Beret']},
		})

		-- maps[175].touchTriggers[0] = {pos={x=43, y=4}, script={lo=35905, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(43, 59, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map175_touch0", ...),
		})

		-- maps[175].touchTriggers[1] = {pos={x=6, y=36}, script={lo=35988, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(6, 27, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map175_touch1", ...),
		})

		-- maps[175].touchTriggers[2] = {pos={x=49, y=42}, script={lo=36014, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(49, 21, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map175_touch2", ...),
		})

		-- maps[175].touchTriggers[3] = {pos={x=55, y=46}, script={lo=35524, hi=0}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 17, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map175_touch3", ...),
		})

		-- maps[175].doors[0] = {pos={x=15, y=3}, mapIndex=175, destFacingDir=0, unknown_3_6=0, dest={x=58, y=34}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(15, 60, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 175,
				pos = {58, 34},
				dir = 0,
			},
		})

		-- maps[175].doors[1] = {pos={x=58, y=35}, mapIndex=175, destFacingDir=2, unknown_3_6=0, dest={x=15, y=4}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(58, 28, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 175,
				pos = {15, 4},
				dir = 2,
			},
		})
	end,
}
