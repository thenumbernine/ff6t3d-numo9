-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 141
return {
	name = "generated maps #141",
	originalName = nil,
	originalIndex = 141,
	size = {128, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x700 >> 8),
	paletteOffset = 0x700 & 0xff,
	randomBattleIndex = 76,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[141].touchTriggers[0] = {pos={x=103, y=8}, script={lo=41990, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(103, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch0", ...),
		})

		-- maps[141].touchTriggers[1] = {pos={x=116, y=8}, script={lo=42559, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(116, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch1", ...),
		})

		-- maps[141].touchTriggers[2] = {pos={x=82, y=8}, script={lo=42574, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(82, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch2", ...),
		})

		-- maps[141].touchTriggers[3] = {pos={x=75, y=8}, script={lo=42589, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(75, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch3", ...),
		})

		-- maps[141].touchTriggers[4] = {pos={x=66, y=8}, script={lo=42604, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(66, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch4", ...),
		})

		-- maps[141].touchTriggers[5] = {pos={x=59, y=8}, script={lo=42644, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(59, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch5", ...),
		})

		-- maps[141].touchTriggers[6] = {pos={x=38, y=8}, script={lo=42661, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(38, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch6", ...),
		})

		-- maps[141].touchTriggers[7] = {pos={x=31, y=7}, script={lo=47572, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(31, 8, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch7", ...),
		})

		-- maps[141].touchTriggers[8] = {pos={x=32, y=7}, script={lo=47572, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(32, 8, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch8", ...),
		})

		-- maps[141].touchTriggers[9] = {pos={x=55, y=8}, script={lo=44370, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(55, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map141_touch9", ...),
		})

		-- maps[141].doors[0] = {pos={x=91, y=8}, mapIndex=147, destFacingDir=1, unknown_3_6=0, dest={x=2, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(91, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 147,
				pos = {2, 7},
				dir = 1,
			},
		})

		-- maps[141].doors[1] = {pos={x=100, y=8}, mapIndex=147, destFacingDir=3, unknown_3_6=0, dest={x=25, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(100, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 147,
				pos = {25, 7},
				dir = 3,
			},
		})

		-- maps[141].doors[2] = {pos={x=109, y=8}, mapIndex=149, destFacingDir=1, unknown_3_6=0, dest={x=2, y=7}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(109, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 149,
				pos = {2, 7},
				dir = 1,
			},
		})

		-- maps[141].doors[3] = {pos={x=48, y=8}, mapIndex=153, destFacingDir=0, unknown_3_6=0, dest={x=8, y=11}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(48, 7, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 153,
				pos = {8, 11},
				dir = 0,
			},
		})
	end,
}
