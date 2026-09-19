-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 287
return {
	name = "generated maps #287",
	originalName = nil,
	originalIndex = 287,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	allowWarp = true,
	randomBattleIndex = 208,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[287].touchTriggers[0] = {pos={x=36, y=28}, script={lo=4124, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 35, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map287_touch0", ...),
		})

		-- maps[287].touchTriggers[1] = {pos={x=36, y=29}, script={lo=4114, hi=2}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 34, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = |...| mapTouch("map287_touch1", ...),
		})

		-- maps[287].doors[0] = {pos={x=40, y=34}, mapIndex=291, destFacingDir=2, unknown_3_6=0, dest={x=12, y=5}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(40, 29, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 291,
				pos = {12, 5},
				dir = 2,
			},
		})

		-- maps[287].doors[1] = {pos={x=33, y=33}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=27, y=24}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(33, 30, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {27, 24},
				dir = 2,
			},
		})

		-- maps[287].doors[2] = {pos={x=36, y=25}, mapIndex=411, destFacingDir=0, unknown_3_6=0, dest={x=109, y=45}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 38, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 411,
				pos = {109, 45},
				dir = 0,
			},
		})
	end,
}
