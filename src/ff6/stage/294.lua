-- generated with ff6t3d/scripts/build-stages.lua
setfenv(1, require 'ff6.stage-env')

-- map 294
return {
	name = "generated maps #294",
	originalName = nil,
	originalIndex = 294,
	size = {64, 64},
	palette = paletteBlobIndexForName!["generated maps #0"] + (0x1100 >> 8),
	paletteOffset = 0x1100 & 0xff,
	allowWarp = true,
	randomBattleIndex = 217,
	voxelmapCullSideFlags = 0,
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		local npcs = table()
		stage.npcs = npcs
		local doors = table()
		stage.doors = doors
		local treasures = table()
		stage.treasures = treasures

		-- maps[294].doors[0] = {pos={x=52, y=15}, mapIndex=334, destFacingDir=2, unknown_3_6=0, dest={x=23, y=49}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 48, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 334,
				pos = {23, 49},
				dir = 2,
			},
		})

		-- maps[294].doors[1] = {pos={x=52, y=2}, mapIndex=335, destFacingDir=0, unknown_3_6=0, dest={x=82, y=42}}
		doors:insert(TouchTrigger{
			stage = stage,
			pos = vec3(52, 61, 0),
			size = vec3(1, 1, 1),
			onPlayerTouch = entranceSetMap{
				mapIndex = 335,
				pos = {82, 42},
				dir = 0,
			},
		})
	end,
}
