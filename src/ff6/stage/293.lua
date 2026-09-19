-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 293
return {
	name = "generated maps #293",
	originalName = nil,
	originalIndex = 293,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	allowWarp = true,
	randomBattleIndex = 225,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[293].doors[0] = {pos={x=29, y=58}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=43, y=39}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 5, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {43, 39},
				dir = 2,
			},
		})

		-- maps[293].doors[1] = {pos={x=29, y=45}, mapIndex=410, destFacingDir=0, unknown_3_6=0, dest={x=29, y=26}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(29, 18, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 410,
				pos = {29, 26},
				dir = 0,
			},
		})

		-- maps[293].doors[2] = {pos={x=52, y=15}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=37, y=53}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 48, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {37, 53},
				dir = 2,
			},
		})

		-- maps[293].doors[3] = {pos={x=52, y=2}, mapIndex=354, destFacingDir=0, unknown_3_6=0, dest={x=82, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 61, 1),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 354,
				pos = {82, 42},
				dir = 0,
			},
		})
	end,
}
