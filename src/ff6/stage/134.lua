-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 134 - PHANTOM FOREST
return {
	name = "generated maps #134",
	originalName = "PHANTOM FOREST",
	originalIndex = 134,
	size = {16, 16},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0xe00 >> 8),
	paletteOffset = 0xe00 & 0xff,
	allowWarp = true,
	randomBattleIndex = 69,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[134].touchTriggers[0] = {pos={x=11, y=7}, script={lo=41924, hi=1}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 8, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map134_touch0", ...),
		})

		-- maps[134].doors[0] = {pos={x=5, y=7}, mapIndex=133, destFacingDir=0, unknown_3_6=0, dest={x=20, y=13}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(5, 8, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 133,
				pos = {20, 13},
				dir = 0,
			},
		})

		-- maps[134].doors[1] = {pos={x=11, y=7}, mapIndex=0, destFacingDir=2, unknown_3_6=0, dest={x=178, y=93}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(11, 8, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 0,
				pos = {178, 93},
				dir = 2,
			},
		})

		-- maps[134].doors[2] = {pos={x=12, y=12}, mapIndex=132, destFacingDir=2, unknown_3_6=0, dest={x=28, y=8}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(12, 3, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 132,
				pos = {28, 8},
				dir = 2,
			},
		})
	end,
}
