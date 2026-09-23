-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 339
return {
	name = "generated maps #339",
	originalName = nil,
	originalIndex = 339,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	allowWarp = true,
	randomBattleIndex = 222,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[339].doors[0] = {pos={x=39, y=58}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=48, y=38}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(39, 5, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {48, 38},
				dir = 2,
			},
		})

		-- maps[339].doors[1] = {pos={x=37, y=44}, mapIndex=296, destFacingDir=0, unknown_3_6=0, dest={x=37, y=23}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(37, 19, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 296,
				pos = {37, 23},
				dir = 0,
			},
		})

		-- maps[339].doors[2] = {pos={x=36, y=15}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=52, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(36, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {52, 49},
				dir = 2,
			},
		})

		-- maps[339].doors[3] = {pos={x=30, y=12}, mapIndex=410, destFacingDir=3, unknown_3_6=0, dest={x=11, y=19}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(30, 51, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 410,
				pos = {11, 19},
				dir = 3,
			},
		})
	end,
}
